# Day 3 — Validity Simulation Results

**Environment:** Makerchip / TL-Verilog  
**Evidence:** Participant-provided diagram and waveform screenshots, supplied project URL, and theoretical calculation table.

| Practical | Expected behavior / visible waveform observation | Evidence |
| --- | --- | --- |
| 15 Validity-Based Logic | At @0, A increments, B stays at 5, and valid pulses for odd A values after reset. The @1 waveform shows meaningful hexadecimal sums 6, 8, A, C, E, 10 and 12 for the aligned valid inputs; zeros displayed between them correspond to invalid cycles and are not interpreted as valid arithmetic results. | [Diagram](../screenshots/diagrams/15_Validity_Based_Logic_Diagram.png) · [Waveform](../screenshots/waveforms/15_Validity_Based_Logic_Waveform.png) |

The calculation table is theoretical. The screenshots support visual inspection; the demonstration testbench uses cycle-count completion and an always-zero failure flag rather than independent assertions. No separate simulation log, exhaustive automated PASS, or physical power measurement is claimed.
