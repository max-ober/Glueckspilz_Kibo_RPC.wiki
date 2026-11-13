# Documentation for this Projects Nodes and Interfaces
This page documents the relevant APIs for how the custom ROS nodes developed in this project interface with each other and with the Kibo API.
Establishing and documenting the APIs is the responsibility of this projects System Engineer Maximilian Oberländer.

## Overview

[[https://github.com/max-ober/Glueckspilz_Kibo_RPC/wiki/figures/ROS_Map.png]]

## Custom Nodes
### 1. Maestro
**Description**

This is the main controller node. It will implement the actual decision logic and talk directly to the other main nodes.

**Inputs**
| I/O Type |Kibo or Custom | Name | Class / Message Type | Notes |
| -------- | ------- | ------- | ------- | ------- |
| Service  | Kibo | `/mission/get_checkpoints` | `CheckPoints` | Gets Checkpoint data <br> `from krpc_ib2_msgs.srv import CheckPoints` |
| Topic | Custom | `/glueckspilz/aruco` | TBD | Aruco data and position when visible in camera feed |



**Outputs**
| I/O Type |Kibo or Custom | Name | Class / Message Type | Notes |
| -------- | ------- | ------- | ------- | ------- |
| Topic | Custom | `/glueckspilz/target` | TBD | Send mover node where to move and look (?) |

### 2. Mover
TBD

### 3. Observer
TBD

## Custom Topics
### 1. /glueckspliz/aruco
TBD

## Custom Services
TBD

## Custom Actions
### 1. /glueckspilz/move_to_target
**Description**

Tells the Mover to move the Intball to a specific pose. Uses the courser moving API which should be more reliable for large distances.

- Server: Mover
- Client(s): Maestro

**Variables**:
| Phase | Name | Type | Description |
| -------- | ------- | ------- | ------- |
| 1. Goal | target | `geometry_msgs/pose` | where to move to |
| 2. Feedback | distance | `float32` | current distance to goal |
| 3. Result | success | `bool` | did the movement work |
| 3. Result | distance | `float32` | current distance to goal |
| 3. Result | position | `geometry_msgs/pose` | the pose the movement finished in |

**Cancel behavior** <br>
If this action is canceled, the Mover shall immediately decelerate and hold its current position.

### 2. /glueckspilz/nudge_to_target
**Description**

Tells the Mover to slightly adjust the ball. Uses the custom controller to fine tune the balls position when its still off after using `/glueckspilz/move_to_target`.

- Server: Mover
- Client(s): Maestro

**Variables**:
| Phase | Name | Type | Description |
| -------- | ------- | ------- | ------- |
| 1. Goal | target | `geometry_msgs/pose` | where to move to |
| 1. Goal | lvl1 | `geometry_msgs/pose` | Attitude and position accuracy for lvl1 |
| 1. Goal | lvl2 | `geometry_msgs/pose` | Attitude and position accuracy for lvl2 |
| 1. Goal | lvl3 | `geometry_msgs/pose` | Attitude and position accuracy for lvl3 |
| 2. Feedback | delta | `geometry_msgs/pose` | current position and attitude error |
| 2. Feedback | best_lvl_pointing | `int32` | current best pointing level achieved |
| 2. Feedback | best_lvl_position | `int32` | current best position level achieved |
| 3. Result | success | `bool` | did the movement work |
| 3. Result | delta | `geometry_msgs/pose` | position and attitude error when finished |
| 3. Result | position | `geometry_msgs/pose` | the pose the movement finished in |

**Cancel behavior** <br>
If this action is canceled, the Mover shall immediately decelerate and hold its current position.

### 3. /glueckspilz/look_at_aruco
**Description**

Tells the Mover to look at the aruco tag visible and correct its attitude automatically. Do this until action is canceled. Optionally somehow use info from `/glueckspilz/aruco` to correct attitude as well.

- Server: Mover
- Client(s): Maestro

**Variables**:
| Phase | Name | Type | Description |
| -------- | ------- | ------- | ------- |
| 1. Goal | target | `geometry_msgs/point` | where to look at |
| 1. Goal | lvl1 | `geometry_msgs/Quaternion` | Pointing level 1 accuracy required |
| 1. Goal | lvl2 | `geometry_msgs/Quaternionnion` | Pointing level 2 accuracy required |
| 1. Goal | lvl3 | `geometry_msgs/Quaternion` | Pointing level 3 accuracy required |
| 2. Feedback | delta | `geometry_msgs/Quaternion` | current attitude error |
| 2. Feedback | best_lvl | `int32` | current best pointing level achieved |
| 3. Result | success | `bool` | did the movement work |
| 3. Result | delta | `geometry_msgs/pose` | position and attitude error when finished |
| 3. Result | position | `geometry_msgs/pose` | the pose the movement finished in |

**Cancel behavior** <br>
If this action is canceled, the Mover shall immediately decelerate and hold its current position.

## Custom Scripts
### 1. Pathfinder
**Description**

Given the checkpoint data, finds the shortest path to visit them all. Implemented as a TSP and solved using Held-Karp algorithm.

**Functions**

| Name | Input | Output | Notes |
| -------- | ------- | ------- | ------- |
| `solve_tsp` | `p: list[dict], s: dict, t: dict` <br> p: all checkpoints without s and t <br>s: starting checkpoint <br> t: terminus checkpoint | `tuple[distance: float, id_path: list[int]]` <br> distance: the length of the full shortest path <br> id_path: shortest path given as the IDs of the checkpoints | - |

### 2. Report Sender
**Description**

Sends the final report of at the end of the mission.

**Functions**
TBD