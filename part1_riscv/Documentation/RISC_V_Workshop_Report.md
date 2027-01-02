# RISC-V Workshop — Combined Day 1–4 Technical Report

**Participant:** B. Sangathram  
**Institution:** Anurag University  
**Department:** Electronics and Communication Engineering  
**Training platform:** VLSI System Design (VSD)  
**Updated:** 2 January 2027

[Illustrated Days 1–4 PDF (56 pages)](RISC_V_Workshop_Report.pdf) · [Documentation index](README.md) · [Repository overview](../README.md)

## Objective and tools

Develop an understanding of RISC-V instruction execution, compilation, ABI conventions, RTL verification, and digital logic with TL-Verilog. The workshop uses Ubuntu/VirtualBox, Docker, GNU GCC, RISC-V GCC, Spike, Icarus Verilog, PicoRV32, Makerchip, Git and GitHub.

## Day 1 — RISC-V ISA and GNU toolchain

- Compile and execute C natively and cross-compile for RISC-V; run the compiled program in Spike.
- Analyze instructions with objdump: R, I, S, B, U and J formats. Practice register and memory inspection in Spike.
- Study signed and unsigned 32/64-bit ranges and two's-complement representation.
- Observe C compilation from preprocessing through assembly and linking.

The exercise computes the sum of integers 1 through 9: 9 × 10 / 2 = 45.

[Detailed Day 1 documentation and screenshots](../Day_1/README.md).

## Day 2 — ABI and RTL verification

- Integrate C and RISC-V assembly functions; study argument and return registers, caller/callee conventions and the stack.
- Examine load, add, store, branch and return instructions; distinguish text, data, BSS, heap and stack.
- Compile RV32I freestanding C firmware using the ILP32 ABI, convert ELF to machine-code data, load PicoRV32 instruction memory, and simulate in Icarus Verilog.

| Recorded CPU verification item | Value |
| --- | --- |
| Input | n = 9 |
| Expected result | 45 |
| Actual result | 45 |
| Result memory address | 0x000003FC |
| Recorded verification status | PASS |

[Detailed Day 2 documentation and verification screenshots](../Day_2/README.md).

## Day 3 — Digital Logic with TL-Verilog and Makerchip

Design combinational, sequential, pipelined and validity-controlled hardware. TL-Verilog stage labels such as `@0`, `@1` and `@2` express timing; delayed references communicate prior-cycle state. Pipeline observations must be aligned by transaction rather than comparing unrelated cycles. Hexadecimal values in Makerchip waveforms are identified where relevant.

| Section | Practicals |
| --- | ---: |
| Combinational Logic | 7 |
| Sequential Logic | 4 |
| Pipelined Logic | 3 |
| Validity | 4 |
| **Total** | **18** |

[Complete Day 3 evidence index](../Day_3/README.md).

### Combinational Logic

[Section overview](../Day_3/Combinational_Logic/README.md) · [Learning notes](../Day_3/Combinational_Logic/notes/Combinational_Logic_Notes.md) · [Simulation results](../Day_3/Combinational_Logic/results/Combinational_Logic_Results.md)

#### 01 — Logic Gates

**Design:** NOT = ~A; AND = A & B; OR = A | B; XOR = A ^ B; NAND, NOR and XNOR are complements.

**Waveform observation:** Output traces vary with inputs A and B; AND, OR, NOT, XOR, NAND, NOR and XNOR follow the respective Boolean operations.

[TL-Verilog source](../Day_3/Combinational_Logic/programs/01_Logic_Gates.tlv) · [Truth/state table TXT](../Day_3/Combinational_Logic/screenshots/truth_table/01_Logic_Gates_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Combinational_Logic/screenshots/truth_table/01_Logic_Gates_Truth_Table.png) · [Diagram](../Day_3/Combinational_Logic/screenshots/diagrams/01_Logic_Gates_Diagram.png) · [Waveform](../Day_3/Combinational_Logic/screenshots/waveforms/01_Logic_Gates_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0Aqcrk)

#### 02 — Vector Addition

**Design:** Out[4:0] = In1[3:0] + In2[3:0], with In2 = 5.

**Waveform observation:** Input 1 cycles through 4-bit values, input 2 stays at 5; e.g. F + 5 = 14 in hexadecimal (20 decimal). Output has 5 bits.

