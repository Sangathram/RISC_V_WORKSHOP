# Theoretical and Actual Waveform Analysis

## Objective

To verify arithmetic correctness and the
propagation of data and valid signals through
the two-stage TL-Verilog pipeline.

## Expected Arithmetic Output

Y = (50 - 4) x 3

Y = 138

## Actual Simulation Waveform

![Actual Waveform](../screenshots/02_Simulation_Waveform.png)

## Observed Signal Values

| Signal | Observed Hex | Decimal |
|--------|--------------|---------|
| A | 32 | 50 |
| B | 04 | 4 |
| C | 03 | 3 |
| D | 0C | 12 |
| Difference | 2E | 46 |
| C_forward | 03 | 3 |
| Y | 8A | 138 |
| Error | 00 | 0 |

## Reset Behaviour

Reset initializes the input valid-control logic.
Pipeline signals settle as reset propagates
through the stages.

The output must not be interpreted as a valid
transaction unless valid_out is asserted.

## Input Valid Signal

The valid_in signal alternates between logic 1
and logic 0 during normal operation.

This implements alternate-cycle acceptance.

## Stage 1 Valid Signal

The valid_s1 signal follows valid_in with
a one-clock-cycle pipeline delay during
normal operation.

## Output Valid Signal

The valid_out signal follows valid_s1 with
one additional clock-cycle delay.

The total input-to-output pipeline latency
is two clock cycles.

## Arithmetic Data Propagation

The input operands are constant throughout
the demonstrated simulation.

The subtraction result settles at 0x2E.

The multiplication result settles at 0x8A.

The output may retain the same numerical value
during invalid cycles because the datapath
continues to evaluate constant operands.

However, the output is meaningful only when
valid_out = 1.

## Error Verification

The error signal is zero in the captured
waveform, indicating that no arithmetic
mismatch is visible during valid transactions.

## Theoretical and Actual Correlation

The observed intermediate result of 46 and
final result of 138 agree with the manual
arithmetic calculations.

The waveform also demonstrates alternating
valid signals and pipeline propagation.

## Simulation Log Evidence

![Simulation Log](../screenshots/03_Simulation_Log.png)
