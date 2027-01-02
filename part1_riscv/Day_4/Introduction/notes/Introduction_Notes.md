# Learning notes — Introduction

- PC holds the instruction byte address; successive standard 32-bit instructions are 4 bytes apart.
- Instruction memory returns an instruction word; the decoder identifies operation and register operands.
- Register file, ALU, data memory and write-back support execution.
- The supplied example assembly program uses x10 (final sum), x12 (loop limit 10), x13 (loop counter), and x14 (running sum).
- Expected complete CPU result: 45 (0x2D); this requires correct branch and register logic.
- The supplied starter diagram shows an eight-entry instruction memory in the CPU hierarchy.
