# Learning notes — Fetch and Decode

## Practical 01

- PC is 32-bit and byte-addressed; normal sequential advance is +4.
- The delayed reset initializes the PC to zero.
- Instruction memory contains eight 32-bit words; word index is PC[4:2] and read enable is restricted to the program address range.
- The fetched instruction is read at @1. Later decoding and branch control will use the instruction fields.
- Expected table is computed from the official starter assembly, not captured from a simulator.