[TL-Verilog source](../Day_3/Combinational_Logic/programs/02_Vector_Addition.tlv) · [Truth/state table TXT](../Day_3/Combinational_Logic/screenshots/truth_table/02_Vector_Addition_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Combinational_Logic/screenshots/truth_table/02_Vector_Addition_Truth_Table.png) · [Diagram](../Day_3/Combinational_Logic/screenshots/diagrams/02_Vector_Addition_Diagram.png) · [Waveform](../Day_3/Combinational_Logic/screenshots/waveforms/02_Vector_Addition_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0BocPw)

#### 03 — Single-Bit MUX

**Design:** Out = sel ? in1 : in2 (single-bit data).

**Waveform observation:** With sel = 0 the output follows in2; with sel = 1 it follows in1.

[TL-Verilog source](../Day_3/Combinational_Logic/programs/03_Single_Bit_MUX.tlv) · [Truth/state table TXT](../Day_3/Combinational_Logic/screenshots/truth_table/03_Single_Bit_MUX_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Combinational_Logic/screenshots/truth_table/03_Single_Bit_MUX_Truth_Table.png) · [Diagram](../Day_3/Combinational_Logic/screenshots/diagrams/03_Single_Bit_MUX_Diagram.png) · [Waveform](../Day_3/Combinational_Logic/screenshots/waveforms/03_Single_Bit_MUX_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0DNcj8)

#### 04 — Vector MUX

**Design:** Out = sel ? 40 : 50 (8-bit data).

**Waveform observation:** Output switches between 0x32 (50) for sel = 0 and 0x28 (40) for sel = 1.

[TL-Verilog source](../Day_3/Combinational_Logic/programs/04_Vector_MUX.tlv) · [Truth/state table TXT](../Day_3/Combinational_Logic/screenshots/truth_table/04_Vector_MUX_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Combinational_Logic/screenshots/truth_table/04_Vector_MUX_Truth_Table.png) · [Diagram](../Day_3/Combinational_Logic/screenshots/diagrams/04_Vector_MUX_Diagram.png) · [Waveform](../Day_3/Combinational_Logic/screenshots/waveforms/04_Vector_MUX_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0EOc6J)

#### 05 — Half Adder

**Design:** Sum = A XOR B; Carry = A AND B.

**Waveform observation:** Sum and carry traces correspond to XOR and AND respectively; when both inputs are 1, sum = 0 and carry = 1.

[TL-Verilog source](../Day_3/Combinational_Logic/programs/05_Half_Adder.tlv) · [Truth/state table TXT](../Day_3/Combinational_Logic/screenshots/truth_table/05_Half_Adder_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Combinational_Logic/screenshots/truth_table/05_Half_Adder_Truth_Table.png) · [Diagram](../Day_3/Combinational_Logic/screenshots/diagrams/05_Half_Adder_Diagram.png) · [Waveform](../Day_3/Combinational_Logic/screenshots/waveforms/05_Half_Adder_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0GncL1)

#### 06 — Full Adder

**Design:** Sum = A XOR B XOR Cin; Cout = AB OR BCin OR ACin.

**Waveform observation:** Sum is the XOR of three inputs; carry-out is 1 when at least two inputs are 1.

[TL-Verilog source](../Day_3/Combinational_Logic/programs/06_Full_Adder.tlv) · [Truth/state table TXT](../Day_3/Combinational_Logic/screenshots/truth_table/06_Full_Adder_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Combinational_Logic/screenshots/truth_table/06_Full_Adder_Truth_Table.png) · [Diagram](../Day_3/Combinational_Logic/screenshots/diagrams/06_Full_Adder_Diagram.png) · [Waveform](../Day_3/Combinational_Logic/screenshots/waveforms/06_Full_Adder_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0JDcQ8)

#### 07 — Combinational Calculator

**Design:** Inputs 20 and 5; opcode 00/01/10/11 selects +, -, x or /.

**Waveform observation:** For inputs 20 and 5, the waveform shows 0x19, 0xF, 0x64 and 0x4 (25, 15, 100 and 4) as op changes through 00, 01, 10 and 11.

[TL-Verilog source](../Day_3/Combinational_Logic/programs/07_Combinational_Calculator.tlv) · [Truth/state table TXT](../Day_3/Combinational_Logic/screenshots/truth_table/07_Combinational_Calculator_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Combinational_Logic/screenshots/truth_table/07_Combinational_Calculator_Truth_Table.png) · [Diagram](../Day_3/Combinational_Logic/screenshots/diagrams/07_Combinational_Calculator_Diagram.png) · [Waveform](../Day_3/Combinational_Logic/screenshots/waveforms/07_Combinational_Calculator_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0L6cYN)

