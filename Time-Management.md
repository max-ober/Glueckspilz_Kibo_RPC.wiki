# Time Management

This page documents the current **time management and project schedule** for the Kibo-RPC project of **Team Glückspilz**.

The schedule is based on the Work Breakdown Structure and maps the eleven main Work Packages onto the remaining project period.

For readability, the detailed Sub-Work Packages are not shown separately in the Gantt overview. Their timing is derived from the corresponding main Work Package.

The project schedule currently covers the period from **calendar week 43/2026 to calendar week 05/2027**.

---

## Schedule Overview

| Work Package | Start | End |
|---|---:|---:|
| **WP 1 – Project Management** | KW 43/2026 | KW 05/2027 |
| **WP 2 – Documentation & Reviews** | KW 43/2026 | KW 05/2027 |
| **WP 3 – Literature & Requirements Review** | KW 44/2026 | KW 44/2026 |
| **WP 4 – Development Environment & Toolchain** | KW 43/2026 | KW 46/2026 |
| **WP 5 – System Architecture & Interfaces** | KW 44/2026 | KW 47/2026 |
| **WP 6 – Path Planning / Navigation** | KW 44/2026 | KW 50/2026 |
| **WP 7 – Computer Vision & AR Marker Processing** | KW 46/2026 | KW 50/2026 |
| **WP 8 – Mission Execution / Int-Ball2 Interaction** | KW 46/2026 | KW 50/2026 |
| **WP 9 – Control** | KW 45/2026 | KW 50/2026 |
| **WP 10 – Integration & Testing** | KW 50/2026 | KW 51/2026 |
| **WP 11 – Final Validation & Submission** | KW 02/2027 | KW 03/2027 |

---

## WP 1 – Project Management

**Planned period:**  
KW 43/2026 – KW 05/2027

Project Management runs throughout the complete project.

It includes:
- Team coordination
- Meeting organisation
- Task and Issue Management
- Schedule and deadline tracking
- Progress monitoring
- Risk and blocker tracking
- Decision management

Because these activities support all other Work Packages, WP 1 remains active until the end of the project.

---

## WP 2 – Documentation & Reviews

**Planned period:**  
KW 43/2026 – KW 05/2027

Documentation and review preparation also run throughout the complete project.

The main review-related activities are:

- **PDR Preparation:** mainly KW 45/2026
- **PDR Milestone:** KW 46/2026
- **CDR Preparation:** KW 52/2026 – KW 01/2027
- **CDR Milestone:** KW 03/2027
- **Final Presentation Preparation:** KW 04/2027
- **Final Presentation Milestone:** KW 05/2027

The CDR preparation is intentionally planned before the actual CDR milestone so that the period directly before the code submission can focus primarily on final validation and submission.

---

## WP 3 – Literature & Requirements Review

**Planned period:**  
KW 44/2026

The requirements and literature review was planned as an early project activity.

The main goals were to:
- Understand the competition requirements
- Review the Programming Manual
- Review relevant Int-Ball / Int-Ball2 literature
- Consolidate the technical constraints and open questions

This Work Package has already been completed and provides the basis for the later technical development.

---

## WP 4 – Development Environment & Toolchain

**Planned period:**  
KW 43/2026 – KW 46/2026

The development environment is also an early priority because all implementation work depends on a functional and reproducible setup.

This includes:
- Local development environments
- Simulator setup
- GitHub repository workflow
- Shared university environment / VM

The current plan is to complete the shared university environment during this period as well.

---

## WP 5 – System Architecture & Interfaces

**Planned period:**  
KW 44/2026 – KW 47/2026

The software architecture and interfaces are defined early so that the technical Work Packages can be developed consistently.

This includes:
- System decomposition
- Node responsibilities
- Data flow
- API / ROS interfaces
- Coordinate frames and pose representation

The architecture provides the common structure required by Path Planning, Computer Vision, Mission Execution and Control.

---

## WP 6 – Path Planning / Navigation

**Planned period:**  
KW 44/2026 – KW 50/2026

