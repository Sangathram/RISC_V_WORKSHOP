# Day 4 — Basic RISC-V CPU Microarchitecture

**Status:** In progress. The introductory material, starter instruction-memory evidence, all five fetch/decode practicals and register-file read and ALU captures are documented. Register-file write-back is prepared and awaiting simulation.

## Course structure

| Section | Lessons | Status |
| --- | ---: | --- |
| [Introduction](Introduction/README.md) | 3 | Concept and starter evidence saved |
| [Fetch and Decode](Fetch_and_Decode/README.md) | 7 | All 5 practical checkpoints documented |
| [RISC-V Control Logic](RISC_V_Control_Logic/README.md) | 8 | Practicals 06–07 captured; practical 08 prepared |

[Course syllabus, part 1](screenshots/syllabus/Day_4_Syllabus_Part_1.png) · [Course syllabus, part 2](screenshots/syllabus/Day_4_Syllabus_Part_2.png)

The workshop develops a single CPU incrementally. The initial supplied assembly program computes the sum from 1 to 9 (45) once the complete design is correctly implemented. The practical roadmap groups related lecture activities; it is not a claim of completion of 18 lab exercises.

## Evidence policy

For each completed practical, save source, actual Makerchip URL, expected result tables (TXT and PNG), actual diagram and waveform, notes and results. Source-editor and simulation-log screenshots may be added when captured. Empty evidence folders are reserved for future captures. The starter capture only shows the instruction-memory interface. Practicals 01–07 have actual diagram and waveform evidence; all expected tables are theoretical. Practical 06's lower read ports and practical 07's result/result_valid rows are outside their screenshots. Practical 03's branch immediate is abbreviated in the captured waveform.

## Current next step

Open [08_Register_File_Write_Back.tlv](RISC_V_Control_Logic/programs/08_Register_File_Write_Back.tlv) in Makerchip, compile and simulate. Compare the register write-enable, destination and data against the [expected table](RISC_V_Control_Logic/screenshots/truth_table/08_Register_File_Write_Back_Truth_Table.txt). Capture the result, write port and branch condition rows.

[Return to Part 1](../README.md)
