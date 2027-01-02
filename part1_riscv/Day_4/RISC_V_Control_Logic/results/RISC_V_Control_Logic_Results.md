# Simulation results — RISC-V Control Logic

| Practical | Expected result | Observed result |
| --- | --- | --- |
| 06 | Two format-qualified read ports return seeded register contents xN=N; unused operands zero; no writes | Pending actual Makerchip simulation |

The referenced MYTH workshop register-file macro resets each register to its index and prevents writes to x0. Expected results are theoretical; no execution of the complete CPU is claimed.
