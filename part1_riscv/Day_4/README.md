# Day 4 — Basic RISC-V CPU Microarchitecture

**Status:** Complete — participant-confirmed Day 4; all 11 practicals documented. The introductory material, starter instruction-memory evidence, all five fetch/decode practicals and register-file read, ALU, write-back, register-file array and branch control captures are documented. All 11 practicals have been run with participant-supplied captures. The final waveform shows x14=0x2D (45); terminal self-check PASS and final x10 are outside the captured timeline and were not independently confirmed.

## Course structure

| Section | Lessons | Status |
| --- | ---: | --- |
| [Introduction](Introduction/README.md) | 3 | Concept and starter evidence saved |
| [Fetch and Decode](Fetch_and_Decode/README.md) | 7 | All 5 practical checkpoints documented |
| [RISC-V Control Logic](RISC_V_Control_Logic/README.md) | 8 | All 6 practicals documented; terminal self-check not captured |

[Course syllabus, part 1](screenshots/syllabus/Day_4_Syllabus_Part_1.png) · [Course syllabus, part 2](screenshots/syllabus/Day_4_Syllabus_Part_2.png)

The workshop develops a single CPU incrementally. The initial supplied assembly program computes the sum from 1 to 9 (45) once the complete design is correctly implemented. The practical roadmap groups related lecture activities; it is not a claim of completion of 18 lab exercises.

## Evidence policy

For each completed practical, save source, actual Makerchip URL, expected result tables (TXT and PNG), actual diagram and waveform, notes and results. Source-editor and simulation-log screenshots may be added when captured. Empty evidence folders are reserved for future captures. The starter capture only shows the instruction-memory interface. Practicals 01–11 have actual diagram and waveform evidence; all expected tables are theoretical. Practical 06's lower read ports and practical 07's result/result_valid rows and practical 08's write-port/result rows, and practical 09's register aliases, and practical 10's final register values are outside their screenshots. The practical 11 waveform shows the accumulated sum, but its final check_done/check_pass transition and final x10 fall past the right edge; a terminal capture and log were not supplied. Practical 03's branch immediate is abbreviated in the captured waveform.

## Day 4 completion

Participant confirmed Day 4 completion on 2 January 2027. All eleven agreed practicals have sources, expected tables, actual diagrams and waveforms, and supplied Makerchip project links. The final register trace directly shows the accumulated sum 45 (0x2D), 10 BLTs and 9 taken branches. Final x10 and the terminal PASS/log are not visible in the supplied evidence; those observations are not claimed independently. The [final Makerchip project](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-0jQc3L) and [self-check source](RISC_V_Control_Logic/programs/11_Final_CPU_Simulation_Verification.tlv) are available for reproducing the test.

[Updated illustrated workshop report](../Documentation/RISC_V_Workshop_Report.pdf) · [Editable report](../Documentation/RISC_V_Workshop_Report.md)

[Return to Part 1](../README.md)
