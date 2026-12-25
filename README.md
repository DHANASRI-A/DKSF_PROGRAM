# Dr. Kalam Silicon Forge Program

This repository contains my work, implementations, debugging records, and learning progress as part of the **Dr. Kalam Silicon Forge (DKSF) Program**.

## About the DKSF Program

The Dr. Kalam Silicon Forge Program is a hands-on learning initiative focused on understanding digital hardware design and the SoC development process. It provides an opportunity to work with RTL design, verification, debugging, and system-level hardware concepts through practical tasks.

Through this program, I am developing my understanding of how individual hardware blocks are designed, verified, and integrated into a larger system.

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
