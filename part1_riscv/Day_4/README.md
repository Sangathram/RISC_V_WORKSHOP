# Day 4 — Basic RISC-V CPU Microarchitecture

**Status:** In progress. The introductory material, starter instruction-memory evidence and all five fetch/decode practicals are documented. Register-file read is prepared and awaiting simulation.

## Course structure

| Section | Lessons | Status |
| --- | ---: | --- |
| [Introduction](Introduction/README.md) | 3 | Concept and starter evidence saved |
| [Fetch and Decode](Fetch_and_Decode/README.md) | 7 | All 5 practical checkpoints documented |
| [RISC-V Control Logic](RISC_V_Control_Logic/README.md) | 8 | Practical 06 prepared; simulation pending |

[Course syllabus, part 1](screenshots/syllabus/Day_4_Syllabus_Part_1.png) · [Course syllabus, part 2](screenshots/syllabus/Day_4_Syllabus_Part_2.png)

The workshop develops a single CPU incrementally. The initial supplied assembly program computes the sum from 1 to 9 (45) once the complete design is correctly implemented. The practical roadmap groups related lecture activities; it is not a claim of completion of 18 lab exercises.

## Evidence policy

For each completed practical, save source, actual Makerchip URL, expected result tables (TXT and PNG), actual diagram and waveform, notes and results. Source-editor and simulation-log screenshots may be added when captured. Empty evidence folders are reserved for future captures. The starter capture only shows the instruction-memory interface. Practicals 01–05 have actual diagram and waveform evidence; all expected tables are theoretical. Practical 03's branch immediate is abbreviated in the captured waveform.

## Current next step

Open [06_Register_File_Read.tlv](RISC_V_Control_Logic/programs/06_Register_File_Read.tlv) in Makerchip, compile, simulate and compare the register read ports and source values with the [expected table](RISC_V_Control_Logic/screenshots/truth_table/06_Register_File_Read_Truth_Table.txt). Capture actual output before advancing.

[Return to Part 1](../README.md)
