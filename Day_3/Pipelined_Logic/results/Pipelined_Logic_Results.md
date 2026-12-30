# Day 3 — Pipelined Logic Simulation Results

**Environment:** Makerchip / TL-Verilog  
**Evidence:** Participant-provided diagram and waveform screenshots, supplied project URL, and theoretical timing table.

| Practical | Expected behavior / visible waveform observation | Evidence |
| --- | --- | --- |
| 12 Pipelined Arithmetic | The diagram places A, B and C at @0, sum at @1 and result at @2. B=5, C=3; for A=1, sum=6 and result=18 (0x12). The waveform shows products 0x12, 0x15, 0x18, 0x1B and successive values as inputs increment. Stage alignment must be considered when comparing signals. | [Diagram](../screenshots/diagrams/12_Pipelined_Arithmetic_Diagram.png) · [Waveform](../screenshots/waveforms/12_Pipelined_Arithmetic_Waveform.png) |
| 13 Pipelined Error Conditions | The waveform shows B alternating between A (hexadecimal 10) and 0, division-by-zero toggling at @1, sum carry-out becoming high for selected larger inputs, and the aligned combined error at @2. Quotient is forced to zero for a zero divisor. The simultaneous-flag case is not reachable under this stimulus. | [Diagram](../screenshots/diagrams/13_Pipelined_Error_Conditions_Diagram.png) · [Waveform](../screenshots/waveforms/13_Pipelined_Error_Conditions_Waveform.png) |
| 14 Two-Cycle Calculator | The diagram shows opcode/operand inputs at @0, arithmetic and delayed val1 at @1, result selection at @2, and an @3 feedback register. The supplied waveform shows reset initialization to A (hexadecimal 10), then changing outputs including C, 8, A, 10 and 14 hexadecimal (12, 8, 10, 16 and 20 decimal). Operand 1 uses the output from two transactions earlier; compare aligned transactions rather than unshifted waveform columns. | [Diagram](../screenshots/diagrams/14_Two_Cycle_Calculator_Diagram.png) · [Waveform](../screenshots/waveforms/14_Two_Cycle_Calculator_Waveform.png) |

The theoretical cycle table illustrates two-cycle input-to-output latency after pipeline fill. The captures support visual inspection; the demonstration testbench uses a cycle-count completion condition and an always-zero failure flag, rather than an independent verification assertion. No separate simulation log or exhaustive PASS claim is provided.