### Sequential Logic

[Section overview](../Day_3/Sequential_Logic/README.md) · [Learning notes](../Day_3/Sequential_Logic/notes/Sequential_Logic_Notes.md) · [Simulation results](../Day_3/Sequential_Logic/results/Sequential_Logic_Results.md)

#### 08 — Up/Down Counter

**Design:** Reset -> 0; up -> previous count + 1; down -> previous count - 1 (modulo 16).

**Waveform observation:** Reset holds count at 0. The displayed sequence includes 1, 2, 3, 2, 1, 0, F, 0, 1, 2, 3 as direction changes. F represents 15, showing 4-bit underflow wraparound.

[TL-Verilog source](../Day_3/Sequential_Logic/programs/08_Up_Down_Counter.tlv) · [Truth/state table TXT](../Day_3/Sequential_Logic/screenshots/truth_table/08_Up_Down_Counter_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Sequential_Logic/screenshots/truth_table/08_Up_Down_Counter_Truth_Table.png) · [Diagram](../Day_3/Sequential_Logic/screenshots/diagrams/08_Up_Down_Counter_Diagram.png) · [Waveform](../Day_3/Sequential_Logic/screenshots/waveforms/08_Up_Down_Counter_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0MDc66)

#### 09 — D Flip-Flop

**Design:** Q(t) = reset(t) ? 0 : D(t-1).

**Waveform observation:** With reset inactive, transitions of Q follow D by one cycle in the supplied waveform. Q is held at zero during reset. The diagram includes the delayed signal connection.

[TL-Verilog source](../Day_3/Sequential_Logic/programs/09_D_Flip_Flop.tlv) · [Truth/state table TXT](../Day_3/Sequential_Logic/screenshots/truth_table/09_D_Flip_Flop_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Sequential_Logic/screenshots/truth_table/09_D_Flip_Flop_Truth_Table.png) · [Diagram](../Day_3/Sequential_Logic/screenshots/diagrams/09_D_Flip_Flop_Diagram.png) · [Waveform](../Day_3/Sequential_Logic/screenshots/waveforms/09_D_Flip_Flop_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0Olc2Z)

#### 10 — Accumulator

**Design:** Sum(t) = reset ? 0 : previous sum + 3 (16-bit).

**Waveform observation:** During reset the sum is zero. After reset the waveform shows 3, 6, 9, C, F, 12, 15, 18 and subsequent hexadecimal values, consistent with adding 3 every cycle (decimal 3, 6, 9, 12, 15, 18, 21, 24).

[TL-Verilog source](../Day_3/Sequential_Logic/programs/10_Accumulator.tlv) · [Truth/state table TXT](../Day_3/Sequential_Logic/screenshots/truth_table/10_Accumulator_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Sequential_Logic/screenshots/truth_table/10_Accumulator_Truth_Table.png) · [Diagram](../Day_3/Sequential_Logic/screenshots/diagrams/10_Accumulator_Diagram.png) · [Waveform](../Day_3/Sequential_Logic/screenshots/waveforms/10_Accumulator_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0Pmc5o)

#### 11 — Sequential Calculator

**Design:** Reset -> 10; apply opcode to previous output and constant 2.

**Waveform observation:** Reset initializes output to A (10 decimal). The active waveform shows output values 8, 10, 8, A in hexadecimal as opcodes 1, 2, 3 and 0 select subtraction, multiplication, division and addition; the previous output appears at val1.

[TL-Verilog source](../Day_3/Sequential_Logic/programs/11_Sequential_Calculator.tlv) · [Truth/state table TXT](../Day_3/Sequential_Logic/screenshots/truth_table/11_Sequential_Calculator_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Sequential_Logic/screenshots/truth_table/11_Sequential_Calculator_Truth_Table.png) · [Diagram](../Day_3/Sequential_Logic/screenshots/diagrams/11_Sequential_Calculator_Diagram.png) · [Waveform](../Day_3/Sequential_Logic/screenshots/waveforms/11_Sequential_Calculator_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0QJcN9)

### Pipelined Logic

[Section overview](../Day_3/Pipelined_Logic/README.md) · [Learning notes](../Day_3/Pipelined_Logic/notes/Pipelined_Logic_Notes.md) · [Simulation results](../Day_3/Pipelined_Logic/results/Pipelined_Logic_Results.md)

#### 12 — Pipelined Arithmetic

