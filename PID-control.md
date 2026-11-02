# Int-Ball2: Control Findings and Interface Sketch

**Sources:** Kibo-RPC Rulebook v1.1, Programming Manual API description (section 6.3.2), IEEE RAM paper "Int-Ball2: On-Orbit Demonstration..." (Sept 2025).
Scope: concept, relevance and interfaces. No implementation or tuning. Items not found in these sources are marked as proposals.

## 1. Control Problem

**Task (Rulebook):** Visit 6-12 CheckPoints within 5 min. At each, three conditions must hold simultaneously for **1 s**:
1. Position within the CheckPoint sphere (Lv1-Lv3 margins)
2. AR marker centered in camera view
3. Roll angle about the camera line of sight within margin

The lowest level of the three determines points. A time multiplier (up to 2x) rewards fast completion. Goals: **move fast** and **hold precisely**.

**Plant (Paper):**
- 6-DoF free flyer, ~3.3 kg, 20 cm sphere, 8 propellers
- Very low authority: Fx/Fy/Fz max 153.4 / 71.2 / 112.8 mN; torques 3.8-6.7 mNm (Table 3)
- Rough estimate (mine): a_max ~0.02-0.05 m/s², so ~10 s per metre at the time-optimal limit. Time is tight over a ~7 m module.
- Dynamics approximately double integrators (translation and rotation, weakly coupled)

## 2. Existing Control and Key Finding

Int-Ball2 **already has an internal controller** (Paper, Fig. 3): position/attitude profilers, position and attitude controllers, control allocation to 8 propellers. The paper says "feedback control" but does **not** state the controller type (PID is an assumption).

**Key finding:** In orbit, vSLAM navigation deviates from ground truth by ~60-90 mm (Paper, Table 5), while control error relative to the *estimated* pose is only ~1-3 mm. The internal controller converges accurately to the **estimated** pose, not necessarily the true one. Feedback from `/sensor_fusion/navigation` alone cannot remove this offset. An independent measurement, the **AR marker**, is needed. This is an on-orbit result; whether the simulator reproduces it is open.

## 3. Architecture Options

| Option | Description | Interface | Assessment |
|---|---|---|---|
| A | Replace inner loop entirely | `/ctl/wrench` | Highest effort and risk; internal loop already meets ±30 mm / ±2.5° |
| B | `/ctl/command` everywhere; marker error converted to small `MOVE_TO_RELATIVE_TARGET` steps | `/ctl/command` | Low risk, simple; possibly slow and coarse |
| **C (focus)** | **Hybrid:** `/ctl/command` between CheckPoints, own controller on `/ctl/wrench` at the CheckPoint using the marker | both | Targets the weak spot (marker-based fine alignment); handover must be verified |

**Hybrid idea:** Use the internal profiler and controller for transit (safe, stable, no own trajectory). At the CheckPoint, switch to a small own controller that drives the marker error to zero. The final phase needs only small forces over short distances, which limits risk compared with Option A.

**Suggested test order**
1. Option B end to end; measure how often Lv1/Lv2/Lv3 is reached and the time split (travel, rotation, settling, hold).
2. Only if insufficient and `/ctl/wrench` is allowed: add the hybrid final phase.

## 4. ROS Interfaces (Programming Manual 6.3.2)

| Interface | Type | Content | Frame / notes |
|---|---|---|---|
| `/sensor_fusion/navigation` | Topic, `Navigation.msg` | `pose` (PoseStamped), `twist` (linear and angular velocity), `a` (acceleration), `status` (NavigationStatus) | Frame not stated for this topic; NavigationStatus fields not described |
| `/ctl/status` | Topic, `CtlStatus.msg` | `pose`, `twist`, `a`, `type` (CtlStatusType control state) | Relevant states in section 6 |
| `/ctl/command` | Action, `CtlCommand.action` | Goal: `target` (PoseStamped) and `type`. Feedback: `time_to_go`, `pose_to_go`. Result: code 0 to 4, `stamp`, `type` | `MOVE_TO_ABSOLUTE_TARGET`: frame `iss_body`. `MOVE_TO_RELATIVE_TARGET`: frame `body`, relative to current pose. `STOP_MOVING`: target filled with 0 |
| `/ctl/wrench` | Topic, `geometry_msgs/WrenchStamped` | `force` [N], `torque` [Nm] | Frame `body`. The user program must manage reaching and stopping at the target itself |

