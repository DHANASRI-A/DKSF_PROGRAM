# Dr. Kalam Silicon Forge (DKSF) Program

A repository documenting my learning journey, RTL implementations, debugging activities, and progress throughout the **Dr. Kalam Silicon Forge Program**.

---

## Table of Contents

- [About the Program](#about-the-program)
- [Development Environment](#development-environment)
  - [Tools and Dependencies](#tools-and-dependencies)
  - [Installation References](#installation-references)
  - [Repository Setup](#repository-setup)
  - [Local Workspace Organization](#local-workspace-organization)
- [About This Repository](#about-this-repository)
- [Repository Structure](#repository-structure)
- [Weekly Progress](#weekly-progress)
  - [Week 1 – RTL Design and Debugging](#week-1--rtl-design-and-debugging)
- [Documentation](#documentation)
- [Learning Objectives](#learning-objectives)

---

## About the Program

The **Dr. Kalam Silicon Forge (DKSF) Program** is a hands-on learning initiative focused on understanding digital hardware design and the SoC development process. It provides an opportunity to work with RTL design, verification, debugging, and system-level hardware concepts through practical tasks.

Through this program, I am developing my understanding of how individual hardware blocks are designed, verified, and integrated into a larger system.

## Development Environment

The development environment was configured using **Crucible and the Igny CLI** on Ubuntu 22.04. The required tools were installed through a dedicated `kalam-vp` environment.

### Tools and Dependencies

| Tool | Purpose |
|---|---|
| Crucible | Provides the environment for managing development tools. |
| Igny CLI | Used to initialize and manage the Crucible environment. |
| CMake | Used for project configuration and build generation. |
| Verilator | Used to compile and execute RTL designs. |
| SystemC | Used by the virtual platform. |
| Make | Used for build automation. |
| RISC-V GCC | Used to compile firmware for the RISC-V processor. |

### Installation References

The following official documentation was used to configure the development environment.

> [!IMPORTANT]
> An error was encountered while following the CMake installation instructions in the Cheatsheet. The CMake tool definition needs to be added to the Crucible registry before installation. Refer to the Getting Started guide for the corrected procedure.

1. **[DKSF-VP Cheatsheet](https://github.com/IGNYTION-IO/igny-kalam-soc-vp/blob/main/docs/CHEATSHEET.md)** – Installation commands, build instructions, and virtual platform usage.
2. **[Getting Started Guide](https://github.com/IGNYTION-IO/igny-kalam-soc-vp/blob/main/docs/GETTING_STARTED.md)** – Detailed environment setup instructions, including the CMake tool definition.

### Repository Setup

The official [igny-kalam-soc-vp](https://github.com/IGNYTION-IO/igny-kalam-soc-vp) repository was cloned and used as the existing SoC virtual platform for development.

```bash
git clone https://github.com/IGNYTION-IO/igny-kalam-soc-vp.git
```

### Local Workspace Organization

The development workspace is organized into three separate directories:

| Directory | Description |
|---|---|
| `dksf-mentor` | Main workspace for developing and modifying our SoC RTL blocks. |
| `igny-kalam-soc-vp` | Existing SoC virtual platform used to build and test RTL implementations. |
| `igny-kalam-soc-vp-build` | Separate CMake build directory containing generated build files and compiled outputs. |

## About This Repository

This repository maintains the work completed during the DKSF program. It includes RTL implementations, hardware specifications, verification-related files, debugging documentation, and reflections from the weekly tasks.

The repository is organized week-wise to keep the implementations and corresponding documentation structured and easy to navigate.

## Repository Structure

```text
DKSF_PROGRAM/
│
├── Pictures/
│   ├── bug1.png
│   └── result1.png
│
└── dksf-week1/
    ├── rtl/
    ├── spec/
    ├── tb/
    ├── lib/
    ├── tools/
    ├── DEBUG.md
    ├── REFLECTION.md
    ├── dksf_check.py
    └── .gitignore
```

## Weekly Progress

### Week 1 – RTL Design and Debugging

Week 1 focuses on understanding RTL implementations, identifying design errors, correcting faulty logic, and verifying the corrected modules.

The tasks involve working with different digital hardware blocks, understanding their specifications, and ensuring that their implementations behave as expected.

#### Work Completed

- Corrected the carry-out logic in the parameterized adder.
- Implemented signed and unsigned comparison logic in the comparator.
- Worked on the RTL implementations of the assigned hardware blocks.
- Analysed verification failures and documented the debugging process.
- Recorded the learning experience and challenges in the reflection document.

#### Verification Results

> [!IMPORTANT]
> The corrected adder passed **1518/1518 checks (10/10 points)**, and the comparator passed **512/512 checks (8/8 points)**.

## Documentation

The following documents provide additional details about the Week 1 activities.

| Document | Description |
|---|---|
| [`DEBUG.md`](dksf-week1/DEBUG.md) | Documents the bugs encountered, their root causes, and the corrections made. |
| [`REFLECTION.md`](dksf-week1/REFLECTION.md) | Records weekly learning experiences, challenges, and reflections. |
| [`rtl/`](dksf-week1/rtl/) | Contains the RTL implementations. |
| [`spec/`](dksf-week1/spec/) | Contains the specifications for the assigned hardware blocks. |
| [`tb/`](dksf-week1/tb/) | Contains the provided testbench files. |

## Learning Objectives

Through the DKSF program, I aim to strengthen my understanding of:

- RTL design and digital hardware implementation.
- Functional verification and debugging techniques.
- Hardware block-level testing.
- SoC architecture and system-level integration.
- The development flow from individual RTL blocks to a larger system.

---

**Repository:** [DHANASRI-A/DKSF_PROGRAM](https://github.com/DHANASRI-A/DKSF_PROGRAM)
