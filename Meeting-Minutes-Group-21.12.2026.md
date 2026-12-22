# Team Meeting – 21.12.2026

## 1. Meeting Overview

- **Date:** 21 December 2026
- **Meeting type:** Internal Team Meeting
- **Participants:** Tatheer, Maximilian, Jakob, Ming

The meeting focused on reviewing the technical progress, completed implementations and remaining challenges from the past four weeks.

Based on the current system performance, the team discussed further optimisation opportunities and defined the upcoming tasks for the Christmas break.

## 2. Progress Update – Last Four Weeks

### 2.1 Development Environment

- Jakob has completed the setup of the remote university PC.
- The remote PC is currently not shared with other users.

### 2.2 Current Simulator Performance

- The current high score achieved in the web simulator is **117 points**.
- Accuracy levels of 2 to 3 are consistently achieved.
- Mission execution time has been identified as the main limiting factor for achieving a higher overall score.
- Further optimisation opportunities include navigation, movement execution and the integration of the observer into the movement component.

### 2.3 Path Planning and Navigation

The path planner has been further developed beyond the initial minimum-distance approach.

Current optimisation considerations include:

- Minimising the total travel distance.
- Considering the required rotation between consecutive checkpoints.
- Evaluating the relationship between travel distance, rotation and mission execution time.
- Optimising checkpoint selection based on the expected overall score rather than distance alone.

Jakob is currently working on further improvements to the path planner.

### 2.4 Movement Performance

The current control approach does not appear to provide a significant improvement in movement speed.

Maximilian is investigating the movement characteristics of Int-Ball2 to determine whether certain movement directions or axes allow faster execution.

A dedicated test script will be implemented to measure and compare movement speeds across the different axes.

Depending on the results, a wrench-based approach may be investigated as an alternative. Its potential performance benefit must be evaluated against the additional implementation effort.

### 2.5 Observer Development

Ming has completed the implementation of the observer.

Current status:

- Observer implementation completed.
- Functional verification performed.
- Observed error of approximately 1 cm reported.
- Implementation merged into the repository.
- Corresponding documentation provided.

A comparative evaluation of mission performance with and without the observer has not yet been performed.

The next development step is the implementation of a controller that enables the movement component to utilise the observer.

### 2.6 Automated Simulator Testing

Maximilian has implemented an automated testing tool that allows multiple consecutive simulator runs.

The tool supports the evaluation of:

- Achieved accuracy levels.
- Overall scores.
- High scores across multiple runs.

This provides a basis for comparing different implementations and optimisation strategies under repeated simulator conditions.

## 3. Mission Optimisation Strategy

Based on the current simulator results and the high scores achieved by other teams, the team discussed alternative approaches to maximising the overall mission score.

Instead of exclusively focusing on achieving the optimal pose at every checkpoint, the following strategies should be investigated:

- Optimising the time bonus while maintaining high accuracy levels.
- Evaluating whether visiting every checkpoint is beneficial for the overall score.
- Considering the omission of distant checkpoints when the resulting time savings may provide a higher total score.
- Investigating whether AR markers can be detected during a fly-by without requiring a complete stop.
- Identifying special cases that may offer additional scoring opportunities.

The objective is to achieve the best possible balance between accuracy, checkpoint completion and mission execution time.

## 4. Upcoming Tasks & Next Steps

### Maximilian

- [ ] Implement a test script to measure movement speeds across different axes.
- [ ] Compare movement directions and identify potential execution-time improvements.
- [ ] Share the results with the team for further evaluation.

### Jakob

- [ ] Further optimise the path planner by considering both translation and rotation.
- [ ] Investigate alternative checkpoint selection strategies.
- [ ] Evaluate the trade-off between checkpoint completion, accuracy levels and time bonus.
- [ ] Investigate the feasibility of fly-by AR marker detection.

### Ming

- [ ] Perform comparative simulator tests with and without the observer.
- [ ] Evaluate the actual impact of the observer on mission performance.
- [ ] Implement the controller required to utilise the observer within the movement component.

### Tatheer

- [ ] Investigate the potential of a wrench-based movement approach following Maximilian's test results.
- [ ] Evaluate whether the expected performance improvement justifies the additional implementation effort.
- [ ] Clarify the submission deadline with Rishav.

### General / Team

- [ ] Investigate additional scoring opportunities and potential corner cases.
- [ ] Document relevant results and maintain the corresponding GitHub issues.

## 5. Open Questions

- Can movement speed be improved through the selection of specific movement axes or directions?
- Does the observer provide a measurable improvement in overall mission performance?
- Can AR markers be detected reliably during a fly-by?
- Would skipping selected checkpoints improve the overall score?
- Is a wrench-based movement approach worth the additional implementation effort?
- What is the confirmed submission deadline?

## 6. Meeting Schedule and Availability

The upcoming development tasks will be addressed during the Christmas break, taking individual availability into account.

- **Next scheduled team meeting:** 04 January 2027
- **Meeting format:** Online

All meetings until 16 January 2027 will be conducted in an online or hybrid format to accommodate remote participation.

Regular in-person meetings can resume after this period.