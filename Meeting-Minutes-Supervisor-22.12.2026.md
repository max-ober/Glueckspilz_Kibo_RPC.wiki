# Weekly Catch-up with Rishav – 22.12.2026

## 1. Meeting Overview

- **Date:** 22 December 2026
- **Meeting type:** Weekly Supervisor Meeting
- **Participants:** Tatheer, Maximilian, Jakob, Ming, Rishav

The meeting focused on the current system performance, further technical optimisation opportunities, upcoming work packages and organisational aspects of the remaining project phases.

## 2. Technical Progress and Optimisation

### 2.1 Path Planning and Cost Model

Jakob is currently working on improving the cost model and path planning strategy.

The following points were discussed:

- Further optimisation of mission execution time.
- Improvement of the path planning algorithm.
- Evaluation of alternative strategies to maximise the overall mission score.
- Comparison with higher scores reported by other participating teams.

A score of approximately 220 points has been reported in the competition forum. Rishav indicated that the other JMU team has achieved a comparable score.

### 2.2 Movement and Control Strategy

The potential of alternative movement and control strategies was discussed.

Rishav indicated that the other JMU team is using the wrench topic.

#### Internal Follow-up Discussion

Following the supervisor meeting, the following approach was agreed upon:

- Investigate movement execution using the wrench topic.
- Develop a suitable controller, initially without observer integration.
- Tatheer will assess the implementation effort and break down the required work into individual tasks.
- Depending on the estimated workload, the implementation may be divided among team members.
- Maximilian may investigate the wrench topic independently of Tatheer's implementation.
- Further investigation of the control topic may be omitted in favour of the wrench-based approach.

### 2.3 Vision and Perception

Ming reported an observed error of approximately 1 cm.

Rishav highlighted the importance of evaluating this result in the context of the actual project requirements.

Further evaluation should address:

- Whether the achieved accuracy is sufficient for the mission requirements.
- Whether the implemented solution provides a measurable benefit.
- Whether the implementation is suitable for integration and use by other team members.

## 3. Development and Verification Principles

Rishav emphasised the importance of systematically tracking technical changes and their impact on system performance.

For each relevant modification, the team should document:

- The implemented change.
- The motivation behind the change.
- The corresponding test results.
- The observed improvement or potential drawbacks.

This allows all team members to review the results and adapt their implementations accordingly.

The remaining workload should be distributed equally among the team members.

## 4. Upcoming Reviews and Deadlines

### 4.1 Code Submission

The DLR code submission deadline has not yet been confirmed.

Rishav will follow up on the official deadline and inform the team once further information is available.

### 4.2 Critical Design Review (CDR)

Alternative dates for the CDR were discussed:

- 12 January 2027
- 26 January 2027

Tatheer will coordinate the preferred date with the team and communicate the result to Rishav.

Time Management was identified as one of the topics to be addressed during the CDR.

Further details regarding the presentation structure will be coordinated within the team.

**Update (22 December 2026):**

Following the internal team poll, all four team members
agreed on 26 January 2027 for the CDR. Rishav confirmed
the date and the regular meeting slot from 09:00 to 10:00.
The room has already been booked.

### 4.3 Final Presentation

Rishav will coordinate the scheduling of the final presentation.

Further information will be communicated once available.

## 5. Action Items

### Jakob

- [ ] Continue improving the path planning algorithm.
- [ ] Refine the cost model.
- [ ] Evaluate strategies for improving the overall mission score.

### Ming

- [ ] Evaluate the achieved perception accuracy against the mission requirements.
- [ ] Verify the practical benefit of the implemented solution.
- [ ] Assess its suitability for system integration.

### Maximilian

- [ ] Continue investigating movement performance.
- [ ] Coordinate potential contributions to the wrench-based movement approach.

### Tatheer

- [ ] Assess the scope and implementation effort of the wrench-based movement approach.
- [ ] Identify the required work packages and dependencies.
- [ ] Coordinate further task allocation based on the estimated workload.
- [ ] Coordinate the CDR date with the team.
- [ ] Communicate the preferred CDR date to Rishav.

### Rishav

- [ ] Confirm the DLR code submission deadline.
- [ ] Coordinate the scheduling of the final presentation.

### General / Team

- [ ] Document relevant technical changes and their impact.
- [ ] Compare optimisation results through systematic testing.
- [ ] Ensure a balanced distribution of the remaining workload.