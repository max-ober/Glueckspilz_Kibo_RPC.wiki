
# 1. Important Dates

- **21.10.2026, 11:00–12:00** – Supervisor meeting
- **09.11.2026** – Preliminary Design Review
- **16.01.2027** – Critical Design Review
- **20.01.2027** – Program submission
- **January 2027** – Preliminary Round
- **05.02.2027** – Final Presentation

**Grading:** Individual

---

# 2. Mission / Task

The scenario assumes that a leak has been reported in the Kibo module.

The task is to use **Int-Ball2** to collect inspection data at specific checkpoints in order to help locate the possible leak.

General mission flow:

1. Int-Ball2 undocks.
2. Visit the required checkpoint.
3. Move into the required position.
4. Keep the corresponding AR marker in view for approximately 1 second.
5. Repeat until all checkpoints have been completed.
6. Move to the final goal point.
7. Report completion status and final result.

The collected inspection data is then integrated and analyzed to determine whether there is an actual leak or a false alarm.

---

# 3. Programming Environment

The planned development environment includes:

- Ubuntu
- Git
- ROS
- C++
- Python

The team should document:

- Required software versions
- Relevant documentation
- Development setup
- Project timeline and milestones

A project-management tool should be used to keep the development organized.

---

# 4. Development Plan

### Step 0 – Literature Review

- Review relevant literature.
- Extract important criteria and requirements.
- Include relevant publications about Int-Ball2.

This task can be carried out in parallel with the initial setup.

### Step 1 – Setup Development Environment

- Set up the required programming environment.
- Follow the provided Programming Manual.

### Step 2 – Test the Simulator

The simulator should be tested thoroughly before implementation begins.

Questions to investigate include:

- What feedback does the simulator provide?
- What values should be expected?
- How does communication with the simulator work?

This is expected to be one of the largest initial tasks.

### Steps 3 and 4 – Implementation

Development can be divided into parallel work packages.

- Implement mission steps 2 and 3.
- Implement mission steps 4 and 5.
- Continuously test and validate the implemented components.
- Each team member can focus on a specific part of the implementation.
- Documentation should be maintained alongside development.

### Step 5 – Final Testing

- Perform final integrated tests of the complete code.
- Final testing should ideally begin **at least one week before submission**.

### Step 6 – Submission

- **Program submission deadline: 20.01.2027**

---

# 5. Development Environment – Open Question

A common development environment should be considered, especially because some team members use macOS.

Possible solutions discussed:

- Shared Ubuntu virtual machine
- Cloud-based VM
- Centrally hosted machine accessible by all team members

The goal would be to provide a consistent Ubuntu environment and avoid different local development setups.

---

# 6. Communication

- Discord can be used for team communication.
- The team should have a regular call approximately once per week.

---

# 7. Work Package Structure

The work packages and responsibilities should be documented in a structured format.

A common LaTeX template can be used for the work-package documentation.

---

# 8. Next Steps

- Complete the literature review.
- Extract technical and evaluation criteria.
- Set up the development environment.
- Test and understand the simulator.
- Define the technical work packages.
- Define responsibilities within the team.
- Prepare for the Preliminary Design Review.