**Design:** @0 operands; @1 Sum = A+B; @2 Result = Sum x C (B=5, C=3).

**Waveform observation:** The diagram places A, B and C at @0, sum at @1 and result at @2. B=5, C=3; for A=1, sum=6 and result=18 (0x12). The waveform shows products 0x12, 0x15, 0x18, 0x1B and successive values as inputs increment. Stage alignment must be considered when comparing signals.

[TL-Verilog source](../Day_3/Pipelined_Logic/programs/12_Pipelined_Arithmetic.tlv) · [Truth/state table TXT](../Day_3/Pipelined_Logic/screenshots/truth_table/12_Pipelined_Arithmetic_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Pipelined_Logic/screenshots/truth_table/12_Pipelined_Arithmetic_Truth_Table.png) · [Diagram](../Day_3/Pipelined_Logic/screenshots/diagrams/12_Pipelined_Arithmetic_Diagram.png) · [Waveform](../Day_3/Pipelined_Logic/screenshots/waveforms/12_Pipelined_Arithmetic_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0WOcy0)

#### 13 — Pipelined Error Conditions

**Design:** @1 Overflow = Sum[4], Div_zero = (B=0); @2 Error = Overflow OR Div_zero.

**Waveform observation:** The waveform shows B alternating between A (hexadecimal 10) and 0, division-by-zero toggling at @1, sum carry-out becoming high for selected larger inputs, and the aligned combined error at @2. Quotient is forced to zero for a zero divisor. The simultaneous-flag case is not reachable under this stimulus.

[TL-Verilog source](../Day_3/Pipelined_Logic/programs/13_Pipelined_Error_Conditions.tlv) · [Truth/state table TXT](../Day_3/Pipelined_Logic/screenshots/truth_table/13_Pipelined_Error_Conditions_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Pipelined_Logic/screenshots/truth_table/13_Pipelined_Error_Conditions_Truth_Table.png) · [Diagram](../Day_3/Pipelined_Logic/screenshots/diagrams/13_Pipelined_Error_Conditions_Diagram.png) · [Waveform](../Day_3/Pipelined_Logic/screenshots/waveforms/13_Pipelined_Error_Conditions_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-024cEO)

#### 14 — Two-Cycle Calculator

**Design:** @1 uses Out(n-2) and 2; @2 selects arithmetic result or reset value 10.

**Waveform observation:** The diagram shows opcode/operand inputs at @0, arithmetic and delayed val1 at @1, result selection at @2, and an @3 feedback register. The supplied waveform shows reset initialization to A (hexadecimal 10), then changing outputs including C, 8, A, 10 and 14 hexadecimal (12, 8, 10, 16 and 20 decimal). Operand 1 uses the output from two transactions earlier; compare aligned transactions rather than unshifted waveform columns.

[TL-Verilog source](../Day_3/Pipelined_Logic/programs/14_Two_Cycle_Calculator.tlv) · [Truth/state table TXT](../Day_3/Pipelined_Logic/screenshots/truth_table/14_Two_Cycle_Calculator_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Pipelined_Logic/screenshots/truth_table/14_Two_Cycle_Calculator_Truth_Table.png) · [Diagram](../Day_3/Pipelined_Logic/screenshots/diagrams/14_Two_Cycle_Calculator_Diagram.png) · [Waveform](../Day_3/Pipelined_Logic/screenshots/waveforms/14_Two_Cycle_Calculator_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-04mc7o)

### Validity

[Section overview](../Day_3/Validity/README.md) · [Learning notes](../Day_3/Validity/notes/Validity_Notes.md) · [Simulation results](../Day_3/Validity/results/Validity_Results.md)

#### 15 — Validity-Based Logic

**Design:** @0 Valid = !reset AND A[0]; @1 Sum = A+B for valid transactions (B=5).

**Waveform observation:** At @0, A increments, B stays at 5, and valid pulses for odd A values after reset. The @1 waveform shows meaningful hexadecimal sums 6, 8, A, C, E, 10 and 12 for the aligned valid inputs; zeros displayed between them correspond to invalid cycles and are not interpreted as valid arithmetic results.

[TL-Verilog source](../Day_3/Validity/programs/15_Validity_Based_Logic.tlv) · [Truth/state table TXT](../Day_3/Validity/screenshots/truth_table/15_Validity_Based_Logic_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Validity/screenshots/truth_table/15_Validity_Based_Logic_Truth_Table.png) · [Diagram](../Day_3/Validity/screenshots/diagrams/15_Validity_Based_Logic_Diagram.png) · [Waveform](../Day_3/Validity/screenshots/waveforms/15_Validity_Based_Logic_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0rZcDY)

