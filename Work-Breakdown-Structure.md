# Work Breakdown Structure

This page documents the current **Work Breakdown Structure (WBS)** for the Kibo-RPC project of **Team Glückspilz**.

The WBS covers the complete project lifecycle, from project coordination and requirements analysis to technical development, integration, validation and final submission.

For a clearer overview, the project is divided into four main areas:

1. **Project Framework**
2. **Foundations**
3. **Technical Development**
4. **Integration & Delivery**

The graphical WBS used for the Preliminary Design Review only shows the eleven main Work Packages. The corresponding Sub-Work Packages are documented below.

---

## 1. Project Framework

The Project Framework contains the activities that coordinate and support the project throughout its complete duration.

### WP 1 – Project Management

**Purpose:**  
Coordinate the project throughout all phases and maintain an overview of responsibilities, deadlines, progress, risks and open decisions.

**Sub-Work Packages:**
- **WP 1.1 – Project Coordination & Meetings**
- **WP 1.2 – Task & Issue Management**
- **WP 1.3 – Schedule & Time Management**
- **WP 1.4 – Risk & Decision Management**

**Main Results:**
- Coordinated project activities
- Assigned and tracked tasks
- Updated schedule and progress overview
- Documented decisions, risks and blockers

---

### WP 2 – Documentation & Reviews

**Purpose:**  
Maintain understandable and up-to-date project documentation and prepare the team for the major project reviews and presentations.

**Sub-Work Packages:**
- **WP 2.1 – Project Documentation**
- **WP 2.2 – PDR Preparation**
- **WP 2.3 – CDR Preparation**
- **WP 2.4 – Final Presentation Preparation**

**Main Results:**
- Current project documentation
- Meeting Minutes
- PDR presentation
- CDR presentation
- Final presentation

---

## 2. Foundations

The Foundations provide the technical and organisational basis required before the main implementation can be developed reliably.

### WP 3 – Literature & Requirements Review

**Purpose:**  
Build a reliable understanding of the competition requirements and the Int-Ball2 technical environment and translate these findings into implementation-relevant requirements.

**Sub-Work Packages:**
- **WP 3.1 – Rulebook & Competition Requirements**
- **WP 3.2 – Programming Manual & Technical Requirements**
- **WP 3.3 – Literature Review**
- **WP 3.4 – Requirements Consolidation**

**Main Results:**
- Consolidated requirement set
- Technical background summary
- Relevant competition and technical constraints
- Identified open questions

---

### WP 4 – Development Environment & Toolchain

**Purpose:**  
Provide a stable and reproducible development environment for implementation, simulation and collaboration.

**Sub-Work Packages:**
- **WP 4.1 – Local Development Setup**
- **WP 4.2 – Shared University Environment**
- **WP 4.3 – Simulator Setup**
- **WP 4.4 – Version Control & Repository Setup**

**Main Results:**
- Functional local development environments
- Functional shared university environment
- Working simulator setup
- Version-controlled project repository
- Reproducible development workflow

---

### WP 5 – System Architecture & Interfaces

**Purpose:**  
Define the structure of the team's software system, the responsibilities of its components and the interfaces through which they communicate.

**Sub-Work Packages:**
- **WP 5.1 – System Decomposition**
- **WP 5.2 – Node Responsibilities & Data Flow**
- **WP 5.3 – API / ROS Interface Definition**
- **WP 5.4 – Coordinate Frames & Pose Representation**

**Main Results:**
- Defined software architecture
- Defined component responsibilities
- Defined data flow
- Interface overview
- Consistent coordinate-frame and pose conventions

---

## 3. Technical Development

The Technical Development area contains the main implementation tasks of the project.

### WP 6 – Path Planning / Navigation

**Purpose:**  
Determine an efficient route through the required checkpoints and convert the planned path into usable navigation targets for mission execution.

**Sub-Work Packages:**
- **WP 6.1 – Checkpoint / Goal Processing**
- **WP 6.2 – Path Planning Algorithm**
- **WP 6.3 – Trajectory / Movement Planning**
- **WP 6.4 – Path Planning Validation**