Path Planning starts relatively early because the planned route and checkpoint sequence are required by the later mission execution.

The main activities include:
- Processing checkpoint and GoalPoint data
- Developing the PathFinder
- Planning the checkpoint sequence
- Creating movement targets
- Validating the result in simulation

The first PathFinder implementation is already available and has been tested in the simulator.

---

## WP 7 – Computer Vision & AR Marker Processing

**Planned period:**  
KW 46/2026 – KW 50/2026

Computer Vision starts after the initial requirements, environment and architecture work.

The planned activities include:
- Camera model and calibration
- Image distortion handling
- AR marker detection
- Relative pose and alignment

The goal is to provide the information required for accurate checkpoint alignment.

---

## WP 8 – Mission Execution / Int-Ball2 Interaction

**Planned period:**  
KW 46/2026 – KW 50/2026

Mission Execution is planned in parallel with Computer Vision and Control.

This Work Package focuses on:
- Mission state handling
- Executing movement commands
- Checkpoint progression
- Checkpoint achievement handling
- Int-Ball2 interaction
- Competition interfaces and reporting

The timing allows the mission flow to be developed while Path Planning, Vision and Control are progressing.

---

## WP 9 – Control

**Planned period:**  
KW 45/2026 – KW 50/2026

Control starts early enough to investigate the available movement and attitude-control options before final integration.

The main activities include:
- Translational control
- Attitude / orientation control
- Controller selection
- Controller tuning where required
- Force and torque limitations
- Stability considerations

The goal is to determine the simplest control solution that satisfies the mission requirements reliably.

---

## WP 10 – Integration & Testing

**Planned period:**  
KW 50/2026 – KW 51/2026

Integration and Testing is deliberately planned before the Christmas period.

The planned sequence is:

- **KW 50:** Component Integration
- **KW 51:** End-to-End Mission Integration and Testing

The goal is to combine the major technical components and achieve a complete mission execution before the holiday period.

This reduces the risk of discovering major integration problems shortly before the final submission.

---

## Christmas Break

The period from **24 December 2026 to 6 January 2027** is treated as a project break.

During this period:

- No mandatory team meetings are planned
- No regular technical development work is expected
- Team members should not be required to work during the Christmas and New Year holidays

The only planned activity is **individual and flexible CDR preparation**, which can be completed independently and at each team member's own pace.

The intention is to maintain a reasonable work-life balance while still reducing the workload before the final submission phase.

---

## WP 11 – Final Validation & Submission

**Planned period:**  
KW 02/2027 – KW 03/2027

The final validation and submission phase is deliberately kept separate from the normal development and integration activities.

The main focus during this period is:
- Final system validation
- Regression and acceptance testing
- Final issue fixing
- Code freeze
- Submission preparation
- Competition submission

The goal is to keep **KW 02 and KW 03** as focused as possible on the final release.

---

## Milestones

| Milestone | Planned Date / Period |
|---|---|
| **Preliminary Design Review (PDR)** | KW 46/2026 |
| **Christmas Project Break** | 24.12.2026 – 06.01.2027 |
| **Critical Design Review (CDR)** | KW 03/2027 |
| **JAXA Code Submission** | 20.01.2027 |
| **Final Presentation** | 05.02.2027 |

---

## Planning Strategy

The current schedule follows several general planning principles:

- Requirements and environment setup are completed early.
- Technical Work Packages are developed partly in parallel.
- Integration is planned before the Christmas period.
- The Christmas holidays are not treated as regular project working time.
- CDR preparation is moved forward to reduce workload during the final submission phase.
- KW 02 and KW 03 are mainly reserved for final validation and submission.
- The final presentation is prepared after the code submission.

This schedule represents the current project baseline and may be adjusted if technical dependencies or project progress require changes.

---

## Related Documentation

- [Work Breakdown Structure](Work-Breakdown-Structure)

For the detailed Work Package descriptions, including responsibilities, inputs, dependencies, tasks and expected results, refer to the Project Management documentation.