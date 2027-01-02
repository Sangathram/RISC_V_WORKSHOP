# Day 4 — Basic RISC-V CPU Microarchitecture

**Status:** In progress. The introductory material, starter instruction-memory evidence, all five fetch/decode practicals and register-file read, ALU, write-back, register-file array and branch control captures are documented. Final CPU self-check is prepared and awaiting simulation.

## Course structure

| Section | Lessons | Status |
| --- | ---: | --- |
| [Introduction](Introduction/README.md) | 3 | Concept and starter evidence saved |
| [Fetch and Decode](Fetch_and_Decode/README.md) | 7 | All 5 practical checkpoints documented |
| [RISC-V Control Logic](RISC_V_Control_Logic/README.md) | 8 | Practicals 06–10 captured; practical 11 prepared |

[Course syllabus, part 1](screenshots/syllabus/Day_4_Syllabus_Part_1.png) · [Course syllabus, part 2](screenshots/syllabus/Day_4_Syllabus_Part_2.png)

The workshop develops a single CPU incrementally. The initial supplied assembly program computes the sum from 1 to 9 (45) once the complete design is correctly implemented. The practical roadmap groups related lecture activities; it is not a claim of completion of 18 lab exercises.

## Evidence policy

For each completed practical, save source, actual Makerchip URL, expected result tables (TXT and PNG), actual diagram and waveform, notes and results. Source-editor and simulation-log screenshots may be added when captured. Empty evidence folders are reserved for future captures. The starter capture only shows the instruction-memory interface. Practicals 01–10 have actual diagram and waveform evidence; all expected tables are theoretical. Practical 06's lower read ports and practical 07's result/result_valid rows and practical 08's write-port/result rows, and practical 09's register aliases, and practical 10's final register values are outside their screenshots. Practical 03's branch immediate is abbreviated in the captured waveform.

## Current next step

Open [11_Final_CPU_Simulation_Verification.tlv](RISC_V_Control_Logic/programs/11_Final_CPU_Simulation_Verification.tlv) in Makerchip, compile and simulate. Compare the visible check_sum, check_instructions, check_taken, check_branches, check_pass and check_fail against the [expected table](RISC_V_Control_Logic/screenshots/truth_table/11_Final_CPU_Simulation_Verification_Truth_Table.txt). Capture the waveform at completion and the simulation PASS/FAIL log.

[Return to Part 1](../README.md)
