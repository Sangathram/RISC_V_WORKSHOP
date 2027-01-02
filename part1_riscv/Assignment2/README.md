# Assignment 2 | TL-Verilog Pipelined Arithmetic

![Language](https://img.shields.io/badge/Language-TL--Verilog-blue)
![Platform](https://img.shields.io/badge/Platform-Makerchip-orange)
![Pipeline](https://img.shields.io/badge/Pipeline-2%20Stages-purple)
![Result](https://img.shields.io/badge/Observed%20Result-138-green)

## Student Information

| Parameter | Details |
|-----------|---------|
| Student Name | B. Sangathram |
| Student ID | 25EG504H03 |
| Selected Numerical ID | 50403 |
| Institution | Anurag University |
| Department | ECE |
| Assignment | 2 |
| Design Language | TL-Verilog |
| Simulation Platform | Makerchip |

## Project Overview

This assignment implements a Student-ID-based
two-stage pipelined arithmetic circuit with
alternate-cycle valid control using TL-Verilog.

## Student ID Selection

25EG504H03 -> 2550403 -> 50403

Alphabetic characters were removed and the
last five numerical digits were selected
in their original order, according to the
faculty clarification.

## Design Specifications

| Parameter | Value |
|-----------|-------|
| A | 50 |
| B | 4 |
| C | 3 |
| D | 12 |
| Operation | Y = (A-B) x C |
| Pipeline Depth | 2 stages |
| Valid Control | Alternate cycles |
| Expected Output | 138 |
| Observed Output | 138 |
| Hexadecimal Output | 0x8A |

## Manual Calculation

Y = (50 - 4) x 3

Y = 46 x 3

**Y = 138**

## Pipeline Architecture

![Pipeline Architecture](screenshots/01_Pipeline_Architecture.png)

| Stage | Function |
|-------|----------|
| @0 | Input preparation and valid generation |
| @1 | Subtraction and operand forwarding |
| @2 | Multiplication and output validation |

## Actual Simulation Waveform

![Simulation Waveform](screenshots/02_Simulation_Waveform.png)

The captured waveform shows the expected
intermediate result of 46 and final output
of 138, with alternating valid signals.

## Simulation Results

| Signal | Expected | Observed | Status |
|--------|----------|----------|--------|
| Difference | 46 | 0x2E | Match |
| Output Y | 138 | 0x8A | Match |
| Error | 0 | 0 | Match |

## Simulation Log

![Simulation Log](screenshots/03_Simulation_Log.png)

## Repository Structure

    Assignment2/
    |-- README.md
    |-- source/
    |   `-- pipelined_arithmetic.tlv
    |-- screenshots/
    |   |-- 01_Pipeline_Architecture.png
    |   |-- 02_Simulation_Waveform.png
    |   |-- 03_Simulation_Log.png
    |   |-- 04_TL_Verilog_Source.png
    |   |-- 05_Makerchip_Design_Architecture.png
    |   |-- 06_Makerchip_Waveform_Verification.png
    |   `-- 07_Makerchip_Signal_Analysis.png
    |-- Documentation/
    |   |-- Assignment_2_Report.md
    |   |-- Student_ID_Derivation.md
    |   |-- Pipeline_Architecture.md
    |   |-- Waveform_Analysis.md
    |   |-- Cycle_by_Cycle_Analysis.md
    |   `-- Questions_and_Answers.md
    `-- verification/
        |-- Expected_Results.md
        `-- Simulation_Results.md

## Documentation

| Document | Link |
|----------|------|
| Complete Assignment Report | [View Report](Documentation/Assignment_2_Report.md) |
| Student ID Derivation | [View](Documentation/Student_ID_Derivation.md) |
| Pipeline Architecture | [View](Documentation/Pipeline_Architecture.md) |
| Waveform Analysis | [View](Documentation/Waveform_Analysis.md) |
| Cycle-by-Cycle Analysis | [View](Documentation/Cycle_by_Cycle_Analysis.md) |
| Viva Questions and Answers | [View Q&A](Documentation/Questions_and_Answers.md) |
| Expected Results | [View](verification/Expected_Results.md) |
| Actual Simulation Results | [View](verification/Simulation_Results.md) |
| TL-Verilog Source Code | [View Source](source/pipelined_arithmetic.tlv) |

## How to Run

1. Open https://makerchip.com/ide/
2. Load the TL-Verilog source file.
3. Compile and simulate the design.
4. Open the DIAGRAM and WAVEFORM tabs.
5. Verify the arithmetic output and valid signals.

## Conclusion

The captured simulation demonstrates the
expected arithmetic result of 138 using
a two-stage TL-Verilog arithmetic pipeline
with alternate-cycle valid control.

---

**Submitted by B. Sangathram**

**25EG504H03 | ECE | Anurag University**


## Additional Makerchip Simulation Evidence

### 1. TL-Verilog Design and Pipeline Architecture

![Makerchip Design Architecture](screenshots/05_Makerchip_Design_Architecture.png)

The Makerchip editor and architecture diagram
demonstrate the implementation of the two-stage
arithmetic pipeline.

- @0: Input initialization and valid generation.
- @1: Subtraction and operand forwarding.
- @2: Multiplication and output validation.

### 2. Arithmetic and Waveform Verification

![Makerchip Waveform Verification](screenshots/06_Makerchip_Waveform_Verification.png)

The simulation waveform demonstrates the
intermediate subtraction result of 0x2E (46)
and final multiplication result of 0x8A (138).

The alternating valid signals demonstrate
transaction validity and pipeline propagation.

### 3. Internal Signal and Data Flow Analysis

![Makerchip Signal Analysis](screenshots/07_Makerchip_Signal_Analysis.png)

The NAV-TLV view highlights the difference signal
and its corresponding waveform.

The subtraction output of 46 is forwarded
to the multiplication stage, producing the
expected result of 138.

The output is meaningful only when valid_out = 1.
