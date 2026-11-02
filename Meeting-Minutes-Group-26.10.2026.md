# Meeting Minutes – 26.10.2026

## Participants

- Tatheer Fatima Hussain
- Maximilian Oberländer
- Ming Gao
- Jakob Uhrhan

---

## 1. Project Status

- The simulator is running successfully on Max's and Jakob's setup.
- The literature review is not yet finished and should be completed by next week, especially in preparation for the first review / PDR.
- The team plans to participate in the reviews. Relevant review criteria and possible criticism points still need to be identified.
- The possibility of having the group meeting with the supervisor on Wednesday was discussed. It still needs to be clarified whether all team members have to attend.

---

## 2. System Components

The following main components were identified:

- Movement
- Path calculation / path planning
- Attitude control
- PID control loop
- Central controller for managing the individual components
- Communication with the provided API
- AR marker detection

The goal is to define clear interfaces between the individual nodes so that all team members can work independently and in parallel.

---

## 3. Simulator and API

- The simulator is currently running well.
- The robot position is published via a topic; see section 6.3.2 of the documentation.
- `ib2_user/start` must always be set at the beginning.
- The purpose of the Gravity Simulator still needs to be clarified.
- It should be checked whether there is a flag to check whether the Gravity Simulator is enabled or disabled.
- It needs to be clarified what information is published where within the system / API.

---

## 4. Checkpoints and AR Points

<img width="622" height="957" alt="Screenshot 2026-10-26 at 21 54 20" src="https://github.com/user-attachments/assets/88fd2031-640c-4543-9a0e-cf866edb3ba8" />

- It still needs to be clarified whether there is a separate checkpoint overview.
- It needs to be checked whether the checkpoint data changes for every new mission.

---

## 5. Literature Review and Reviews

- The literature review is still unfinished.
- It should be completed by next week.
- Relevant information for the first review / PDR should be prioritized.
- Criteria from the rulebook and relevant literature should be collected.
- Possible review criteria and criticism points should be identified.

---

## 6. To-Dos

| Task | Owner | Issue |
| --- | --- | --- |
| Check what information is published where | Max | TBD |
| Check whether checkpoint data changes for every mission | Max | TBD |
| Controller for communication with the API | Max | TBD |
| Extract relevant criteria from the rulebook and literature | Tatheer | TBD |
| Identify review criteria and possible criticism points | Tatheer | TBD |
| Investigate / implement movement of Int-Ball2 | Ming | TBD |
| Investigate / implement PID loop | Jakob | TBD |
| Complete literature review | Team | TBD |
| Create WBS / Work Breakdown Structure | Team | TBD |

---

## 7. Questions for Rishav

1. Is browser access to the simulator available?
2. Will there be an additional group meeting on Wednesday?
3. If yes, does the whole team need to attend?
4. What exactly does the Gravity Simulator do?
5. Is there a flag to enable or disable the Gravity Simulator?
6. Is there an additional DLR deadline relevant to the Preliminary Round?

---

## 8. Next Big Milestone

### Define APIs / Interfaces Between Nodes

The next big milestone is to define the interfaces between the individual nodes.

**Goal:** Enable all team members to work independently and in parallel on their respective components while maintaining a clear integration structure.

---

## 9. Project Organization

### Weekly Team Meeting

**Monday, 10:00–11:15**  
**Room 139**

Will be booked my Tatheer Fatima Hussain.

### Documentation

The GitHub Wiki will be used for:

- Meeting minutes
- Team availability
- Important decisions
- Relevant project documentation
- Useful links and resources

---

## 10. Team Availability

| Team Member | Date | Availability |
| --- | --- | --- |
| Jakob | 04.11.–06.11.2026 | Unavailable |

---

## Open Points for Next Meeting

- Complete literature review
- Clarify open questions with Rishav
- Define node responsibilities
- Define interfaces between nodes
- Create initial WBS
- Prepare for the first review / PDR