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
