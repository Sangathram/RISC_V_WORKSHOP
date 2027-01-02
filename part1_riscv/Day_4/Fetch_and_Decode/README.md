# Fetch and Decode

## Practical roadmap

| Practical | Topic | Status |
| --- | --- | --- |
| 01 | Program counter and instruction fetch | Visually verified — [Code](programs/01_Instruction_Fetch.tlv) · [Table](screenshots/truth_table/01_Instruction_Fetch_Truth_Table.txt) · [Diagram](screenshots/diagrams/01_Instruction_Fetch_Diagram.png) · [Waveform](screenshots/waveforms/01_Instruction_Fetch_Waveform.png) · [Makerchip](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-024cRy) |
| 02 | RISC-V instruction types | Visually verified — [Code](programs/02_Instruction_Type_Decoding.tlv) · [Table](screenshots/truth_table/02_Instruction_Type_Decoding_Truth_Table.txt) · [Diagram](screenshots/diagrams/02_Instruction_Type_Decoding_Diagram.png) · [Waveform](screenshots/waveforms/02_Instruction_Type_Decoding_Waveform.png) · [Makerchip](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-03RcGz) |
| 03 | Immediate decoding | Captured — [Code](programs/03_Immediate_Decoding.tlv) · [Table](screenshots/truth_table/03_Immediate_Decoding_Truth_Table.txt) · [Diagram](screenshots/diagrams/03_Immediate_Decoding_Diagram.png) · [Waveform](screenshots/waveforms/03_Immediate_Decoding_Waveform.png) · [Makerchip](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-03RcGz) (branch label abbreviated) |
| 04 | Instruction field decoding | Visually verified — [Code](programs/04_Instruction_Field_Decoding.tlv) · [Table](screenshots/truth_table/04_Instruction_Field_Decoding_Truth_Table.txt) · [Diagram](screenshots/diagrams/04_Instruction_Field_Decoding_Diagram.png) · [Waveform](screenshots/waveforms/04_Instruction_Field_Decoding_Waveform.png) · [Makerchip](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-04mcm5) |
| 05 | Opcode and instruction decoding | Visually checked — [Code](programs/05_Individual_Instruction_Decoding.tlv) · [Table](screenshots/truth_table/05_Individual_Instruction_Decoding_Truth_Table.txt) · [Diagram](screenshots/diagrams/05_Individual_Instruction_Decoding_Diagram.png) · [Waveform](screenshots/waveforms/05_Individual_Instruction_Decoding_Waveform.png) · [Makerchip](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-05ncxK) |

The numbering groups the seven fetch/decode lecture topics into incremental implementation checkpoints. Each source file will build on the previous verified version. Exact lecture title endings are truncated in the supplied syllabus screenshot.

## Practical 01 — How to run

1. Load [01_Instruction_Fetch.tlv](programs/01_Instruction_Fetch.tlv) into Makerchip, keeping the supplied assembly program and memory macro.
2. Compile and inspect the diagram and waveform for reset, PC, instruction memory address, enable, read data and instruction word.
3. Compare the first eight instruction words with the [theoretical table (TXT)](screenshots/truth_table/01_Instruction_Fetch_Truth_Table.txt) or [PNG](screenshots/truth_table/01_Instruction_Fetch_Truth_Table.png).
4. Save the project URL, actual diagram and waveform. Do not treat the starter cycle-count PASS as proof that the CPU executes the program.

[Notes](notes/Fetch_and_Decode_Notes.md) · [Results](results/Fetch_and_Decode_Results.md) · [Makerchip links](makerchip_urls/README.md)

## Practical 02 — Next checkpoint

Load [02_Instruction_Type_Decoding.tlv](programs/02_Instruction_Type_Decoding.tlv) as the complete cumulative source. Compile in Makerchip and capture the diagram and the waveform showing opcode and all six type flags. Compare R/I/B flags against the expected table; S/U/J are not exercised by the starter program.

## Practical 03 — Next checkpoint

Use the complete cumulative [03_Immediate_Decoding.tlv](programs/03_Immediate_Decoding.tlv). Inspect `$imm_valid` and `$imm` in Makerchip: ADDI yields 0xA and 0x1; BLT yields 0xFFFFFFF8. R-type instructions have no immediate. Capture actual diagram and waveform before advancing.

## Practical 04 — Next checkpoint

Use the complete cumulative [04_Instruction_Field_Decoding.tlv](programs/04_Instruction_Field_Decoding.tlv). Inspect rs1, rs2, rd, funct3, funct7 and valid flags. Makerchip displays register numbers in hexadecimal (A=10, C=12, D=13, E=14). Compare the waveform to the theoretical table. When possible, clone a Makerchip project for each checkpoint to retain unique live URLs.

## Practical 05 — Next checkpoint

Use [05_Individual_Instruction_Decoding.tlv](programs/05_Individual_Instruction_Decoding.tlv) as the complete cumulative source. Inspect is_add, is_addi, is_blt and supported_instr. Capture actual diagram and waveform. This is a three-instruction subset required by the starter sum program.

## Section checkpoint

All five fetch/decode practicals now have source, theoretical tables and actual diagrams/waveforms. The full BLT immediate label was abbreviated in the supplied practical 03/04 waveforms, and the supported_instr waveform row was outside the practical 05 capture. Continue with [RISC-V Control Logic](../RISC_V_Control_Logic/README.md).
