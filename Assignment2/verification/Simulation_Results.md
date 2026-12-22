# Actual Makerchip Simulation Results

## Student Details

- Name: B. Sangathram
- Student ID: 25EG504H03
- Selected Numerical ID: 50403
- Assignment: 2
- Platform: Makerchip
- Language: TL-Verilog

## Simulation Observations

| Signal | Expected Decimal | Observed Hex | Status |
|--------|------------------|--------------|--------|
| A | 50 | 32 | Correct |
| B | 4 | 04 | Correct |
| C | 3 | 03 | Correct |
| D | 12 | 0C | Correct |
| Difference | 46 | 2E | Correct |
| Y | 138 | 8A | Correct |
| Error | 0 | 00 | Correct |

## Pipeline Architecture

The design contains input preparation at @0,
subtraction at @1 and multiplication at @2.

## Valid Control

Input data is accepted on alternate cycles.
The valid signal propagates through both
arithmetic pipeline stages.

The output is meaningful only when valid_out = 1.

## Actual Architecture

![Architecture](../screenshots/01_Pipeline_Architecture.png)

## Actual Simulation Waveform

![Waveform](../screenshots/02_Simulation_Waveform.png)

## Conclusion

The observed arithmetic result is 0x8A,
which is equivalent to decimal 138.

The observed result matches the manually
calculated expected arithmetic result.

The error signal remains zero in the
captured waveform.

The final simulation termination status
must be confirmed separately from the LOG tab.
