# Fetch and Decode

## Practical roadmap

| Practical | Topic | Status |
| --- | --- | --- |
| 01 | Program counter and instruction fetch | [Code](programs/01_Instruction_Fetch.tlv) and [expected table](screenshots/truth_table/01_Instruction_Fetch_Truth_Table.txt) prepared; simulation pending |
| 02 | RISC-V instruction types | Pending |
| 03 | Immediate decoding | Pending |
| 04 | Instruction field decoding | Pending |
| 05 | Opcode and instruction decoding | Pending |

The numbering groups the seven fetch/decode lecture topics into incremental implementation checkpoints. Each source file will build on the previous verified version. Exact lecture title endings are truncated in the supplied syllabus screenshot.

## Practical 01 — How to run

1. Load [01_Instruction_Fetch.tlv](programs/01_Instruction_Fetch.tlv) into Makerchip, keeping the supplied assembly program and memory macro.
2. Compile and inspect the diagram and waveform for reset, PC, instruction memory address, enable, read data and instruction word.
3. Compare the first eight instruction words with the [theoretical table (TXT)](screenshots/truth_table/01_Instruction_Fetch_Truth_Table.txt) or [PNG](screenshots/truth_table/01_Instruction_Fetch_Truth_Table.png).
4. Save the project URL, actual diagram and waveform. Do not treat the starter cycle-count PASS as proof that the CPU executes the program.

[Notes](notes/Fetch_and_Decode_Notes.md) · [Results](results/Fetch_and_Decode_Results.md) · [Makerchip links](makerchip_urls/README.md)
