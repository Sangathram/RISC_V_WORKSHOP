# Two-Stage Pipelined Arithmetic Architecture

## Design Specifications

- Student ID: 25EG504H03
- Selected numerical ID: 50403
- Arithmetic operation: Y = (A - B) x C
- Pipeline depth: Two arithmetic stages
- Valid control: Alternate clock cycles
- Design language: TL-Verilog
- Simulation platform: Makerchip

## Architecture

Input Preparation (@0)
        |
        v
Stage 1 (@1): Subtraction
        |
        v
Stage 2 (@2): Multiplication
        |
        v
Output: Y = 138

## Input Preparation (@0)

The input operands are initialized as:

A = 50
B = 4
C = 3
D = 12

The valid_in signal alternates between logic 1
and logic 0 after reset.

## Stage 1 (@1)

The subtraction operation is performed.

Difference = A - B
Difference = 50 - 4 = 46

Operand C is forwarded to the next stage
along with the intermediate difference.

The valid_s1 signal identifies valid data
in the first arithmetic stage.

## Stage 2 (@2)

The multiplication operation is performed.

Y = Difference x C
Y = 46 x 3 = 138

The valid_out signal indicates whether
the corresponding output is meaningful.

## Pipeline Partitioning Justification

The subtraction and multiplication operations
are distributed across two arithmetic stages.

This avoids placing both arithmetic operations
in a single combinational processing stage.

The intermediate difference, operand C and
valid signal are aligned through the pipeline.

This partitioning can reduce the combinational
critical path compared with an unpipelined
implementation. Actual timing improvement
requires synthesis and timing analysis.

## Signal Widths

| Signal | Width | Purpose |
|--------|-------|---------|
| A | 8 bits | First operand |
| B | 8 bits | Second operand |
| C | 8 bits | Multiplication operand |
| D | 8 bits | Derived unused operand |
| Difference | 9 bits | Intermediate result |
| C_forward | 8 bits | Forwarded operand |
| Y | 17 bits | Multiplication output |
| Valid signals | 1 bit | Transaction validity |

Unsigned arithmetic is sufficient for the
assigned operands because A is greater than B.

## Actual Makerchip Architecture

![Pipeline Architecture](../screenshots/01_Pipeline_Architecture.png)
