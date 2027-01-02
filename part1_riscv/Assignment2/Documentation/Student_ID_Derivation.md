# Student ID Derivation

## Student Details

- Name: B. Sangathram
- Student ID: 25EG504H03
- Department: Electronics and Communication Engineering
- Institution: Anurag University
- Assignment: 2
- Design Language: TL-Verilog
- Simulation Platform: Makerchip

## Selection of Five-Digit Student ID

Original Student ID: 25EG504H03

After excluding all alphabetic characters:

2550403

As permitted by the faculty, the last five numerical
digits are selected in their original order.

Selected five-digit Student ID: 50403

## Digit Identification

d1 = 5
d2 = 0
d3 = 4
d4 = 0
d5 = 3

## Arithmetic Operand Derivation

| Operand | Calculation | Value |
|---------|-------------|-------|
| A | 10(5) + 0 | 50 |
| B | d3 | 4 |
| C | 10(0) + 3 | 3 |
| D | 5+0+4+0+3 | 12 |

## Arithmetic Operation

Last digit = 3

Assigned operation:

Y = (A - B) x C

## Pipeline Depth

Second-last digit = 0

Required pipeline depth: Two stages.

## Valid-Control Condition

First digit = 5

Accept input data on alternate clock cycles.

Valid sequence: 1, 0, 1, 0, 1, 0, ...

## Expected Arithmetic Result

Y = (A - B) x C

Y = (50 - 4) x 3

Y = 46 x 3

Y = 138

Decimal output: 138

Hexadecimal output: 0x8A

Binary output: 10001010

Operand D is derived as required but is not used
in the assigned arithmetic operation.
