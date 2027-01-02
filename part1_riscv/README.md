# RISC-V WORKSHOP

## Anurag Institute Chip Design Program

**Participant:** B. Sangathram

**Institution:** Anurag University

**Department:** Electronics and Communication Engineering

## Introduction

This repository documents the RISC-V workshop, including ISA, GNU toolchain, Spike simulation, ABI, basic RTL verification, and Day 3 digital design using TL-Verilog and Makerchip.

## Software Tools

- Ubuntu VirtualBox
- Docker
- GNU GCC
- RISC-V GCC
- Spike ISA Simulator
- Icarus Verilog
- PicoRV32
- Makerchip (TL-Verilog)
- Git and GitHub

## Day 1 - RISC-V ISA and GNU Toolchain

- Native GCC compilation
- RISC-V cross-compilation
- Spike simulation
- Assembly instruction analysis
- Integer number representation

[View Day 1 Documentation](Day_1/README.md)

![Day 1 Simulation](Day_1/screenshots/02_Spike_Simulation.png)

## Day 2 - ABI and RTL Verification

- C and assembly integration
- Application Binary Interface
- Assembly instruction analysis
- Icarus Verilog
- PicoRV32 CPU simulation

[View Day 2 Documentation](Day_2/README.md)

![Day 2 Simulation](Day_2/screenshots/05_CPU_Verification.png)

## Day 3 - Digital Logic and TL-Verilog

- Logic gates and vector arithmetic
- Single-bit and vector multiplexers
- Half and full adders
- Combinational calculator
- Sequential up/down counter, D flip-flop, accumulator and calculator
- Pipelined arithmetic, error detection and two-cycle calculator
- Validity-based computation, controlled feedback, memory store and recall

**Day 3: 18 practicals documented across four sections.**

[View Day 3 Documentation](Day_3/README.md) · [Combinational Logic](Day_3/Combinational_Logic/README.md) · [Sequential Logic](Day_3/Sequential_Logic/README.md) · [Pipelined Logic](Day_3/Pipelined_Logic/README.md) · [Validity](Day_3/Validity/README.md)

![Day 3 Counter Waveform](Day_3/Sequential_Logic/screenshots/waveforms/08_Up_Down_Counter_Waveform.png)

## Day 4 — Basic RISC-V CPU Design

[View Day 4 Documentation](Day_4/README.md) — introduction, fetch and decode, and RISC-V control logic. Starter evidence and the visually checked instruction-fetch practical are saved; instruction-type decoding is prepared.

## Workshop Report — Day 1 to Day 3

The updated **43-page technical report** brings together Day 1 ISA and toolchain work, Day 2 ABI and PicoRV32 RTL verification, and all 18 Day 3 TL-Verilog practicals with Makerchip diagrams, waveforms and linked truth/state tables.

- [Combined Workshop Report (PDF)](Documentation/RISC_V_Workshop_Report.pdf)
- [Editable Technical Report (Markdown)](Documentation/RISC_V_Workshop_Report.md)
- [Documentation Index](Documentation/README.md)

| Day | Topic | Documentation status |
| --- | --- | --- |
| 1 | RISC-V ISA and GNU toolchain | Documented |
| 2 | ABI and RTL verification | Documented; recorded PicoRV32 result: 45, PASS |
| 3 | Digital logic with TL-Verilog and Makerchip | All 18 practicals documented |
| 4 | [Basic RISC-V CPU design](Day_4/README.md) | In progress; instruction fetch documented |

Day 3 captures support visual waveform comparisons with theoretical truth/state tables; they are not independent exhaustive assertion-based tests.

## Learning Outcomes

- Understanding RISC-V ISA
- Cross-compiling C programs
- Analyzing assembly instructions
- Understanding ABI and register usage
- Performing basic CPU RTL simulation
- Designing combinational and sequential logic using TL-Verilog
- Interpreting circuit diagrams and simulation waveforms in Makerchip
- Understanding pipeline stage alignment, validity and state/memory feedback

## References

- https://github.com/vsdip/vsd-riscv2
- https://github.com/YosysHQ/picorv32

## Acknowledgement

Thanks to VLSI System Design and Anurag University
for providing this learning opportunity.
