# Day 3 — Pipelined Logic Simulation Results

**Environment:** Makerchip / TL-Verilog  
**Evidence:** Participant-provided diagram and waveform screenshots, supplied project URL, and theoretical timing table.

| Practical | Expected behavior / visible waveform observation | Evidence |
| --- | --- | --- |
| 12 Pipelined Arithmetic | The diagram places A, B and C at @0, sum at @1 and result at @2. B=5, C=3; for A=1, sum=6 and result=18 (0x12). The waveform shows products 0x12, 0x15, 0x18, 0x1B and successive values as inputs increment. Stage alignment must be considered when comparing signals. | [Diagram](../screenshots/diagrams/12_Pipelined_Arithmetic_Diagram.png) · [Waveform](../screenshots/waveforms/12_Pipelined_Arithmetic_Waveform.png) |

The theoretical cycle table illustrates two-cycle input-to-output latency after pipeline fill. The captures support visual inspection; the demonstration testbench uses a cycle-count completion condition and an always-zero failure flag, rather than an independent verification assertion. No separate simulation log or exhaustive PASS claim is provided.
