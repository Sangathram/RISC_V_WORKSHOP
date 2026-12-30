# Day 3 — Combinational Logic Learning Notes

## Objective

Learn Boolean operations, arithmetic, multiplexing and combinational logic using TL-Verilog and Makerchip.

## Practical concepts

| Topic | Core concept | Logic / equation |
| --- | --- | --- |
| 01 Logic Gates | Boolean operations | NOT, AND, OR, XOR, NAND, NOR, XNOR |
| 02 Vector Addition | Bit width and unsigned addition | out = in1 + in2; a 5-bit output accommodates the sum of 4-bit inputs |
| 03 Single-Bit MUX | Conditional selection | out = sel ? in1 : in2 |
| 04 Vector MUX | Selecting an entire bus | 8-bit output selects 40 or 50 based on sel |
| 05 Half Adder | Two-input binary addition | sum = A XOR B; carry = A AND B |
| 06 Full Adder | Binary addition with carry-in | sum = A XOR B XOR Cin; Cout = AB + BCin + ACin (Boolean OR of products) |
| 07 Combinational Calculator | Operation selection | op = 00 add, 01 subtract, 10 multiply, 11 divide |

## TL-Verilog concepts

- `$signal` denotes a TL-Verilog signal. A range such as `[3:0]` specifies its width.
- `*cyc_cnt` supplies the simulation cycle count and is used to generate stimulus; `*reset` provides the testbench reset.
- Combinational expressions have no history of previous cycles; the diagram shows their dependencies.
- A multi-bit waveform may display hexadecimal values: 0xF = 15, 0x14 = 20, 0x19 = 25, 0x28 = 40, 0x32 = 50, and 0x64 = 100.

## Workflow

1. Open a topic's [TL-Verilog source](../programs/).
2. Load it in Makerchip using the recorded [topic project link](../makerchip_urls/README.md).
3. Compile and simulate; inspect the generated diagram and waveform.
4. Compare signal behavior with the [truth/state tables](../screenshots/truth_table/).
5. Record observations in the [simulation results](../results/Combinational_Logic_Results.md).

## Learning outcome

Connect Boolean equations to hardware dataflow, binary carry generation, operation selection and ALU building blocks.
