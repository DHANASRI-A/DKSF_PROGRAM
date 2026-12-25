# Dr. Kalam Silicon Forge Program

This repository contains my work, implementations, debugging records, and learning progress as part of the **Dr. Kalam Silicon Forge (DKSF) Program**.

## About the DKSF Program

The Dr. Kalam Silicon Forge Program is a hands-on learning initiative focused on understanding digital hardware design and the SoC development process. It provides an opportunity to work with RTL design, verification, debugging, and system-level hardware concepts through practical tasks.

Through this program, I am developing my understanding of how individual hardware blocks are designed, verified, and integrated into a larger system.
## Development Environment Setup

The development environment for this project was configured using **Crucible and the Igny CLI** on Ubuntu 22.04. The required tools were installed through a dedicated `kalam-vp` environment.

### Tools and Dependencies

The development environment uses the following tools:

- **Crucible** – Provides the environment for managing the development tools.
- **Igny CLI** – Used to initialize and manage the Crucible environment.
- **CMake** – Used for project configuration and build generation.
- **Verilator** – Used to compile and execute RTL designs.
- **SystemC** – Used by the virtual platform.
- **Make** – Used for build automation.
- **RISC-V GCC** – Used to compile firmware for the RISC-V processor.

### Installation References

> [!IMPORTANT]
> While following the CMake installation instructions in the Cheatsheet, an error was encountered. The CMake tool definition needs to be added to the Crucible registry before installation. Refer to the Getting Started guide for the corrected procedure.

1. [DKSF-VP Cheatsheet](https://github.com/IGNYTION-IO/igny-kalam-soc-vp/blob/main/docs/CHEATSHEET.md) – Commands for installing tools, building and running the virtual platform.
2. [Getting Started Guide](https://github.com/IGNYTION-IO/igny-kalam-soc-vp/blob/main/docs/GETTING_STARTED.md) – Detailed setup instructions, including the CMake tool definition.

### Repository Setup

The official [igny-kalam-soc-vp repository](https://github.com/IGNYTION-IO/igny-kalam-soc-vp) was cloned and used as the existing SoC virtual platform for development.

```bash
git clone https://github.com/IGNYTION-IO/igny-kalam-soc-vp.git
```

### Local Workspace Organization

The development workspace contains three separate directories:

| Directory | Purpose |
|---|---|
| `dksf-mentor` | Main workspace for developing and modifying our SoC RTL blocks. |
| `igny-kalam-soc-vp` | Existing SoC virtual platform used to build and test our RTL implementations. |
| `igny-kalam-soc-vp-build` | Separate CMake build directory containing generated build files and compiled outputs. |
## About This Repository

This repository maintains the work completed during the DKSF program. It includes RTL implementations, specifications, verification-related files, debugging documentation, and reflections from the weekly tasks.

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

## Week 1 – RTL Design and Debugging

Week 1 focuses on understanding RTL implementations, identifying design errors, correcting faulty logic, and verifying the corrected modules.

The tasks involve working with different digital hardware blocks, understanding their specifications, and ensuring that their implementations behave as expected.

### Work Completed

- Corrected the carry-out logic in the parameterized adder.
- Implemented signed and unsigned comparison logic in the comparator.
- Worked on the RTL implementations of the assigned hardware blocks.
- Analysed verification failures and documented the debugging process.
- Recorded the learning experience and challenges in the reflection document.

> [!IMPORTANT]
> The corrected adder passed 1518/1518 checks (10/10 points), and the comparator passed 512/512 checks (8/8 points).

## Documentation

| File | Description |
|---|---|
| `DEBUG.md` | Documents the bugs encountered, their causes, and the corrections made. |
| `REFLECTION.md` | Records weekly learning experiences, challenges, and reflections. |
| `spec/` | Contains the specifications for the assigned hardware blocks. |
| `rtl/` | Contains the RTL implementations. |
| `tb/` | Contains the provided testbench files. |

## Learning Focus

Through the DKSF program, I aim to strengthen my understanding of RTL design, hardware verification, debugging techniques, and the interaction between individual hardware blocks and the overall SoC.

---

**Repository:** [DKSF_PROGRAM](https://github.com/DHANASRI-A/DKSF_PROGRAM)
