# Day 3 — Pipelined Logic Learning Notes

## Objective

Understand partitioning of related operations into cycle-aligned pipeline stages.

| Topic | Core concept | Logic |
| --- | --- | --- |
| 12 Pipelined Arithmetic | Stage alignment | @0 inputs, @1 addition, @2 multiplication |

- `|pipe` defines a pipeline scope; `@0`, `@1`, and `@2` designate timing stages.
- TL-Verilog aligns signals across referenced stages. C is carried forward to the multiplication stage, aligning it with the intermediate sum.
- The result has two-cycle latency from input at @0 to output at @2. Once filled, the structure can produce an output every cycle.
- The @1 sum is 9 bits wide to hold the sum of two 8-bit inputs. The 16-bit product accommodates the example's (A+5) × 3.
- Compare the supplied Makerchip [diagram](../screenshots/diagrams/12_Pipelined_Arithmetic_Diagram.png) and [waveform](../screenshots/waveforms/12_Pipelined_Arithmetic_Waveform.png) with the [expected timing table](../screenshots/truth_table/12_Pipelined_Arithmetic_Truth_Table.txt).
