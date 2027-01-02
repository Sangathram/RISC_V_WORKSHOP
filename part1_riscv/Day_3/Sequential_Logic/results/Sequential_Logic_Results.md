# Day 3 — Sequential Logic Simulation Results

**Environment:** Makerchip IDE / TL-Verilog  
**Evidence:** Participant-provided diagram and waveform screenshots, existing truth/state tables, and saved Makerchip project URLs.

## Topic-wise observations

| Practical | Expected behavior / visible waveform observation | Evidence |
| --- | --- | --- |
| 08 Up/Down Counter | Reset holds count at 0. The displayed sequence includes 1, 2, 3, 2, 1, 0, F, 0, 1, 2, 3 as direction changes. F represents 15, showing 4-bit underflow wraparound. | [Diagram](../screenshots/diagrams/08_Up_Down_Counter_Diagram.png) · [Waveform](../screenshots/waveforms/08_Up_Down_Counter_Waveform.png) |
| 09 D Flip-Flop | With reset inactive, transitions of Q follow D by one cycle in the supplied waveform. Q is held at zero during reset. The diagram includes the delayed signal connection. | [Diagram](../screenshots/diagrams/09_D_Flip_Flop_Diagram.png) · [Waveform](../screenshots/waveforms/09_D_Flip_Flop_Waveform.png) |
| 10 Accumulator | During reset the sum is zero. After reset the waveform shows 3, 6, 9, C, F, 12, 15, 18 and subsequent hexadecimal values, consistent with adding 3 every cycle (decimal 3, 6, 9, 12, 15, 18, 21, 24). | [Diagram](../screenshots/diagrams/10_Accumulator_Diagram.png) · [Waveform](../screenshots/waveforms/10_Accumulator_Waveform.png) |
| 11 Sequential Calculator | Reset initializes output to A (10 decimal). The active waveform shows output values 8, 10, 8, A in hexadecimal as opcodes 1, 2, 3 and 0 select subtraction, multiplication, division and addition; the previous output appears at val1. | [Diagram](../screenshots/diagrams/11_Sequential_Calculator_Diagram.png) · [Waveform](../screenshots/waveforms/11_Sequential_Calculator_Waveform.png) |

## Documentation status

All four sequential practicals have a source file, PNG/TXT truth or state table, Makerchip diagram, waveform, and supplied saved project URL. See the [project index](../README.md).

The visual observations are consistent with the intended logic in the examples. The existing testbench marks `*passed` based on the cycle count and sets `*failed` to zero; it does not compare every measured signal with an independent expected value. No formal assertion coverage or simulation-log PASS is claimed. Source editor screenshots and separate log screenshots have not been supplied.

## Conclusion

The diagram and waveform document reset, state feedback, direction reversal, 4-bit counter wraparound, and the D flip-flop's one-cycle data delay, successive accumulation, and calculator output feedback.
