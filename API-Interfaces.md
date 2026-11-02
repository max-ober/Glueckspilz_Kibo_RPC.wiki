# Documentation for this Projects Nodes and Interfaces
This page documents the relevant APIs for how the custom ROS nodes developed in this project interface with each other and with the Kibo API.
Establishing and documenting the APIS is the responsibility of this projects System Engineer Maximilian Oberländer.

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

## Custom Topics
TBD

## Custom Services
TBD

## Custom Actions
TBD

## Custom Scripts
### 1. Pathfinder
**Description**

Given the checkpoint data, finds the shortest path to visit them all. Implemented as a TSP and solved using Held-Karp algorithm.

**Inputs**
| I/O Type |Kibo or Custom | Name | Class / Message Type | Notes |
| -------- | ------- | ------- | ------- | ------- |
| function | Custom | `solve_tsp` | `p: list[dict], s: dict, t: dict` | p: all checkpoints without s and t <br>s: starting checkpoint <br> t: terminus checkpoint |

**Outputs**
| I/O Type |Kibo or Custom | Name | Class / Message Type | Notes |
| -------- | ------- | ------- | ------- | ------- |
| function | Custom | `solve_tsp` | `tuple[distance: float, id_path: list[int]]` | distance: the length of the full shortest path <br> id_path: shortest path given as the IDs of the checkpoints
