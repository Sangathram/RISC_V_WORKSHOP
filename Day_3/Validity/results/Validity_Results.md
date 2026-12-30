# Day 3 — Validity Simulation Results

**Environment:** Makerchip / TL-Verilog  
**Evidence:** Participant-provided diagram and waveform screenshots, supplied project URL, and theoretical calculation table.

| Practical | Expected behavior / visible waveform observation | Evidence |
| --- | --- | --- |
| 15 Validity-Based Logic | At @0, A increments, B stays at 5, and valid pulses for odd A values after reset. The @1 waveform shows meaningful hexadecimal sums 6, 8, A, C, E, 10 and 12 for the aligned valid inputs; zeros displayed between them correspond to invalid cycles and are not interpreted as valid arithmetic results. | [Diagram](../screenshots/diagrams/15_Validity_Based_Logic_Diagram.png) · [Waveform](../screenshots/waveforms/15_Validity_Based_Logic_Waveform.png) |
| 16 Validity-Based Total Distance | Speed=4 and time=2 give distance=8. After reset, the total waveform shows 8, 10, 18, 20, 28, 30, 38 in hexadecimal (8, 16, 24, 32, 40, 48, 56 decimal), with each value held through the invalid transaction. The @2 register provides the delayed feedback for accumulation. | [Diagram](../screenshots/diagrams/16_Validity_Total_Distance_Diagram.png) · [Waveform](../screenshots/waveforms/16_Validity_Total_Distance_Waveform.png) |
| 17 Two-Cycle Calculator with Validity | The waveform shows alternating @0 valid and the aligned @2 valid_out. After initialization, meaningful output values include C, A, 14, A in hexadecimal (12, 10, 20, 10 decimal), corresponding to the valid addition, subtraction, multiplication and division stream. Invalid output transactions retain their separate delayed feedback value. The diagram includes @3 and @4 feedback registers. | [Diagram](../screenshots/diagrams/17_Two_Cycle_Calculator_With_Validity_Diagram.png) · [Waveform](../screenshots/waveforms/17_Two_Cycle_Calculator_With_Validity_Waveform.png) |

The calculation table is theoretical. The screenshots support visual inspection; the demonstration testbench uses cycle-count completion and an always-zero failure flag rather than independent assertions. No separate simulation log, exhaustive automated PASS, or physical power measurement is claimed.
