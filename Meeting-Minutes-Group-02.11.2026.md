# Team Meeting – 02 November 2026

**Time:** 10:00–11:30  
**Location:** Gruppenraum 139  
**Team:** Glückspilz

## Meeting Goal

Review the current technical and project-management status, identify blockers, define the next technical steps, and prepare the upcoming Preliminary Design Review (PDR).

---

## 1. Weekly Status

### Max

- Investigated the simulator and API interfaces.
- Checkpoint positions change for each mission and are randomized.
- AR marker positions remain fixed and their absolute positions are available through published topics.
- Current pathfinding solution calculates an exact path rather than an approximation.
- The pathfinding solution still needs to be validated in the simulator.
- Current blocker: the system nodes and their APIs/interfaces need to be defined before further implementation can be structured properly.

### Ming

- Tested the Int-Ball2 movement command.
- The system controls eight fans; individual fan control is technically possible but is currently not considered necessary.
- The exact behavior and information provided by `ctl_range` still needs to be investigated.

### Jakob

- Discussed the current control approach.
- Using a PID controller over the complete trajectory may not be necessary.
- Possible approaches include PID or LQ control, although the additional benefit of a more complex controller still needs to be evaluated.
- Int-Ball2 already contains internal control functionality.
- Current recommendation: first test the simpler movement command and evaluate its performance before adding additional control logic.
- Switching between command modes needs to be handled carefully.
- Maximum torque limitations need to be considered.

### Tatheer

- Reviewed relevant Rulebook and literature requirements.
- Prepared review / PDR criteria.
- Continued project-management and documentation setup.
- The current WBS needs to be revised into a more useful structure.
- A clearer time-management overview for the project is required.

---

## 2. Technical Discussion

### System Architecture & Nodes

The next major technical milestone is to define the system architecture and the interfaces between its components.

Current high-level components include:

- Movement
- Path planning / path calculation
- Attitude control
- Control loop
- Central controller
- API communication
- AR marker detection

The following questions still need to be answered:

- Which nodes/components are actually required?
- What is the responsibility of each node?
- What input does each node receive?
- What output does each node provide?
- Which topics, services or API calls are used?
- Which components depend on each other?
- Which components can be developed independently?

The goal is to define the interfaces well enough that development can continue in parallel without unnecessary dependencies between team members.

### Additional Technical Points

- Camera parameters and camera information are documented in the handbook and need to be reviewed where relevant.
- Vector calculations between checkpoints and AR markers may be required to determine the desired direction.
- It still needs to be clarified how image distortion and camera calibration are handled in the simulator and in the real system.
- `range` refers to force and torque.
- Coordinate frames need to be considered carefully because markers/checkpoints and Int-Ball2 data may use different reference frames.

---

## 3. Preliminary Design Review Preparation

**Target:** Week of 09 November 2026

Current planned presentation content:

| Topic | Responsible |
|---|---|
| Short overview of the challenge | Ming |
| Work Breakdown Structure | Tatheer |
| Requirements / Environment | Jakob |
| Time Management | Tatheer |
| Detailed technical work / reasoning | Jakob, Ming, Max |
| API / ROS architecture | Max |
| Next Steps | Max |

Open presentation decision:

- Screenshots vs. live demonstration still needs to be decided.

The PDR should also cover:

- Mission understanding / project goal
- Requirements and relevant criteria
- System architecture
- WBS
- Development environment
- Simulator status
- Technical approach
- Timeline / milestones
- Next steps

---

## 4. Project Management

The current project-management structure needs further refinement.

Main focus:

- Revise the WBS.
- Introduce a clearer time-management structure.
- Define deadlines for individual tasks/issues.
- Improve the overview of task progress and dependencies.
- Keep GitHub Issues, Wiki documentation and project planning aligned.

---

## 5. Action Items

| Action | Owner |
|---|---|
| Revise WBS | Tatheer |
| Prepare / improve time-management overview | Tatheer |
| Review Max's Pull Request | Tatheer |
| Clarify library question related to the Pull Request | Tatheer |
| Review newly added documentation and move relevant information to the Wiki if needed | Tatheer |
| Test whether the provided LaTeX / Overleaf template works locally | Tatheer |
| Define required nodes and APIs/interfaces | Team |
| Validate pathfinding approach in the simulator | Max |
| Investigate remaining `ctl_range` questions | Ming |
| Continue evaluation of the control approach | Jakob |
| Prepare assigned PDR slides | All |

---

## 6. Important Dates

| Event | Date |
|---|---|
| Preliminary Design Review | Week of 09.11.2026 |
| Critical Design Review | Week of 18.01.2027 |
| JAXA Preliminary Round Code Submission | 20.01.2027 |
| Final Presentation | 05.02.2027 |