The manual warns that sending `/ctl/wrench` while a `/ctl/command` move is active can cause unintended behavior depending on state transitions; state transitions must be fully verified if both are used.

## 5. Controller Inputs and Outputs

Items marked Proposal are my suggestion for own nodes, not part of the API.

### Inputs

| Data | Source | Content | Status |
|---|---|---|---|
| Vehicle state | `/sensor_fusion/navigation` | `pose`, `twist`, `a`, `status` | Confirmed; NavigationStatus fields unknown |
| Control state | `/ctl/status` | `type` (CtlStatusType), plus `pose`, `twist`, `a` | Confirmed |
| Command outcome | `/ctl/command` | Result code 0 to 4; feedback `time_to_go`, `pose_to_go` | Confirmed |
| Marker error | Marker-detection node (own) | Marker ID, pose relative to camera or image-plane offset, distance, roll angle, timestamp, validity flag | Proposal |
| Task | Mission node (own) | Target CheckPoint (position, attitude), marker ID, start signal for fine alignment, time budget | Proposal |

### Outputs

| Data | Destination | Content | Status |
|---|---|---|---|
| Force and torque | `/ctl/wrench` | `force` [N], `torque` [Nm] in frame `body`, saturated to actuator limits; zero wrench at handover or abort | Interface confirmed; limits only known from the paper (real robot) |
| Transit goal | `/ctl/command` | `MOVE_TO_ABSOLUTE_TARGET`, frame `iss_body` | Confirmed |
| Fallback correction | `/ctl/command` | `MOVE_TO_RELATIVE_TARGET`, frame `body`, small step from marker error | Interface confirmed; needs camera-to-body transform |
| Stop | `/ctl/command` | `STOP_MOVING`, target filled with 0 | Confirmed |
| Controller status | Mission node (own) | State (aligning, in tolerance, hold time reached, timeout, error) and current errors in position, centering, roll | Proposal |

## 6. Handover Between Command and Wrench

The protocol below is a proposal and must be verified in the simulator.

1. Transit: send a `MOVE_TO_ABSOLUTE_TARGET` goal and wait for the action result.
2. Confirm in `/ctl/status` that `type` changed from `MOVE_TO_ABSOLUTE_TARGET` (40) to `KEEP_POSE` (10) or `STOP_MOVING` (20). The manual names this transition as the completion signal.
3. Start publishing wrench commands only after that confirmation.
4. To leave the wrench phase, publish a zero wrench first, then send the next goal.
5. To interrupt a transit, call `cancel_goal()` and confirm that the action has ended before sending the next target.

| Result code | Meaning (from the name) | Proposed reaction |
|---|---|---|
| 0 `TERMINATE_SUCCESS` | Target reached | Check for `KEEP_POSE` in `/ctl/status`, then start the alignment |
| 1 `TERMINATE_ABORTED` | Goal aborted | Re-plan or retry once; otherwise fall back to relative commands |
| 2 `TERMINATE_TIME_OUT` | Move timed out | Retry or skip the CheckPoint depending on remaining mission time |
| 3 `TERMINATE_INVALID_NAV` | Navigation invalid | Send `STOP_MOVING`, wait for valid navigation, publish no wrench |
| 4 `TERMINATE_INVALID_CMD` | Command invalid | Check frame and values; never resend unchanged |

**Fallback (Option B):** At the CheckPoint, compute a small step from the marker error, transform it into the `body` frame and send it as `MOVE_TO_RELATIVE_TARGET`. This avoids the wrench handover entirely, but may be too slow for the 1 s hold. Not yet tested.

## 7. Requests to the Kibo Game API

This does not describe the Kibo game API; these requests come from the Rulebook and still need function names from the Programming Manual.

