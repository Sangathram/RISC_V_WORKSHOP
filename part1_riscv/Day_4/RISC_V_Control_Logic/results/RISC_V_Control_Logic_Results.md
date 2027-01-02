# Simulation results — RISC-V Control Logic

| Practical | Expected result | Observed result |
| --- | --- | --- |
| 06 | Two format-qualified read ports return seeded register contents xN=N; unused operands zero; no writes | Diagram shows both port controls and xreg[31:0]. The visible first read data row shows expected 0/A/D/E. Other read and source rows are below the captured viewport; complete port verification needs an additional waveform view. |
| 07 | ADD/ADDI produce arithmetic results using seeded registers; BLT signed comparison false for 13<12 | ALU operand traces and branch condition agree with expectations; result/result_valid rows are outside the captured viewport. |
| 08 | ADD/ADDI update nonzero destinations; BLT does not write; one sequential pass leaves x10=0, x12=10, x13=1, x14=0 | ALU operands and BLT condition reflect register updates (1 < A); write-port/result rows and final register contents are below the captured viewport. |
| 09 | Observe register-array entries and confirm x0 stays zero, x10=0, x12=A, x13=1, x14=0 after a sequential pass | Array hierarchy and alias connections appear in diagram; waveform aliases are outside the viewport. |
| 10 | Nine taken BLT branches and one not taken; final x10=x14=45, x12=x13=10; PC holds at 32 | Waveform shows nine taken branch pulses, target 0x10, final not-taken BLT, final fetch and read disable. Final register values are below viewport. |
| 11 | Actual final-state and execution-count self-check asserts pass only when result=45, 35 supported instructions, 10 BLTs, 9 taken branches, and expected register/PC values | The running sum x14 reaches 0x2D, x13 reaches A, branch count reaches A, taken count reaches 9. Terminal check_pass/check_sum values and final instruction count are not visible; log not supplied. |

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

## 09 — Evidence

- [Diagram](../screenshots/diagrams/09_Register_File_Array_Diagram.png)
- [Waveform](../screenshots/waveforms/09_Register_File_Array_Waveform.png)
- [Makerchip project](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-00qcML)
- [Expected table](../screenshots/truth_table/09_Register_File_Array_Truth_Table.txt)

The diagram shows /xreg[31:0] connected to the read-only aliases. The visible waveform repeats the arithmetic operands and single BLT condition from practical 08. The five alias value rows are below the captured viewport. The register values remain theoretical until directly observed.

## 10 — Expected reference outcome

An instruction-level reference model gives 35 executed instructions, 9 taken branches followed by one not taken, final x10=x14=45 (0x2D), x12=x13=10 (0xA), x0=0 and PC=32. This is not a TL-Verilog simulation result. Actual diagram and waveform are pending.

## 10 — Evidence

- [Diagram](../screenshots/diagrams/10_Branch_Control_CPU_Completion_Diagram.png)
- [Waveform](../screenshots/waveforms/10_Branch_Control_CPU_Completion_Waveform.png)
- [Makerchip project](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-0gYcm2)
- [Expected table](../screenshots/truth_table/10_Branch_Control_CPU_Completion_Truth_Table.txt)

The visible waveform shows the nine taken branches to 0x10, repeated memory word addresses 4–6, increasing counter operands and the final equal comparison A versus A. Fetch proceeds to word 7 and then disables. The last sum write result and final register aliases are outside the viewport. The final arithmetic value and exact instruction count are therefore to be confirmed by practical 11's actual self-check.

## 11 — Evidence

- [Diagram](../screenshots/diagrams/11_Final_CPU_Simulation_Verification_Diagram.png)
- [Waveform — self-check signals](../screenshots/waveforms/11_Final_CPU_Simulation_Verification_Waveform.png)
- [Waveform — register and write signals](../screenshots/waveforms/11_Final_CPU_Simulation_Verification_Waveform_Registers.png)
- [Makerchip project](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-0jQc3L)
- [Expected table](../screenshots/truth_table/11_Final_CPU_Simulation_Verification_Truth_Table.txt)

Observed x14 progresses through the expected triangular sums, ending in the visible interval at 0x2D (45). x12 and x13 reach 0xA, x0 stays zero in the register view, and the branch counters show 10 BLTs and 9 taken. The screenshot ends before the final copy to x10 and the terminal check transition. No separate log screenshot was provided. The observed arithmetic and branch counts agree with the expected algorithm; full final PASS remains independently unconfirmed. Participant confirmed Day 4 practical completion on 2 January 2027.
