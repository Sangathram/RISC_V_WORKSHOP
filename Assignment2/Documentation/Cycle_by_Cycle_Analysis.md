# Cycle-by-Cycle Pipeline Analysis

## Pipeline Timing

Cycle 1 is defined as the first accepted input
after reset has settled.

| Cycle | Valid In | Valid S1 | Valid Out | Output Status |
|-------|----------|----------|-----------|---------------|
| 1 | 1 | 0 | 0 | Invalid |
| 2 | 0 | 1 | 0 | Invalid |
| 3 | 1 | 0 | 1 | Valid: 138 |
| 4 | 0 | 1 | 0 | Invalid |
| 5 | 1 | 0 | 1 | Valid: 138 |
| 6 | 0 | 1 | 0 | Invalid |
| 7 | 1 | 0 | 1 | Valid: 138 |
| 8 | 0 | 1 | 0 | Invalid |

## Transaction Propagation

Cycle 1:
The first valid input transaction is accepted.

Cycle 2:
The first transaction reaches Stage 1.
The subtraction result is 46.

Cycle 3:
The first transaction reaches Stage 2.
The multiplication result is 138.
The second input transaction is accepted.

Cycle 4:
The second transaction reaches Stage 1.

Cycle 5:
The second transaction produces a valid
output of 138.

The same sequence repeats for subsequent
valid input transactions.

## Theoretical Timing Diagram

Cycle       1  2  3  4  5  6  7  8

valid_in    1  0  1  0  1  0  1  0

valid_s1    0  1  0  1  0  1  0  1

valid_out   0  0  1  0  1  0  1  0

## Performance Characteristics

Pipeline latency: Two clock cycles.

Input acceptance rate: One valid transaction
every two clock cycles.

Steady-state valid output rate: One valid
transaction every two clock cycles.

The throughput is limited by the assigned
alternate-cycle valid-control condition.

## Actual Simulation Evidence

![Waveform](../screenshots/02_Simulation_Waveform.png)

The cycle table represents theoretical timing
relative to the first accepted transaction,
rather than absolute Makerchip cycle numbers.
