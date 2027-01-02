# Day 3 — Validity Learning Notes

## Objective

Understand validity-qualified computation and how control signals travel with their associated data.

| Topic | Core concept | Logic |
| --- | --- | --- |
| 15 Validity-Based Logic | Conditional validity | @0 valid = !reset AND A[0]; @1 sum = A+B for valid transactions |
| 16 Validity-Based Total Distance | Conditional accumulation | distance = speed × time; reset → 0; valid → previous total + distance; invalid → previous total |
| 17 Two-Cycle Calculator with Validity | Aligned validity and two-cycle feedback | @0 valid and opcode; @1 arithmetic; @2 valid_out, selected result, conditional update |
| 18 Calculator with Single-Value Memory | Validity-qualified memory state | Store at opcode 100; add at 101; recall at 110; hold at 111 |

- The `?$valid` construct identifies the logic whose result is meaningful only for valid transactions.
- Validity must be aligned with the associated data at the receiving stage. An input at @0 produces a corresponding result at @1 one cycle later.
- A result displayed during an invalid cycle is not guaranteed to be meaningful. Do not treat a zero shown during an invalid cycle as a valid arithmetic result.
- Validity can enable clock-gating optimizations where appropriate; this demonstration does not establish measured power savings or physical clock-gating implementation.
- Compare the supplied [diagram](../screenshots/diagrams/15_Validity_Based_Logic_Diagram.png), [waveform](../screenshots/waveforms/15_Validity_Based_Logic_Waveform.png) and theoretical [calculation table](../screenshots/truth_table/15_Validity_Based_Logic_Truth_Table.txt).
- Lab 16 uses an explicit state-update enable: the aligned valid condition controls whether the distance is added to the previous total or the previous total is retained. Reset takes priority. The @2 register shown in the diagram provides feedback from the previous @1 total.
- Lab 17 qualifies the selected result at @2 with `$valid_out`. When reset is inactive, valid transactions update one feedback stream and invalid transactions hold their own `>>2$out` value. The diagram's @3 and @4 registers support delayed feedback references rather than new arithmetic stages.
- Lab 18 adds a 32-bit memory register to the valid calculation stream. Reset clears memory; only the valid store operation writes it. Opcode 101 deliberately adds 2 after store so recall at opcode 110 restores the stored result, visibly demonstrating storage and retrieval. The invalid stream retains its own delayed output and memory. The @3 and @4 connections implement delayed feedback, not extra arithmetic stages.