**Main Results:**
- Validated PathFinder implementation
- Planned checkpoint sequence
- Movement targets for mission execution
- Simulator validation of the path-planning behaviour

---

### WP 7 – Computer Vision & AR Marker Processing

**Purpose:**  
Process camera and AR-marker information required for accurate checkpoint alignment.

**Sub-Work Packages:**
- **WP 7.1 – Camera Model & Calibration**
- **WP 7.2 – Image Distortion Handling**
- **WP 7.3 – AR Marker Detection**
- **WP 7.4 – Relative Pose / Alignment**

**Main Results:**
- Documented camera and distortion model
- AR-marker processing pipeline
- Relative pose and alignment information for mission execution

---

### WP 8 – Mission Execution / Int-Ball2 Interaction

**Purpose:**  
Handle the actual mission flow, execute the planned movements and use the required Int-Ball2 and competition interfaces.

**Sub-Work Packages:**
- **WP 8.1 – Mission State & Sequence Handling**
- **WP 8.2 – Movement Command Execution**
- **WP 8.3 – Checkpoint Achievement Handling**
- **WP 8.4 – Competition Interface & Reporting**

**Main Results:**
- Executable mission sequence
- Movement-command handling
- Checkpoint progression and achievement handling
- Required competition communication and reporting

---

### WP 9 – Control

**Purpose:**  
Provide reliable translational and rotational control while respecting the available Int-Ball2 commands and actuator limitations.

**Sub-Work Packages:**
- **WP 9.1 – Translational Control**
- **WP 9.2 – Attitude / Orientation Control**
- **WP 9.3 – Controller Selection & Tuning**
- **WP 9.4 – Actuator Limits & Stability**

**Main Results:**
- Selected control strategy
- Tuned controller or command parameters where required
- Stable position and orientation behaviour
- Consideration of relevant force and torque limitations

---

## 4. Integration & Delivery

The final project area combines the individual technical components into a complete mission solution and prepares the final competition submission.

### WP 10 – Integration & Testing

**Purpose:**  
Integrate the individual technical components into one complete system and verify the functional behaviour, robustness and performance of the resulting mission solution.

**Sub-Work Packages:**
- **WP 10.1 – Component Integration**
- **WP 10.2 – End-to-End Mission Integration**
- **WP 10.3 – Functional & Simulator Testing**
- **WP 10.4 – Robustness & Performance Verification**

**Main Results:**
- Integrated mission system
- Successful end-to-end mission execution
- Simulator test results
- Identified remaining issues
- Robustness and performance findings

---

### WP 11 – Final Validation & Submission

**Purpose:**  
Validate the final solution against the project and competition requirements and prepare a compliant release candidate for submission.

**Sub-Work Packages:**
- **WP 11.1 – Final System Validation**
- **WP 11.2 – Regression / Acceptance Testing**
- **WP 11.3 – Code Freeze & Submission Preparation**
- **WP 11.4 – JAXA / DLR Submission**

**Main Results:**
- Validated final release candidate
- Regression and acceptance test results
- Code freeze
- Submission-ready package
- Final competition submission

---

## WBS Overview

| Area | Work Packages |
|---|---|
| **Project Framework** | WP 1 Project Management, WP 2 Documentation & Reviews |
| **Foundations** | WP 3 Literature & Requirements Review, WP 4 Development Environment & Toolchain, WP 5 System Architecture & Interfaces |
| **Technical Development** | WP 6 Path Planning / Navigation, WP 7 Computer Vision & AR Marker Processing, WP 8 Mission Execution / Int-Ball2 Interaction, WP 9 Control |
| **Integration & Delivery** | WP 10 Integration & Testing, WP 11 Final Validation & Submission |

---

## Related Documentation

- [Time Management](Time-Management)

For the detailed Work Package descriptions, including responsibilities, start and end dates, inputs, dependencies, tasks and expected results, refer to the Project Management documentation.