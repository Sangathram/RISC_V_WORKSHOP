# Learning notes — RISC-V Control Logic

## Practical 06 — Register file read

- The 32-register file exposes two read ports and one write port.
- The workshop macro initializes register xN to N, and rejects writes to x0.
- rs1 and rs2 select source registers, with read-enable controlled by the supported instruction and corresponding field-valid signal.
- ADD and BLT read two registers; ADDI reads only rs1 and uses an immediate in the next arithmetic lab.
- The read ports use the previous transaction's register state when read and write are at the same stage. Write controls are tied to zero for this isolated read checkpoint.
- The sample waveform should show the seeded register contents, not a final computed sum.

### Practical 06 observation

The diagram shows both read ports and a bank of 32 registers. The first read data port displays seeded values 0, A, D and E; remaining read-port waveforms are below the visible screenshot. Register writes are still disabled.

## Practical 07 — ALU operations

ADD uses rs1+rs2, and ADDI uses rs1+imm. The selected second operand feeds the common 32-bit adder. result_valid is asserted only for ADD and ADDI; BLT has no destination result. A signed BLT comparison uses the operand sign bits to handle opposite signs and unsigned ordering for equal signs. With seeded register values, 13<12 is false, and branch redirection remains disabled. No writes are enabled for this checkpoint.

### Practical 07 observation

The captured input operands match the expected initialized register and immediate values, including A, D, E and C in hexadecimal. The branch_less comparison briefly asserts even for a non-branch instruction, but branch_cond stays low because BLT itself compares 13 with 12. The result/result_valid rows are below the visible waveform.

## Practical 08 — Register file write-back

- Arithmetic ADD and ADDI write a valid result to rd only when not in reset and rd is nonzero.
- BLT does not write the register file, and x0 remains zero.
- As instructions update the register state, later instructions use updated values rather than the original seeded values.
- One sequential pass is expected to produce x10=0, x12=10, x13=1 and x14=0. The BLT condition should become high (1 < 10), but branch redirection has not been implemented. The final sum of 45 is not expected at this checkpoint.

### Practical 08 observation

The branch comparator now sees 1 and A (hexadecimal), and branch_cond asserts. This is consistent with updated register contents; the earlier read-only test compared 13 and 12. The captured waveform does not include the write-port or result rows. PC redirection is still disabled.

## Practical 09 — Register file array

- /xreg[31:0] is an indexed TL-Verilog hierarchy containing 32 entries, each with a 32-bit value and write select.
- The existing macro uses the write index to select an entry; read ports select the addressed entry's previous state.
- The read-only aliases expose five selected entries in the CPU waveform without modifying the register file.
- In this workshop macro, reset seeds xN=N; architectural x0 stays zero. After the sequential pass, expected x10=0, x12=A, x13=1, x14=0 (hexadecimal).
- The final sum 45 requires the branch feedback implemented in a later practical.

### Practical 09 observation

The register hierarchy and five aliases are visible in the diagram. The alias signals are below the waveform viewport, so their exact values are not yet confirmed.

## Practical 10 — Branch control and CPU completion

- The CPU PC is moved from @0 to @1, the same stage as fetch, decode and execute. The next clock uses the previous transaction's PC and branch outcome; this preserves sequential instruction execution when a branch is taken.
- For BLT, branch_target = pc + imm. At PC 24 the signed byte displacement -8 selects PC 16.
- The startup code initializes the sum and counter; the loop adds 0 through 9 (equivalent to summing 1 through 9), then exits when the counter reaches 10.
- Nine branches should be taken and the tenth should fall through. After writing the sum to x10 the PC holds at 32 and fetch is disabled.
- Expected final x10=x14=45 (0x2D), x12=x13=10 (0xA), x0=0. The 35-instruction reference model confirms the expected algorithm, not the compiled RTL implementation.

### Practical 10 observation

The waveform shows nine branch_cond pulses with repeated target 0x10; the final BLT tests A against A and falls through. Instruction memory reads later disable. This supports successful branch control; the final sum register rows are below the captured window.

## Practical 11 — Final CPU simulation and verification

- Counters record the number of valid supported instructions, BLT instructions and taken branches since reset.
- The final state is evaluated after PC reaches 0x20 and the last write has completed.
- The sum, five register values and the three counters are compared with expected values. Success is conditional on all checks; an incorrect terminal state or a timeout triggers failure instead.
- The self-check proves only this sample program on the implemented three-instruction subset. Actual waveform and simulation log are required to claim it passed.

### Practical 11 observation

The register waveform directly shows x14's cumulative sum reaching 0x2D (45). The counter x13 reaches 0xA and the check counters show 10 BLTs and 9 taken branches. The captures end just before the final x10 copy and check_pass transition; the final self-check transition and terminal log were not supplied. The participant confirmed completion of Day 4. All eleven planned practicals now have diagram/waveform evidence, with the stated verification limitation.
