# RISC-V Control Logic

**Status:** In progress; register-file read and ALU captures are saved, and register-file write-back is prepared.

| Practical | Topic | Status |
| --- | --- | --- |
| 06 | Register file read | Captured — [Code](programs/06_Register_File_Read.tlv) · [Table](screenshots/truth_table/06_Register_File_Read_Truth_Table.txt) · [Diagram](screenshots/diagrams/06_Register_File_Read_Diagram.png) · [Waveform](screenshots/waveforms/06_Register_File_Read_Waveform.png) · [Makerchip](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-06oc1g) (second port below viewport) |
| 07 | ALU operations | [Code](programs/07_ALU_Operations.tlv) · [Expected table TXT](screenshots/truth_table/07_ALU_Operations_Truth_Table.txt) · [PNG](screenshots/truth_table/07_ALU_Operations_Truth_Table.png) · [Diagram](screenshots/diagrams/07_ALU_Operations_Diagram.png) · [Waveform](screenshots/waveforms/07_ALU_Operations_Waveform.png) · [Makerchip](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-078cQK) — operands and branch captured; result rows below viewport |
| 08 | Register file write-back | [Code](programs/08_Register_File_Write_Back.tlv) · [Expected table TXT](screenshots/truth_table/08_Register_File_Write_Back_Truth_Table.txt) · [PNG](screenshots/truth_table/08_Register_File_Write_Back_Truth_Table.png); simulation pending |
| 09 | Array / register file concepts | Pending |
| 10 | Branch control and CPU completion | Pending |
| 11 | Complete CPU simulation | Pending |

The eight lessons in the course include theory and implementation activities; the practical numbering is a working grouping based on the syllabus. Final verification will check the actual sum 45 (0x2D), not just elapsed simulation cycles.

[Notes](notes/RISC_V_Control_Logic_Notes.md) · [Results](results/RISC_V_Control_Logic_Results.md) · [Makerchip links](makerchip_urls/README.md)

## Practical 06 — Register file read

The `m4+rf(@1,@1)` macro implements a 32-entry register file with two read ports and one write port. The workshop macro initializes register xN to its register index N during reset (x0 = 0). In this lab writes are disabled. Verify the decoded read addresses, read-enables and source values; the outputs show initial register contents rather than the executed program. Load the full incremental [06 source](programs/06_Register_File_Read.tlv) and capture the actual diagram, waveform and saved project URL.

## Practical 07 — ALU operations

Load the cumulative [07_ALU_Operations.tlv](programs/07_ALU_Operations.tlv). Inspect alu_op1, alu_op2, result, result_valid and branch_cond. The register-file write port is disabled: this checkpoint tests only computation using initialized register contents. BLT produces a comparison, not a destination value or PC redirect. Scroll the waveform to show the lower operand and result rows.

### Practical 07 observation

The ALU input traces show expected seeded-register and immediate values. The BLT condition remains low. The result and result_valid rows are outside the captured viewport, so their exact simulation values cannot be confirmed from this evidence.

## Practical 08 — Register file write-back

Load [08_Register_File_Write_Back.tlv](programs/08_Register_File_Write_Back.tlv). Enable the write port only for a valid arithmetic result with a valid nonzero destination, while not in reset. BLT does not write a result. The PC still runs sequentially; neither loop execution nor the final sum is expected yet. Inspect rf_wr_en, rf_wr_index, rf_wr_data, result, result_valid and branch_cond. The [expected result table](screenshots/truth_table/08_Register_File_Write_Back_Truth_Table.txt) describes the single sequential program pass.
