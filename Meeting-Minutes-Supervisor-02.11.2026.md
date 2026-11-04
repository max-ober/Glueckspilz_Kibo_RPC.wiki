# Weekly Catch-up with Rishav – 02 November 2026

**Team:** Glückspilz  
**Supervisor:** Rishav Mani Sharma

> Ming could not attend this meeting.

## Meeting Goal

Present the current project status, discuss the next technical and project-management steps, and receive feedback regarding the upcoming Preliminary Design Review.

---

## 1. Project Status

The team presented the current high-level project roadmap:

1. Research & Setup
2. Architecture & Interfaces
3. Core Development
4. Integration & Testing
5. Reviews & Presentation

Project management and documentation run in parallel across all phases.

The roadmap represents the expected development flow and does not define permanent responsibilities for individual team members.

---

## 2. Weekly Technical Status

The team briefly presented the current work from the previous week.

Main topics included:

- Simulator and API investigation
- Checkpoint and marker behavior
- Pathfinding
- Int-Ball2 movement commands
- Control strategy
- Requirements and technical background
- Project-management and documentation setup

A major current technical focus is defining the required system nodes and the interfaces between them.

---

## 3. Agreed Next Steps

The team will focus on the following five areas:

### 1. Define System Nodes & APIs

Create a common understanding of:

- required nodes/components,
- responsibilities of each component,
- inputs and outputs,
- ROS topics / services / API calls,
- dependencies between components.

### 2. Validate in Simulator

Validate the current technical approaches in the simulator, including:

- pathfinding,
- movement behavior,
- coordinate-frame assumptions,
- camera information where relevant.

### 3. Evaluate Control Approach

Start with the simpler existing movement commands and evaluate their performance before adding additional control logic.

If required, more advanced control approaches can then be evaluated.

Actuator limitations, especially maximum torque, must be considered.

### 4. Update Project Structure

Improve:

- Work Breakdown Structure,
- time-management overview,
- task deadlines,
- repository / Wiki organization.

### 5. Prepare Preliminary Design Review

Prepare the PDR structure and assigned presentation content.

---

# Supervisor Feedback & Guidance

## Preliminary Design Review

Rishav provided the following guidance for the PDR:

- Total presentation duration should be approximately **15–20 minutes**.
- Presentation time should be divided approximately equally between team members.
- Project management should be clearly visible.
- The WBS should be included.
- A clear time-management / project timeline should be presented.
- The provided LaTeX template contains information related to time management and should be reviewed.
- Technical implementation decisions should be explained.
- The team should show how the overall system is envisioned and how the project is expected to be completed.
- Technical concepts should primarily be presented on an appropriate abstract / design level rather than focusing only on implementation details.
- Presentation quality and presentation skills are also part of the review.

---

## Technical Feedback

### Coordinate Frames / Pose

Coordinate frames must be considered carefully when working with position and orientation.

Relevant questions include:

- Is a value expressed in the world coordinate system or another frame?
- How are position and orientation represented between different components?

### Control & Observers

Rishav highlighted the question of how the orientation error should be computed for a controller.

Possible topics to investigate:

- geometric control,
- orientation-error representation,
- observer design.

For noisy measurements, a low-pass filter may be an option for observer/input filtering.

### PID Derivative Term

The derivative component of PID control can be difficult to calculate robustly using numerical differentiation.

If velocity information is directly available, using the measured velocity may be preferable to numerically differentiating the position error.

### Dual Quaternions

Dual quaternions were mentioned by the professor as a possible approach.

They are **optional and not a project requirement**.

### Checkpoint Information

The checkpoint information / level boundaries appear to be published through the available topics.

Rishav will verify whether the published information is correct and can be relied upon.

---

## Follow-up Clarification: Absolute Movement Command

After the meeting, the `move absolute` command was checked again.

It was confirmed that the command uses a **pose**, not only a position.

This means the target can contain both:

- position, and
- orientation / rotation.

This is relevant for planning movements where Int-Ball2 needs to reach a target position while also pointing in a required direction.

---

# Open Points / Supervisor Follow-ups

## Shared Ubuntu Environment

**Current status:**

- The university computer has been set up.
- Remote access is still being configured.

**Supervisor follow-up:**

Rishav will provide another update once remote access is available, expected within approximately one week.

---

## DLR Registration / Deadlines

No new information is currently available.

**Supervisor follow-up:**

Rishav will provide an update once he receives further information, hopefully by the next meeting.

---

## Gravity Simulator

No new information is currently available regarding how the team can determine whether the Gravity Simulator functionality is active.

**Supervisor follow-up:**

Rishav will provide an update after receiving further information from the Kibo-RPC side.

---

## Checkpoint Topic Information

Rishav will verify whether the checkpoint information published through the available topics is correct and reliable.

---

# Supervisor To-Dos

| Follow-up | Owner | Status |
|---|---|---|
| Provide update on remote access to the shared Ubuntu system | Rishav | Open |
| Provide DLR registration / deadline update | Rishav | Open |
| Provide Gravity Simulator update | Rishav | Open |
| Verify checkpoint information published through topics | Rishav | Open |

---

# Team Follow-ups

| Topic | Next Step |
|---|---|
| System Architecture | Define required nodes/components and interfaces |
| Simulator | Validate current technical approaches |
| Control | Evaluate existing commands before adding additional controllers |
| Project Management | Revise WBS and time-management structure |
| PDR | Prepare assigned presentation sections |

---

## Next Review

The next major review is the **Preliminary Design Review (PDR)** during the week of **09 November 2026**.