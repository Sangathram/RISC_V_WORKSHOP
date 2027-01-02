# Day 1 - Introduction to RISC-V ISA

## Objectives
- Understand RISC-V architecture.
- Compile C programs using native GCC.
- Explore RISC-V cross-compilation.
- Perform Spike simulation.
- Understand integer number representation.

## 1. Native GCC Compilation

The C program calculates the sum of numbers from 1 to 9.

![Native GCC](screenshots/01_Native_GCC.png)

## 2. RISC-V Spike Simulation

The program is compiled for RISC-V and executed using Spike.

![Spike Simulation](screenshots/02_Spike_Simulation.png)

## 3. Assembly Instructions

RISC-V machine instructions are examined using objdump.

![Assembly](screenshots/03_Assembly_Instructions.png)

## 4. Integer Number Representation

Signed and unsigned 64-bit integer ranges are explored.

![Integer Representation](screenshots/04_Integer_Representation.png)

## Conclusion

Day 1 covers native compilation, RISC-V cross-compilation,
instruction analysis and ISA simulation.

## RISC-V Instruction Set Architecture

RISC-V is an open-standard instruction set architecture based on RISC principles.

### Instruction Formats

- R-type: Register operations
- I-type: Immediate and load operations
- S-type: Store operations
- B-type: Conditional branches
- U-type: Upper immediate operations
- J-type: Jump operations

## GNU Compiler Toolchain

C Source -> Preprocessing -> Compilation -> Assembly -> Linking -> Executable

## Spike Debugging

Spike supports instruction execution, register inspection and memory inspection.

![Spike Debugging](screenshots/05_Spike_Debugging.png)

## Signed and Unsigned Integers

| Type | Minimum | Maximum |
|---|---|---|
| Signed 32-bit | -2147483648 | 2147483647 |
| Unsigned 32-bit | 0 | 4294967295 |
| Signed 64-bit | -9223372036854775808 | 9223372036854775807 |
| Unsigned 64-bit | 0 | 18446744073709551615 |

Signed integers use two's complement representation.