#### 16 — Validity-Based Total Distance

**Design:** Distance = 4 x 2 = 8; reset clears total, valid adds 8, invalid holds previous total.

**Waveform observation:** Speed=4 and time=2 give distance=8. After reset, the total waveform shows 8, 10, 18, 20, 28, 30, 38 in hexadecimal (8, 16, 24, 32, 40, 48, 56 decimal), with each value held through the invalid transaction. The @2 register provides the delayed feedback for accumulation.

[TL-Verilog source](../Day_3/Validity/programs/16_Validity_Total_Distance.tlv) · [Truth/state table TXT](../Day_3/Validity/screenshots/truth_table/16_Validity_Total_Distance_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Validity/screenshots/truth_table/16_Validity_Total_Distance_Truth_Table.png) · [Diagram](../Day_3/Validity/screenshots/diagrams/16_Validity_Total_Distance_Diagram.png) · [Waveform](../Day_3/Validity/screenshots/waveforms/16_Validity_Total_Distance_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0vqcy9)

#### 17 — Two-Cycle Calculator with Validity

**Design:** @2 output valid qualifies the result; reset -> 10; invalid holds its own Out(n-2).

**Waveform observation:** The waveform shows alternating @0 valid and the aligned @2 valid_out. After initialization, meaningful output values include C, A, 14, A in hexadecimal (12, 10, 20, 10 decimal), corresponding to the valid addition, subtraction, multiplication and division stream. Invalid output transactions retain their separate delayed feedback value. The diagram includes @3 and @4 feedback registers.

[TL-Verilog source](../Day_3/Validity/programs/17_Two_Cycle_Calculator_With_Validity.tlv) · [Truth/state table TXT](../Day_3/Validity/screenshots/truth_table/17_Two_Cycle_Calculator_With_Validity_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Validity/screenshots/truth_table/17_Two_Cycle_Calculator_With_Validity_Truth_Table.png) · [Diagram](../Day_3/Validity/screenshots/diagrams/17_Two_Cycle_Calculator_With_Validity_Diagram.png) · [Waveform](../Day_3/Validity/screenshots/waveforms/17_Two_Cycle_Calculator_With_Validity_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0w9cR6)

#### 18 — Calculator with Single-Value Memory

**Design:** Store 100 saves previous output; 101 adds 2; recall 110 restores memory; 111 holds.

**Waveform observation:** The supplied diagram includes memory, arithmetic result selection, valid_out and delayed feedback registers. The waveform displays memory initially zero, then A (10 decimal) for the valid stream interleaved with the invalid stream's zero, and changing calculator outputs. The expected store/add/recall sequence saves 10, changes the output to 12, then recalls 10; compare opcode and valid_out with stage alignment.

[TL-Verilog source](../Day_3/Validity/programs/18_Calculator_Single_Value_Memory.tlv) · [Truth/state table TXT](../Day_3/Validity/screenshots/truth_table/18_Calculator_Single_Value_Memory_Truth_Table.txt) · [Truth/state table PNG](../Day_3/Validity/screenshots/truth_table/18_Calculator_Single_Value_Memory_Truth_Table.png) · [Diagram](../Day_3/Validity/screenshots/diagrams/18_Calculator_Single_Value_Memory_Diagram.png) · [Waveform](../Day_3/Validity/screenshots/waveforms/18_Calculator_Single_Value_Memory_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0xqcQ3)

### Wrap-up

The bonus hierarchy concept introduces nested scopes and replicated design structures. No further wrap-up practical was reported; the course-platform closer is not independently verified.

### Evidence and verification scope

- 18 TL-Verilog source programs and 18 Makerchip project shortcuts.
- 36 truth/state table files (18 PNG and 18 TXT), containing expected or theoretical results.
- 18 actual Makerchip dataflow diagrams and 18 actual waveforms, retained as full-sized repository captures.
- Four section-specific notes and four results documents.
- The supplied captures support visual inspection of the designs. The examples use cycle-count completion rather than exhaustive independent assertions; separate source-editor and simulation-log captures were not supplied.

To reproduce: open the linked project or load its TLV code in Makerchip, compile and simulate, inspect the diagram and waveform, align stages and compare against the expected table. Saved Makerchip URLs are participant-supplied and depend on the platform's availability.

