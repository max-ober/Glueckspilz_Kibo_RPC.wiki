# Work Breakdown Structure

← [[Home]]

This page documents the current Work Breakdown Structure (WBS) of Team Glückspilz.

The WBS represents the project scope and tasks currently known to the team. It is intentionally kept at a high level and will be extended as new implementation, integration and testing activities are identified.

---

## WP1 – Project Management & Documentation

**Main responsibility:** Tatheer Fatima Hussain

### Scope

- Project planning and coordination
- GitHub Issue and Milestone structure
- Wiki documentation
- Meeting Minutes and Decision Log
- Work Breakdown Structure
- Project templates

### Relevant Issues

- #9 – Create initial WBS breakdown
- #10 – Add LaTeX and PowerPoint templates to the repository

---

## WP2 – Requirements & Review Preparation

**Main responsibility:** Tatheer Fatima Hussain

### Scope

- Kibo-RPC requirements and constraints
- Relevant Int-Ball / Int-Ball2 literature
- Review preparation
- PDR criteria and potential criticism points

### Relevant Issues

- #5 – Extract relevant criteria from Rulebook and literature – completed
- #6 – Identify review criteria and potential criticism points – completed

### Related Wiki Documentation

- [[Requirements & Technical Background]]
- [[PDR Preparation]]

---

## WP3 – Simulator & API Understanding

**Main responsibility:** Maximilian Oberländer

### Scope

- Simulator setup and understanding
- CheckPoint behaviour
- Published data, topics and interfaces
- Initial understanding of API communication

### Relevant Issues

- #1 – Set up Kibo-RPC simulator and verify initial mission execution – completed
- #2 – Identify what data is published where
- #3 – Check whether checkpoint data changes between missions – completed
- #4 – Investigate controller communication with the Kibo-RPC API – completed

---

## WP4 – Navigation & Path Planning

**Current responsibilities:** Maximilian Oberländer / Ming Gao

### Scope

- Int-Ball2 movement
- Navigation behaviour
- Route / path planning

### Relevant Issues

- #7 – Investigate Int-Ball2 movement / control – Ming Gao
- #12 – Implement pathfinding script – Maximilian Oberländer

---

## WP5 – Control

**Main responsibility:** Jakob Uhrhan

### Scope

- Investigation of the PID control loop
- Understanding relevant feedback and control behaviour

### Relevant Issue

- #8 – Investigate PID control loop – Jakob Uhrhan

---

## Current Dependencies

### Requirements → Technical Development

The technical solution must remain consistent with the requirements extracted from the Rulebook and Programming Manual.

### Simulator / API Understanding → Navigation & Control

Movement, path planning and control depend on understanding the available simulator data, topics and APIs.

### Path Planning → Movement / Control

The pathfinding component determines the desired route, while movement / control is responsible for executing it.

### Movement / Control → PID Investigation

The PID investigation supports the later control approach required to reach and maintain the required position and attitude.

### All Technical Work Packages → PDR Preparation

Findings from the current investigations provide the technical basis for the Preliminary Design Review.

These dependencies are preliminary and will be refined as the system architecture and interfaces become clearer.

---

## Current WBS Overview

```text
Kibo-RPC – Team Glückspilz
│
├── WP1 Project Management & Documentation
│   ├── WBS
│   ├── GitHub / Wiki structure
│   ├── Meeting documentation
│   └── Project templates
│
├── WP2 Requirements & Review Preparation
│   ├── Rulebook / requirements
│   ├── Literature
│   └── PDR preparation
│
├── WP3 Simulator & API Understanding
│   ├── Simulator setup
│   ├── CheckPoint behaviour
│   ├── Published data / topics
│   └── API communication
│
├── WP4 Navigation & Path Planning
│   ├── Int-Ball2 movement / control investigation
│   └── Pathfinding
│
└── WP5 Control
    └── PID control investigation
```

---

## Development Principle

The WBS currently contains only work packages and tasks that have already been identified or discussed by the team.

It intentionally does not define future implementation details that have not yet been agreed.

Additional implementation, integration, testing and documentation work packages will be added as the technical architecture develops and new tasks are identified by the team.