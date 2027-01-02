# Day 2 - ABI and Basic RTL Verification

## Objectives
- Understand Application Binary Interface.
- Integrate C and assembly programs.
- Understand RISC-V register usage.
- Explore RTL simulation using Icarus Verilog.

## 1. ABI Simulation

A C program calls an assembly function to calculate a sum.

![ABI Simulation](screenshots/01_ABI_Simulation.png)

## 2. Sum from 1 to 9

The assembly function is used to calculate the sum.

![ABI Sum](screenshots/02_ABI_Sum_1_to_9.png)

## 3. Assembly Instruction Analysis

Function arguments and return values are examined.

![ABI Assembly](screenshots/03_ABI_Assembly.png)

## 4. Icarus Verilog

Icarus Verilog 11.0 is used for RTL simulation.

![Icarus Verilog](screenshots/04_Icarus_Verilog.png)

## 5. PicoRV32 CPU Simulation

The lightweight PicoRV32 testbench demonstrates
instruction fetching, memory reads and memory writes.

![CPU Verification](screenshots/05_CPU_Verification.png)

## References

- https://github.com/YosysHQ/picorv32
- https://github.com/vsdip/vsd-riscv2

## Conclusion

Day 2 demonstrates C and assembly integration,
ABI concepts and basic RISC-V CPU RTL simulation.

## Application Binary Interface

ABI defines register usage, function calls, argument passing, return values and stack management.

## Memory Allocation

- Text: Executable instructions
- Data: Initialized global variables
- BSS: Uninitialized global variables
- Heap: Dynamic memory allocation
- Stack: Local variables and function calls

![Memory Allocation](screenshots/08_Memory_Allocation.png)

## Load, Add and Store Instructions

| Instruction | Operation |
|---|---|
| lw | Load 32-bit word |
| ld | Load 64-bit doubleword |
| add | Add registers |
| addi | Add immediate |
| sw | Store 32-bit word |
| sd | Store 64-bit doubleword |
| blt | Branch if less than |
| ret | Return from function |

![Assembly Operations](screenshots/07_Assembly_Operations.png)

## RISC-V 32 Registers and ABI Names

| Register | ABI | Purpose |
|---|---|---|
| x0 | zero | Constant zero |
| x1 | ra | Return address |
| x2 | sp | Stack pointer |
| x3 | gp | Global pointer |
| x4 | tp | Thread pointer |
| x5 | t0 | Temporary |
| x6 | t1 | Temporary |
| x7 | t2 | Temporary |
| x8 | s0/fp | Saved/frame pointer |
| x9 | s1 | Saved |
| x10 | a0 | Argument/return |
| x11 | a1 | Argument/return |
| x12 | a2 | Argument |
| x13 | a3 | Argument |
| x14 | a4 | Argument |
| x15 | a5 | Argument |
| x16 | a6 | Argument |
| x17 | a7 | Argument |
| x18 | s2 | Saved |
| x19 | s3 | Saved |
| x20 | s4 | Saved |
| x21 | s5 | Saved |
| x22 | s6 | Saved |
| x23 | s7 | Saved |
| x24 | s8 | Saved |
| x25 | s9 | Saved |
| x26 | s10 | Saved |
| x27 | s11 | Saved |
| x28 | t3 | Temporary |
| x29 | t4 | Temporary |
| x30 | t5 | Temporary |
| x31 | t6 | Temporary |

![ABI Registers](screenshots/06_ABI_32_Registers.png)

## Study of New Algorithm

The C program passes arguments to an assembly function.
The assembly function initializes the sum and counter,
adds each integer, increments the counter and returns
the final sum through register a0.

## Assembly Function Analysis

- a0: Initial value and return value
- a1: Input loop limit
- a2: Loop limit
- a3: Loop counter
- a4: Accumulated sum

## Basic RTL Verification Flow

C source -> RISC-V compiler -> Machine code -> CPU instruction memory -> RTL simulation -> Result verification.

The lightweight PicoRV32 simulation demonstrates instruction fetching, memory reads and memory writes.
Execution of compiled C firmware was subsequently verified successfully.

## Execution of C Program on RISC-V RTL CPU

A freestanding C program was compiled for RV32I
using the RISC-V GNU compiler with ILP32 ABI.

The ELF executable was converted into binary and
hexadecimal machine instructions and loaded into
the PicoRV32 instruction memory.

Icarus Verilog was used to simulate the RTL CPU.

### Verification Results

- Input: n = 9
- Expected result: 45
- Actual result: 45
- Result memory address: 0x000003FC
- Verification status: PASS

![RV32 Compilation](screenshots/09_RV32_C_Compilation.png)

![CPU Verification](screenshots/10_C_Program_CPU_Verification.png)

The compiled C program successfully executed
on the simulated PicoRV32 processor.


## Execution of C Program on RISC-V RTL CPU

A freestanding C program was compiled for RV32I
using the RISC-V GNU compiler with ILP32 ABI.

The ELF executable was converted into binary and
hexadecimal machine instructions and loaded into
the PicoRV32 instruction memory.

Icarus Verilog was used to simulate the RTL CPU.

### Verification Results

- Input: n = 9
- Expected result: 45
- Actual result: 45
- Result memory address: 0x000003FC
- Verification status: PASS

![RV32 Compilation](screenshots/09_RV32_C_Compilation.png)

![CPU Verification](screenshots/10_C_Program_CPU_Verification.png)

The compiled C program successfully executed
on the simulated PicoRV32 processor.

