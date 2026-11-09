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
TBD

## Custom Services
TBD

## Custom Actions
TBD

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