## Day 4 — Basic RISC-V CPU microarchitecture

Day 4 develops a basic TL-Verilog CPU from the MYTH workshop starter program. The sample implementation supports ADD, ADDI and BLT, classifies instruction formats, and decodes their immediate and register fields; it is not a full RV32I ISA implementation. The instruction memory contains eight 32-bit words and the 32-entry register-file macro provides two read ports and one write port.

[Introduction](../Day_4/Introduction/README.md) · [Fetch & decode](../Day_4/Fetch_and_Decode/README.md) · [Control logic](../Day_4/RISC_V_Control_Logic/README.md)

| Practical | Learning objective |
| --- | --- |
| 01 | Program counter and instruction fetch |
| 02 | Instruction-type decode |
| 03 | Immediate decode |
| 04 | Instruction field decode |
| 05 | Individual instruction decode |
| 06 | Register file read |
| 07 | ALU and signed comparison |
| 08 | Register-file write-back |
| 09 | Register array and selected aliases |
| 10 | Branch feedback and loop control |
| 11 | Final sample-program self-check |

### CPU design and verification

The ALU adds either two register values or a register and immediate. The register write-back path only enables valid arithmetic destination registers and excludes x0. BLT compares signed operands and has no register result. The PC is updated from the prior instruction's completed branch decision in the same execution stage. A taken BLT at byte PC 24 redirects to byte PC 16; the program stops fetching at PC 32.

The instruction-level expected outcome is 35 supported instructions, 10 BLT instructions and 9 taken branches. The loop adds 0 through 9, equivalent to the sum from 1 through 9, giving 45 (0x2D). The final self-check compares the sum, expected register state and three execution counts, with failure on incorrect terminal state or timeout.

| Final check | Expected | Visible observation |
| --- | --- | --- |
| x14 accumulated sum | 45 (0x2D) | 0x2D |
| x13 counter | 10 (0xA) | 0xA |
| x12 limit | 10 (0xA) | 0xA |
| x0 | 0 | 0 |
| BLT instructions | 10 | 0xA |
| Taken branches | 9 | 9 |
| x10 final result | 45 (0x2D) | Final copy outside screenshot |
| Supported instructions | 35 (0x23) | Terminal count outside screenshot |
| Terminal self-check | PASS | Terminal waveform/log not supplied |

[Final TL-Verilog source](../Day_4/RISC_V_Control_Logic/programs/11_Final_CPU_Simulation_Verification.tlv) · [Expected table](../Day_4/RISC_V_Control_Logic/screenshots/truth_table/11_Final_CPU_Simulation_Verification_Truth_Table.txt) · [Final diagram](../Day_4/RISC_V_Control_Logic/screenshots/diagrams/11_Final_CPU_Simulation_Verification_Diagram.png) · [Check waveform](../Day_4/RISC_V_Control_Logic/screenshots/waveforms/11_Final_CPU_Simulation_Verification_Waveform.png) · [Register waveform](../Day_4/RISC_V_Control_Logic/screenshots/waveforms/11_Final_CPU_Simulation_Verification_Waveform_Registers.png) · [Makerchip project](https://www.makerchip.com/v244/ide/~0mZfKcyN/p-0jQc3L)

All 11 agreed practicals have actual diagram and waveform captures, with theoretical expected tables and supplied Makerchip URLs. Some signal rows in earlier captures are below the viewport; the final arithmetic accumulation is directly observed, while final x10 and terminal PASS evidence were not supplied. The participant confirmed Day 4 complete on 2 January 2027. This demonstration does not constitute full RV32I or formal verification.

## Conclusion and next step

Day 1 covered RISC-V compilation and ISA simulation. Day 2 connected C/assembly and ABI to RTL CPU verification, with recorded expected and actual result 45 (PASS). Day 3 documented all 18 agreed digital logic practicals, progressing from Boolean logic through state, pipeline alignment, validity gating and memory feedback. Day 4 documents all 11 basic CPU practicals and the observed accumulated sum of 45 (0x2D); the participant confirms Day 4 complete. The final accumulated sum is directly observed, while terminal self-check PASS is not independently confirmed.

## References

- [RISC-V workshop resources](https://github.com/vsdip/vsd-riscv2)
- [PicoRV32](https://github.com/YosysHQ/picorv32)
- [Makerchip](https://makerchip.com/)
- [Assignment 2 documentation (separate submission)](../Assignment2/README.md)
