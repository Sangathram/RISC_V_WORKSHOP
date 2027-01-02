# Simulation results — Fetch and Decode

| Practical | Expected result | Observed result |
| --- | --- | --- |
| 01 Instruction Fetch | PC 0, 4, 8, …, 28; word indexes 0–7; eight supplied instruction words | Visual check matches: PC increments by 4 and the @1 read address visits 0–7 with read enable asserted. The expanded instruction-memory entries show all eight expected words. Read enable deasserts after the valid range. |
| 02 Instruction Type Decoding | Seven-bit opcode; one matching R, I, B flag for each word of the starter program | Pending actual Makerchip simulation |

## 01 — Evidence

- [Diagram](../screenshots/diagrams/01_Instruction_Fetch_Diagram.png)
- [Waveform](../screenshots/waveforms/01_Instruction_Fetch_Waveform.png)
- [Makerchip project](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-024cRy)
- [Expected table](../screenshots/truth_table/01_Instruction_Fetch_Truth_Table.txt)

The waveform has stage-aligned PC (@0) and fetch (@1) signals. At the reset transition, the traces are displaced by a cycle; compare a transaction's own stages. Instruction bus labels are abbreviated in the overview, but the expanded /imem entries show the full encoded words. The checks are visual; no exhaustive assertion or complete CPU execution is claimed. A source-editor export or separate simulation log was not supplied.
