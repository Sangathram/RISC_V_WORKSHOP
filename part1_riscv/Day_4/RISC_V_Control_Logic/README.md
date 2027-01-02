# RISC-V Control Logic

**Status:** In progress; all five fetch/decode checkpoints are documented, and the register file read lab is prepared.

| Practical | Topic | Status |
| --- | --- | --- |
| 06 | Register file read | [Code](programs/06_Register_File_Read.tlv) · [Expected table TXT](screenshots/truth_table/06_Register_File_Read_Truth_Table.txt) · [PNG](screenshots/truth_table/06_Register_File_Read_Truth_Table.png); simulation pending |
| 07 | ALU operations | Pending |
| 08 | Register file write-back | Pending |
| 09 | Array / register file concepts | Pending |
| 10 | Branch control and CPU completion | Pending |
| 11 | Complete CPU simulation | Pending |

The eight lessons in the course include theory and implementation activities; the practical numbering is a working grouping based on the syllabus. Final verification will check the actual sum 45 (0x2D), not just elapsed simulation cycles.

[Notes](notes/RISC_V_Control_Logic_Notes.md) · [Results](results/RISC_V_Control_Logic_Results.md) · [Makerchip links](makerchip_urls/README.md)

## Practical 06 — Register file read

The `m4+rf(@1,@1)` macro implements a 32-entry register file with two read ports and one write port. The workshop macro initializes register xN to its register index N during reset (x0 = 0). In this lab writes are disabled. Verify the decoded read addresses, read-enables and source values; the outputs show initial register contents rather than the executed program. Load the full incremental [06 source](programs/06_Register_File_Read.tlv) and capture the actual diagram, waveform and saved project URL.
