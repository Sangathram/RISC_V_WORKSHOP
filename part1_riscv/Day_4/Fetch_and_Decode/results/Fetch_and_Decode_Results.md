# Simulation results — Fetch and Decode

| Practical | Expected result | Observed result |
| --- | --- | --- |
| 01 Instruction Fetch | PC 0, 4, 8, …, 28; word indexes 0–7; eight supplied instruction words | Visual check matches: PC increments by 4 and the @1 read address visits 0–7 with read enable asserted. The expanded instruction-memory entries show all eight expected words. Read enable deasserts after the valid range. |
| 02 Instruction Type Decoding | Seven-bit opcode; one matching R, I, B flag for each word of the starter program | Visual check matches: in the valid read window, the R-R-I-R-R-I-B-R sequence appears, with S/U/J low. Flags clear after the valid window. |
| 03 Immediate Decoding | I-type immediates 10 and 1; B-type offset -8 (0xFFFFFFF8) | Visual check shows 0xA and 0x1, plus an immediate-valid pulse at BLT. The branch value is abbreviated by waveform zoom; full hexadecimal value is not visible. |
| 04 Instruction Field Decoding | Correct source and destination register fields, funct3 and funct7, and field validity | Visually matches the expected register indices, funct3=4 for BLT, funct7=0 for ADD and appropriate format-valid flags. |
| 05 Individual Instruction Decoding | ADD/ADDI/BLT flags assert for their matching opcodes and function fields | The supplied waveform shows ADD, ADDI and BLT flags matching the valid R/I/B sequence; the diagram shows their OR as supported_instr. |

## 01 — Evidence

- [Diagram](../screenshots/diagrams/01_Instruction_Fetch_Diagram.png)
- [Waveform](../screenshots/waveforms/01_Instruction_Fetch_Waveform.png)
- [Makerchip project](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-024cRy)
- [Expected table](../screenshots/truth_table/01_Instruction_Fetch_Truth_Table.txt)

The waveform has stage-aligned PC (@0) and fetch (@1) signals. At the reset transition, the traces are displaced by a cycle; compare a transaction's own stages. Instruction bus labels are abbreviated in the overview, but the expanded /imem entries show the full encoded words. The checks are visual; no exhaustive assertion or complete CPU execution is claimed. A source-editor export or separate simulation log was not supplied.

## 02 — Evidence

- [Diagram](../screenshots/diagrams/02_Instruction_Type_Decoding_Diagram.png)
- [Waveform](../screenshots/waveforms/02_Instruction_Type_Decoding_Waveform.png)
- [Makerchip project](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-03RcGz)
- [Expected table](../screenshots/truth_table/02_Instruction_Type_Decoding_Truth_Table.txt)

The @1 opcode and six type flags are driven by the fetched instruction and valid read enable. After reset, the waveform shows R high for ADD, I high for ADDI and B high for BLT. S/U/J stay low because they do not occur in the supplied eight-word program; this does not verify their decoding under an actual corresponding instruction. The opcode bus values are partly compressed at this zoom. No separate source-editor capture or simulation log was supplied.

## 03 — Evidence

- [Diagram](../screenshots/diagrams/03_Immediate_Decoding_Diagram.png)
- [Waveform](../screenshots/waveforms/03_Immediate_Decoding_Waveform.png)
- [Makerchip project](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-03RcGz) — same mutable URL as practical 02, so the live project may show the latest code.
- [Expected table](../screenshots/truth_table/03_Immediate_Decoding_Truth_Table.txt)

The diagram shows immediate extraction fed by the instruction and type flags. During the valid fetch window, the I-format values 0xA and 0x1 are visible. The B-format instruction has an immediate-valid pulse and the expected branch offset from the encoded word is -8 (0xFFFFFFF8). The waveform displays an abbreviated value for that transaction rather than all eight hex digits, so the exact displayed branch value needs a zoomed capture. S/U/J extraction is not exercised by this program. No separate source-editor capture or log was supplied.

## 04 — Evidence

- [Diagram](../screenshots/diagrams/04_Instruction_Field_Decoding_Diagram.png)
- [Waveform](../screenshots/waveforms/04_Instruction_Field_Decoding_Waveform.png)
- [Makerchip project](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-04mcm5)
- [Expected table](../screenshots/truth_table/04_Instruction_Field_Decoding_Truth_Table.txt)

The diagram connects the fetched instruction and instruction-type flags to register and function fields and their validity flags. The waveform displays rd A/E/C/D/E/D/0/A, rs1 0/A/A/A/D/D/D/E, and rs2 0/0/0/0/E/0/C/0 with the correct format-valid gates. It shows funct3=4 for BLT and zero for ADD/ADDI, and funct7=0 for R-type ADD. The earlier abbreviated branch immediate remains a limitation of the displayed zoom. This visual check does not verify all RV32I encodings; no separate editor capture or log was supplied.

## 05 — Evidence

- [Diagram](../screenshots/diagrams/05_Individual_Instruction_Decoding_Diagram.png)
- [Waveform](../screenshots/waveforms/05_Individual_Instruction_Decoding_Waveform.png)
- [Makerchip project](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-05ncxK)
- [Expected table](../screenshots/truth_table/05_Individual_Instruction_Decoding_Truth_Table.txt)

The actual waveform shows ADD/ADD/ADDI/ADD/ADD/ADDI/BLT/ADD over the valid read window. The three individual flags correspond to the R/I/B format flags; all clear afterward. The supported_instr node appears in the diagram; its waveform row is not visible in the supplied screenshot. The user ran the direct code shared in chat, functionally equivalent to the repository version (comments/formatting differ); exact editor bytes were not supplied. The three-instruction subset is sufficient for the starter program but not a complete RV32I decoder.
