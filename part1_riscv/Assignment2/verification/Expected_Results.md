# Expected Arithmetic Results

Student ID: 25EG504H03

Selected numerical ID: 50403

## Input Operands

A = 50
B = 4
C = 3
D = 12

## Assigned Operation

Y = (A - B) x C

## Stage 1

Difference = 50 - 4 = 46

Hexadecimal: 0x2E

## Stage 2

Y = 46 x 3 = 138

Hexadecimal: 0x8A

Binary: 10001010

## Expected Cycle-by-Cycle Behaviour

| Cycle | Valid In | Valid S1 | Valid Out | Meaningful Output |
|-------|----------|----------|-----------|-------------------|
| 1 | 1 | 0 | 0 | No |
| 2 | 0 | 1 | 0 | No |
| 3 | 1 | 0 | 1 | 138 |
| 4 | 0 | 1 | 0 | No |
| 5 | 1 | 0 | 1 | 138 |
| 6 | 0 | 1 | 0 | No |
| 7 | 1 | 0 | 1 | 138 |
| 8 | 0 | 1 | 0 | No |

Cycle 1 represents the first accepted input
after reset, not the absolute simulator cycle.

The expected latency is two clock cycles
from input preparation to output.