| Data | Why | Rulebook source |
|---|---|---|
| CheckPoint list (position and attitude each) | Setpoints for planning and control | 2.2.1, step 2: provided automatically |
| Marker detection result or camera image | Measurement for fine alignment; unclear whether a pose is delivered directly | Marker recognition is part of the scoring |
| Remaining time | Abort logic and time multiplier | 5 min limit; multiplier depends on remaining time |
| Tolerance levels Lv1 to Lv3 (if retrievable) | Target values for control quality | 2.3.1: levels exist, values not given |
| Completion report (mission node only) | Sent at the GoalPoint | 2.2.4 refers to the Programming Manual |

Not to request: AR marker poses (Table 2.2.2-2), start point and goal point are fixed and known in advance.

## 8. Controller and Observer Options for the Hybrid Final Phase

Only the final phase of Option C is considered.

**Controller (the control law; feedforward is a separate structural choice)**
- **PD, optionally small I:** Default for a double integrator. Needs force saturation. Add the I-term and anti-windup only if a steady offset (e.g. simulator disturbance) remains.
- **Feedforward:** Little value for short final moves; it matters for long, accelerated trajectories, which the internal profiler already handles in transit.
- **LQR/LQI:** For decoupled double integrators it reduces to PD/PID gains; no clear benefit unless coupling matters. Requires mass and inertia.
- **MPC, sliding mode:** Not considered; effort and review risk outweigh the benefit for a short, low-force phase.
- Attitude: use a quaternion-error controller (not Euler angles), including the roll about the line of sight.

**Observer (kept simple)**
- **Weighted blend:** Navigation estimate during transit, marker-derived pose for the final alignment.
- **Kalman filter:** Only if marker measurements prove noisy or intermittent (visible only when the marker is in view). Not needed to start.
- Velocity and acceleration are provided in `twist` and `a`; no differentiation of the pose is needed unless the signals prove too noisy.

## 9. Design Notes and Constraints

- **Rates:** navigation runs at 50 Hz, vSLAM at 15 Hz (paper). The marker measurement arrives at camera rate and may drop out, hence the validity flag.
- **Frames:** absolute goals use `iss_body`; relative goals and wrench use `body`. The Rulebook tables use the docking station as origin; the transform between the frames is not stated. Quaternion order is x, y, z, w.
- **Camera frame:** the marker error is measured in the camera frame, so a camera-to-body transform is needed for wrench and relative goals.
- **One owner:** only one component sends commands at a time; `/ctl/status` is the handover signal.
- **Saturation:** the paper's limits apply to the real robot; simulator values are unknown. Thrust delay matters for the design.
- **Unknown disturbance:** the simulator's microgravity module is not described.
- **One-shot final:** no re-run after program errors; JAXA safety-reviews the code. Collision detection and loss-of-position handling can be triggered by aggressive control.

## 10. Preliminary Assessment (Hypothesis, Not Yet Tested)

1. A full own controller (Option A) is hard to justify initially.
2. Option B or the hybrid C targets the real weakness, the navigation offset, using the marker.
3. Trajectory and visit order probably affect total time more than controller gains.

## 11. Open Questions

**Hybrid feasibility**
1. Does the internal controller keep holding the pose (`KEEP_POSE`) while wrench is published, and does it fight the wrench commands? The manual only warns.
2. Is `/ctl/wrench` allowed in the competition and in the JAXA code review?
3. Publish rate and latency of `/ctl/wrench`?

**Interfaces / model**

4. Meaning of the NavigationStatus fields and of `type` in the action result?
5. Relation between `iss_body` and the docking-station frame used in the Rulebook tables?
6. Camera-to-body transform for converting the marker error?
7. Type and parameters of the internal controller?
8. Simulator mass, inertia, thrust delay; does it reproduce the vSLAM bias? Magnitude and profile of the microgravity disturbance?

**Competition**

9. Numeric Lv1-Lv3 tolerances (position, marker centering, roll)?
10. Which camera defines "marker centered" (NavCam in the Rulebook figure vs. main camera in the paper)?
11. Kibo game API functions for CheckPoints, marker detection (direct pose or image), remaining time and tolerances?

**Validation**

12. Time split per run (travel, rotation, settling, hold) and settling time vs. the 1 s hold; basis for deciding whether a custom final-phase controller pays off.

