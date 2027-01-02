# Simulation results — RISC-V Control Logic

| Practical | Expected result | Observed result |
| --- | --- | --- |
| 06 | Two format-qualified read ports return seeded register contents xN=N; unused operands zero; no writes | Diagram shows both port controls and xreg[31:0]. The visible first read data row shows expected 0/A/D/E. Other read and source rows are below the captured viewport; complete port verification needs an additional waveform view. |
| 07 | ADD/ADDI produce arithmetic results using seeded registers; BLT signed comparison false for 13<12 | ALU operand traces and branch condition agree with expectations; result/result_valid rows are outside the captured viewport. |
| 08 | ADD/ADDI update nonzero destinations; BLT does not write; one sequential pass leaves x10=0, x12=10, x13=1, x14=0 | ALU operands and BLT condition reflect register updates (1 < A); write-port/result rows and final register contents are below the captured viewport. |
| 09 | Observe register-array entries and confirm x0 stays zero, x10=0, x12=A, x13=1, x14=0 after a sequential pass | Pending actual Makerchip simulation |

The referenced MYTH workshop register-file macro resets each register to its index and prevents writes to x0. Expected results are theoretical; no execution of the complete CPU is claimed.

## 06 — Evidence

- [Diagram](../screenshots/diagrams/06_Register_File_Read_Diagram.png)
- [Waveform](../screenshots/waveforms/06_Register_File_Read_Waveform.png)
- [Makerchip project](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-06oc1g)
- [Expected table](../screenshots/truth_table/06_Register_File_Read_Truth_Table.txt)

The screenshot includes /xreg[31:0], the two read datapaths, write controls, and source operands. The visible rf_rd_data1 values are consistent with the macro resetting xN to N. The second read data and source value rows are below the capture, so their exact observed values are not independently confirmed. The direct chat code is equivalent to the repository's reference source; no actual source editor or separate log capture was provided.

## 07 — Evidence

- [Diagram](../screenshots/diagrams/07_ALU_Operations_Diagram.png)
- [Waveform](../screenshots/waveforms/07_ALU_Operations_Waveform.png)
- [Makerchip project](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-078cQK)
- [Expected table](../screenshots/truth_table/07_ALU_Operations_Truth_Table.txt)

The ALU first operand shows 0/A/D/E; the second operand shows 0/A/E/1/C, consistent with the selected register or immediate. The comparison signal briefly becomes high on a non-branch instruction; branch_cond stays low. The arithmetic result rows are not visible, so this is partial numerical verification, not a confirmed result test or final CPU execution.

## 08 — Evidence

- [Diagram](../screenshots/diagrams/08_Register_File_Write_Back_Diagram.png)
- [Waveform](../screenshots/waveforms/08_Register_File_Write_Back_Waveform.png)
- [Makerchip project](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-088czG)
- [Expected table](../screenshots/truth_table/08_Register_File_Write_Back_Truth_Table.txt)

The participant's new screenshots show a generated diagram and waveform after the earlier TL-Verilog parsing error. At BLT the operand values are 1 and A in hexadecimal and branch_cond is high. This is consistent with arithmetic write-back. The PC still advances without redirecting. The write-port signals and arithmetic result rows are not visible; the exact write trace and final array state are not independently verified from this capture.
