# RISC-V Control Logic

**Status:** Complete (participant confirmed); register-file read, ALU, write-back, register-file array and branch control captures are saved; final self-check has been run, with accumulated sum 45 visible; terminal PASS/log not supplied.

| Practical | Topic | Status |
| --- | --- | --- |
| 06 | Register file read | Captured — [Code](programs/06_Register_File_Read.tlv) · [Table](screenshots/truth_table/06_Register_File_Read_Truth_Table.txt) · [Diagram](screenshots/diagrams/06_Register_File_Read_Diagram.png) · [Waveform](screenshots/waveforms/06_Register_File_Read_Waveform.png) · [Makerchip](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-06oc1g) (second port below viewport) |
| 07 | ALU operations | [Code](programs/07_ALU_Operations.tlv) · [Expected table TXT](screenshots/truth_table/07_ALU_Operations_Truth_Table.txt) · [PNG](screenshots/truth_table/07_ALU_Operations_Truth_Table.png) · [Diagram](screenshots/diagrams/07_ALU_Operations_Diagram.png) · [Waveform](screenshots/waveforms/07_ALU_Operations_Waveform.png) · [Makerchip](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-078cQK) — operands and branch captured; result rows below viewport |
| 08 | Register file write-back | [Code](programs/08_Register_File_Write_Back.tlv) · [Expected table TXT](screenshots/truth_table/08_Register_File_Write_Back_Truth_Table.txt) · [PNG](screenshots/truth_table/08_Register_File_Write_Back_Truth_Table.png) · [Diagram](screenshots/diagrams/08_Register_File_Write_Back_Diagram.png) · [Waveform](screenshots/waveforms/08_Register_File_Write_Back_Waveform.png) · [Makerchip](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-088czG) — updated operands and taken BLT visible; write-port rows below viewport |
| 09 | Array / register file concepts | [Code](programs/09_Register_File_Array.tlv) · [Expected table TXT](screenshots/truth_table/09_Register_File_Array_Truth_Table.txt) · [PNG](screenshots/truth_table/09_Register_File_Array_Truth_Table.png) · [Diagram](screenshots/diagrams/09_Register_File_Array_Diagram.png) · [Waveform](screenshots/waveforms/09_Register_File_Array_Waveform.png) · [Makerchip](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-00qcML) — array and aliases in diagram; alias rows below viewport |
| 10 | Branch control and CPU completion | [Code](programs/10_Branch_Control_CPU_Completion.tlv) · [Expected table TXT](screenshots/truth_table/10_Branch_Control_CPU_Completion_Truth_Table.txt) · [PNG](screenshots/truth_table/10_Branch_Control_CPU_Completion_Truth_Table.png) · [Diagram](screenshots/diagrams/10_Branch_Control_CPU_Completion_Diagram.png) · [Waveform](screenshots/waveforms/10_Branch_Control_CPU_Completion_Waveform.png) · [Makerchip](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-0gYcm2) — loop execution visible; final register rows below viewport |
| 11 | Complete CPU simulation | [Code](programs/11_Final_CPU_Simulation_Verification.tlv) · [Expected table TXT](screenshots/truth_table/11_Final_CPU_Simulation_Verification_Truth_Table.txt) · [PNG](screenshots/truth_table/11_Final_CPU_Simulation_Verification_Truth_Table.png) · [Diagram](screenshots/diagrams/11_Final_CPU_Simulation_Verification_Diagram.png) · [Waveform (checks)](screenshots/waveforms/11_Final_CPU_Simulation_Verification_Waveform.png) · [Waveform (registers)](screenshots/waveforms/11_Final_CPU_Simulation_Verification_Waveform_Registers.png) · [Makerchip](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-0jQc3L) — accumulated sum 45 visible; terminal PASS/log not supplied |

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

### Practical 08 observation

The ALU operands now show the updated register values rather than the reset-seeded values. BLT compares 1 with hexadecimal A and branch_cond asserts; the PC still increments sequentially. The result and write-port rows are below the captured viewport. Full register-state verification is deferred to the next checkpoint.

## Practical 09 — Register file array

The existing register-file macro uses /xreg[31:0] to instantiate 32 registers. Each entry contains a 32-bit value and write-select signal. Load [09_Register_File_Array.tlv](programs/09_Register_File_Array.tlv), which adds read-only aliases for five selected register values without changing the datapath. Expand the /xreg array in the waveform, or inspect reg_x0, reg_x10, reg_x12, reg_x13 and reg_x14. Compare with the [expected register-state table](screenshots/truth_table/09_Register_File_Array_Truth_Table.txt). Branch redirection remains disabled.

### Practical 09 observation

The generated diagram includes the register-array hierarchy and five alias connections. The upper waveform remains consistent with the earlier write-back checkpoint. The register alias rows are below the captured viewport, so their values are not independently confirmed by that screenshot.

## Practical 10 — Branch control and CPU completion

Load [10_Branch_Control_CPU_Completion.tlv](programs/10_Branch_Control_CPU_Completion.tlv). The PC is evaluated in @1 alongside the execute stage; the next cycle uses the previous cycle's branch condition and target. This avoids executing the fall-through instruction on a taken branch without requiring an additional flush mechanism. The branch target adds the signed immediate to the byte PC. A taken BLT from 0x18 redirects to 0x10, and execution stops fetching at 0x20. The expected final x10 and x14 are 45 (0x2D); this remains a three-instruction subset, not full RV32I. The existing elapsed-cycle simulation flag does not verify the result; the next practical will add a self-check.

### Practical 10 observation

The waveform shows nine branch_cond pulses, repeated instruction memory indices 4, 5, 6, and branch_target=0x10 on loop branches. The last BLT has equal operands A and A, does not redirect, and execution fetches instruction 7 before disabling instruction reads. This confirms the loop-control pattern. The final x10/x14 rows are not visible, so the numeric sum still requires the final self-check.

## Practical 11 — Final CPU simulation and verification

Load [11_Final_CPU_Simulation_Verification.tlv](programs/11_Final_CPU_Simulation_Verification.tlv). A simulation-only self-check replaces the elapsed-cycle success flag. It counts valid supported instructions, BLT instructions and taken branches; checks the final register state and program termination; asserts passed only if all expected values match; and asserts failed on incorrect final state or timeout. Inspect check_sum=0x2D, check_instructions=0x23, check_branches=0xA, check_taken=9, check_done=1, check_pass=1 and check_fail=0. These are expected terminal values; the visible waveform confirms the accumulated sum and branch counts, but not the terminal PASS. This is a verification of the supplied ADD/ADDI/BLT program, not full ISA or formal verification.

### Practical 11 observation

The two waveform views show the counter and running sum across the loop. x14 advances through 0, 1, 3, 6, A, F, 15, 1C, 24 and 2D in hexadecimal. x13 reaches A, the taken-branch count reaches 9, and the branch count reaches A. The final copy into x10 and completion checks lie beyond the right edge of both waveform captures; check_pass is still low within the visible interval, which is expected before program completion. The participant confirmed Day 4 completion; the terminal waveform and simulation log were not supplied. The accumulated sum is confirmed; terminal self-check PASS is not independently confirmed.
