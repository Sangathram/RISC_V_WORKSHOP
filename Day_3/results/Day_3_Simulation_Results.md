# Day 3 – Simulation Results

**Environment:** Makerchip IDE / TL-Verilog  
**Evidence:** Participant-provided diagram and waveform screenshots, existing truth/state tables, and saved Makerchip project URLs.

## Topic-wise observations

| Practical | Expected behavior / visible waveform observation | Evidence |
| --- | --- | --- |
| 01 Logic Gates | Output traces vary with inputs A and B; AND, OR, NOT, XOR, NAND, NOR and XNOR follow the respective Boolean operations. | [Diagram](../screenshots/diagrams/01_Logic_Gates_Diagram.png) · [Waveform](../screenshots/waveforms/01_Logic_Gates_Waveform.png) |
| 02 Vector Addition | Input 1 cycles through 4-bit values, input 2 stays at 5; e.g. F + 5 = 14 in hexadecimal (20 decimal). Output has 5 bits. | [Diagram](../screenshots/diagrams/02_Vector_Addition_Diagram.png) · [Waveform](../screenshots/waveforms/02_Vector_Addition_Waveform.png) |
| 03 Single-Bit MUX | With sel = 0 the output follows in2; with sel = 1 it follows in1. | [Diagram](../screenshots/diagrams/03_Single_Bit_MUX_Diagram.png) · [Waveform](../screenshots/waveforms/03_Single_Bit_MUX_Waveform.png) |
| 04 Vector MUX | Output switches between 0x32 (50) for sel = 0 and 0x28 (40) for sel = 1. | [Diagram](../screenshots/diagrams/04_Vector_MUX_Diagram.png) · [Waveform](../screenshots/waveforms/04_Vector_MUX_Waveform.png) |
| 05 Half Adder | Sum and carry traces correspond to XOR and AND respectively; when both inputs are 1, sum = 0 and carry = 1. | [Diagram](../screenshots/diagrams/05_Half_Adder_Diagram.png) · [Waveform](../screenshots/waveforms/05_Half_Adder_Waveform.png) |
| 06 Full Adder | Sum is the XOR of three inputs; carry-out is 1 when at least two inputs are 1. | [Diagram](../screenshots/diagrams/06_Full_Adder_Diagram.png) · [Waveform](../screenshots/waveforms/06_Full_Adder_Waveform.png) |
| 07 Combinational Calculator | For inputs 20 and 5, the waveform shows 0x19, 0xF, 0x64 and 0x4 (25, 15, 100 and 4) as op changes through 00, 01, 10 and 11. | [Diagram](../screenshots/diagrams/07_Combinational_Calculator_Diagram.png) · [Waveform](../screenshots/waveforms/07_Combinational_Calculator_Waveform.png) |
| 08 Up/Down Counter | Reset holds count at 0. The displayed sequence includes 1, 2, 3, 2, 1, 0, F, 0, 1, 2, 3 as direction changes. F represents 15, showing 4-bit underflow wraparound. | [Diagram](../screenshots/diagrams/08_Up_Down_Counter_Diagram.png) · [Waveform](../screenshots/waveforms/08_Up_Down_Counter_Waveform.png) |

## Documentation status

All eight practicals have a source file, PNG/TXT truth or state table, Makerchip diagram, waveform, and supplied saved project URL. See the [project index](../README.md).

The visual observations are consistent with the intended logic in the examples. The existing testbench marks `*passed` based on the cycle count and sets `*failed` to zero; it does not compare every measured signal with an independent expected value. No formal assertion coverage or simulation-log PASS is claimed. Source editor screenshots and separate log screenshots have not been supplied.

## Conclusion

The diagrams and waveforms document the eight combinational and sequential design exercises, including arithmetic selection, binary carry generation, reset, state feedback and counter wraparound.
