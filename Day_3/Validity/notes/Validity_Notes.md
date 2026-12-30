# Day 3 — Validity Learning Notes

## Objective

Understand validity-qualified computation and how control signals travel with their associated data.

| Topic | Core concept | Logic |
| --- | --- | --- |
| 15 Validity-Based Logic | Conditional validity | @0 valid = !reset AND A[0]; @1 sum = A+B for valid transactions |

- The `?$valid` construct identifies the logic whose result is meaningful only for valid transactions.
- Validity must be aligned with the associated data at the receiving stage. An input at @0 produces a corresponding result at @1 one cycle later.
- A result displayed during an invalid cycle is not guaranteed to be meaningful. Do not treat a zero shown during an invalid cycle as a valid arithmetic result.
- Validity can enable clock-gating optimizations where appropriate; this demonstration does not establish measured power savings or physical clock-gating implementation.
- Compare the supplied [diagram](../screenshots/diagrams/15_Validity_Based_Logic_Diagram.png), [waveform](../screenshots/waveforms/15_Validity_Based_Logic_Waveform.png) and theoretical [calculation table](../screenshots/truth_table/15_Validity_Based_Logic_Truth_Table.txt).
