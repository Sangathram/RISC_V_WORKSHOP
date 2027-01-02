# Day 4 — Basic RISC-V CPU Microarchitecture

**Status:** In progress. The introductory material and starter instruction-memory evidence are saved. The first fetch lab is prepared but not yet verified in Makerchip.

## Course structure

| Section | Lessons | Status |
| --- | ---: | --- |
| [Introduction](Introduction/README.md) | 3 | Concept and starter evidence saved |
| [Fetch and Decode](Fetch_and_Decode/README.md) | 7 | First practical prepared; verification pending |
| [RISC-V Control Logic](RISC_V_Control_Logic/README.md) | 8 | Pending |

[Course syllabus, part 1](screenshots/syllabus/Day_4_Syllabus_Part_1.png) · [Course syllabus, part 2](screenshots/syllabus/Day_4_Syllabus_Part_2.png)

The workshop develops a single CPU incrementally. The initial supplied assembly program computes the sum from 1 to 9 (45) once the complete design is correctly implemented. The practical roadmap groups related lecture activities; it is not a claim of completion of 18 lab exercises.

## Evidence policy

For each completed practical, save source, actual Makerchip URL, expected result tables (TXT and PNG), actual diagram and waveform, notes and results. Source-editor and simulation-log screenshots may be added when captured. Empty evidence folders are reserved for future captures. The starter capture only shows the instruction-memory interface; the first fetch program and its tables are prepared theoretical materials, not simulation evidence.

## Current next step

Open [01_Instruction_Fetch.tlv](Fetch_and_Decode/programs/01_Instruction_Fetch.tlv) in Makerchip, compile, simulate and compare the eight instruction words and PC sequence with the [expected table](Fetch_and_Decode/screenshots/truth_table/01_Instruction_Fetch_Truth_Table.txt). Capture actual output before advancing.

[Return to Part 1](../README.md)
