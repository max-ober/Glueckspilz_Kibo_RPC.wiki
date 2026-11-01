# Requirements & Technical Background

← [[Home]]

This page consolidates the currently relevant mission requirements, evaluation criteria and technical background for Team Glückspilz.

The information is based on the official 7th Kibo-RPC documentation and relevant Int-Ball / Int-Ball2 literature.

---

## Mission Requirements

- Int-Ball2 starts at the Dock Station.
- The mission timer starts after undocking.
- A mission contains between 6 and 12 CheckPoints depending on the difficulty level.
- CheckPoint configurations contain random elements and may differ between executions.
- Int-Ball2 must visit the required CheckPoints and finally reach the GoalPoint.
- At each CheckPoint, the relative position and attitude with respect to the corresponding AR marker must be determined.
- For successful CheckPoint passing, the required position, AR-marker alignment and attitude conditions must be satisfied simultaneously for 1 second.
- The mission completion report must be submitted at the GoalPoint.
- The complete mission including the completion report must be finished within 5 minutes.

---

## Randomization and Unknown Parameters

The following information is known in advance:

- Start position
- Rounding completion report position and attitude
- Total number of CheckPoints
- CheckPoint range
- AR marker positions and IDs
- GoalPoint position

The individual CheckPoint configuration contains random parameters.

The following information is intentionally not provided:

- Exact CheckPoint position and attitude pattern used during a simulation execution
- Gravity generation pattern of the microgravity module

The software must therefore avoid relying on fixed mission configurations or undocumented disturbance behaviour.

---

## Evaluation Criteria

CheckPoint scoring evaluates:

1. Position accuracy
2. AR marker alignment in the camera
3. Attitude accuracy

All three conditions must be satisfied for 1 second.

The final CheckPoint passing level is determined by the lowest achieved level among these three criteria.

The final score also considers the remaining mission time.

The Preliminary Round executes the submitted program 10 times under different random conditions and uses the average score.

This means that the solution should balance:

- Accuracy
- Robustness
- Speed
- Route efficiency

---

## Programming Constraints

The following provided interfaces are mandatory and must not be removed:

- `/ib2_user/start`
- `/ib2_user/stop`
- `/ib2_user/ready`

The provided user-program template forms the basic mission flow. Team-specific route-planning and decision-making logic is added within the designated user-editable sections.

Robust error handling should later include timeouts, failed movement handling, Action cancellation and safe program termination.

---

## Technical Background – Int-Ball2

### Navigation and Control

The real Int-Ball2 is a six-degree-of-freedom free-flying robot.

Its onboard navigation system uses visual SLAM and sensor fusion to estimate position, velocity, attitude and angular velocity for guidance and control.

The Kibo-RPC challenge does not require the team to recreate this complete onboard navigation architecture. The literature instead provides technical background for understanding the robot's actual behaviour.

### Disturbances

Stable maneuvering under disturbances is an important design challenge for Int-Ball2.

The real GNC system considers disturbance forces and torques. This is particularly relevant to the challenge because the simulator also contains a disturbance module whose exact gravity-generation pattern is undisclosed.

### Propulsion

Int-Ball2 uses a compact propeller-based propulsion system designed for six-degree-of-freedom motion.

The propulsion system creates both forces and torques and provides technical context for the team's movement and PID-control investigations.

### Verification

Int-Ball2 development used several verification environments, including software simulation, hardware-in-the-loop testing, ground-based microgravity testing and on-orbit evaluation.

For the project, simulator results should therefore be validated carefully and undocumented simulator behaviour should not be treated as a guaranteed property of the real system.

---

## Open Questions

- How can participants determine whether the Gravity Simulator is currently active?
- Are there additional DLR-specific registration requirements or deadlines?

These questions are currently being clarified externally.

---

## References

### Official Documentation

- JAXA – The 7th Kibo Robot Programming Challenge Rulebook
- JAXA – Kibo-RPC 7th Programming Manual
- JAXA – The 7th Kibo Robot Programming Challenge Guidebook

### Literature

- Hirano et al. – Int-Ball2: On-Orbit Demonstration of Autonomous Intravehicular Flight and Docking for Image Capturing and Recharging
- Nishishita et al. – GNC Design and Orbital Performance Evaluation of ISS Onboard Autonomous Free-Flying Robot Int-Ball2
- Mitani et al. – Int-Ball2: Compact High-Torque Propulsion System Actively Utilizes Propeller Air Drag Polarity
- Yamaguchi et al. – Int-Ball2: ISS JEM Internal Camera Robot with Increased Degree of Autonomy – Design and Initial Checkout
- Mitani et al. – Int-Ball: Crew-Supportive Autonomous Mobile Camera Robot on ISS/JEM