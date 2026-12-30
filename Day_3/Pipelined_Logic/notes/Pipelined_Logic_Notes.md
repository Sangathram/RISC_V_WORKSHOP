# Day 3 — Pipelined Logic Learning Notes

## Objective

Understand partitioning of related operations into cycle-aligned pipeline stages.

| Topic | Core concept | Logic |
| --- | --- | --- |
| 12 Pipelined Arithmetic | Stage alignment | @0 inputs, @1 addition, @2 multiplication |
| 13 Pipelined Error Conditions | Arithmetic error detection | @1 detects carry-out and division by zero; @2 combines aligned flags and guards quotient |
| 14 Two-Cycle Calculator | Delayed feedback and interleaved streams | @0 opcode and operand, @1 arithmetic using out(n-2), @2 output selection |

- `|pipe` defines a pipeline scope; `@0`, `@1`, and `@2` designate timing stages.
- TL-Verilog aligns signals across referenced stages. C is carried forward to the multiplication stage, aligning it with the intermediate sum.
- The result has two-cycle latency from input at @0 to output at @2. Once filled, the structure can produce an output every cycle.
- The @1 sum is 9 bits wide to hold the sum of two 8-bit inputs. The 16-bit product accommodates the example's (A+5) × 3.
- Compare the supplied Makerchip [diagram](../screenshots/diagrams/12_Pipelined_Arithmetic_Diagram.png) and [waveform](../screenshots/waveforms/12_Pipelined_Arithmetic_Waveform.png) with the [expected timing table](../screenshots/truth_table/12_Pipelined_Arithmetic_Truth_Table.txt).
- Error flags must be delayed consistently with the associated transaction. An unsigned 4-bit sum overflows when its fifth bit is set; division by zero is handled by selecting a zero quotient. The general OR truth table has four rows, but both flags cannot be high together under this stimulus.
- The two-cycle calculator takes operand 1 from `>>2$out`, which creates two interleaved feedback streams. The Makerchip diagram shows @3 as the feedback register for the delayed reference; it is not an additional arithmetic/output-selection stage. Reset initializes the output to 10.
