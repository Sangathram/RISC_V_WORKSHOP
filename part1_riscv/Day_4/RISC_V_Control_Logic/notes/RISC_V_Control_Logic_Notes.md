# Learning notes — RISC-V Control Logic

## Practical 06 — Register file read

- The 32-register file exposes two read ports and one write port.
- The workshop macro initializes register xN to N, and rejects writes to x0.
- rs1 and rs2 select source registers, with read-enable controlled by the supported instruction and corresponding field-valid signal.
- ADD and BLT read two registers; ADDI reads only rs1 and uses an immediate in the next arithmetic lab.
- The read ports use the previous transaction's register state when read and write are at the same stage. Write controls are tied to zero for this isolated read checkpoint.
- The sample waveform should show the seeded register contents, not a final computed sum.
