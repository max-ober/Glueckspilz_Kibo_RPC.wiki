## 1. Scope and Objective

The Robot Movement work package focuses on observing, analyzing, and supporting the movement execution of Int-Ball2.

The main objective is to understand the robot's movement behavior and investigate how navigation data can be used for trajectory analysis and further system integration.

## 2. Simulation Environment

A local Docker-based Kibo-RPC simulation environment has been set up.

Initial simulation runs were executed to observe the robot's mission progression and movement behavior.

## 3. ROS Navigation Data

The following ROS topics are currently under investigation:

- `/sensor_fusion/navigation`
- `/nav/true/navigation`

The navigation messages contain information relevant to robot position, orientation, and movement.

These data are intended to support trajectory analysis and movement monitoring.

## 4. Data Collection Concept

A ROS-based navigation data collector has been developed as an initial approach.

The planned output is a CSV file containing timestamped navigation information.

The collected data may be used for:

- Position, orientation and velocity analysis
- Trajectory visualization
- Investigation of movement between a checkpoint and another checkpoint

The data collection pipeline is currently under verification.

## 5. Current Status

- Local Docker simulation environment set up
- Initial simulation run executed successfully
- Checkpoint progression observed
- ROS navigation data topics identified
- Initial navigation data collector developed

## 6. Next Steps

- Verify CSV generation during an active simulation
- Validate the collected navigation data
- Analyze robot trajectories
- Investigate movement execution between checkpoints