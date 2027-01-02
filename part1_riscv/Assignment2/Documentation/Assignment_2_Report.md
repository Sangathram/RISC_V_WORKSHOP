# Assignment 2
## Student-ID-Based Pipelined Arithmetic Using TL-Verilog

**Anurag University**

Department of Electronics and Communication Engineering

### Submitted By

- Name: B. Sangathram
- Student ID: 25EG504H03
- Selected Numerical ID: 50403
- Platform: Makerchip
- Design Language: TL-Verilog

---

## 1. Aim

To design and simulate a personalized two-stage
pipelined arithmetic circuit using TL-Verilog,
with arithmetic operands, pipeline depth and
valid-control logic derived from the Student ID.

## 2. Objectives

- Derive arithmetic operands from the Student ID.
- Implement the assigned arithmetic expression.
- Design a two-stage arithmetic pipeline.
- Implement alternate-cycle input acceptance.
- Maintain data and valid-signal alignment.
- Verify the design using Makerchip simulation.
- Compare theoretical and observed results.

## 3. Student ID Selection

Original Student ID: 25EG504H03

After excluding alphabets: 2550403

According to the faculty clarification, any five
numerical digits may be selected.

The last five digits were selected in their
original order.

Selected numerical Student ID: 50403

## 4. Operand Derivation

| Parameter | Derivation | Value |
|-----------|------------|-------|
| A | First two digits | 50 |
| B | Middle digit | 4 |
| C | Last two digits | 3 |
| D | Sum of all digits | 12 |

## 5. Design Specifications

| Parameter | Selection | Assigned Requirement |
|-----------|-----------|----------------------|
| Last digit | 3 | Y = (A-B) x C |
| Second-last digit | 0 | Two stages |
| First digit | 5 | Alternate cycles |

## 6. Manual Calculation

Y = (A - B) x C

Y = (50 - 4) x 3

Y = 46 x 3

Y = 138

Expected decimal output: 138

Expected hexadecimal output: 0x8A

Expected binary output: 10001010

## 7. Proposed Architecture

Input preparation is performed at @0.

Stage @1 performs subtraction and forwards
operand C and the corresponding valid signal.

Stage @2 performs multiplication and generates
the final output and output-valid signal.

![Pipeline Architecture](../screenshots/01_Pipeline_Architecture.png)

## 8. TL-Verilog Implementation

The implementation uses TL-Verilog pipeline
stage declarations to describe arithmetic
operations and signal alignment.

Complete source code:

[TL-Verilog Source](../source/pipelined_arithmetic.tlv)

![Source Code](../screenshots/04_TL_Verilog_Source.png)

## 9. Valid-Control Implementation

The valid_in signal alternates between 1 and 0
after reset.

The valid signal propagates through the
subtraction and multiplication stages.

An output transaction is meaningful only
when valid_out is asserted.

## 10. Signal Width Selection

| Signal | Width |
|--------|-------|
| A, B, C, D | 8 bits |
| Difference | 9 bits |
| C_forward | 8 bits |
| Y | 17 bits |
| Valid signals | 1 bit |

The selected widths are sufficient for the
assigned positive arithmetic operands.

## 11. Simulation Results

![Actual Waveform](../screenshots/02_Simulation_Waveform.png)

| Signal | Expected Decimal | Observed Hex |
|--------|------------------|--------------|
| A | 50 | 32 |
| B | 4 | 04 |
| C | 3 | 03 |
| D | 12 | 0C |
| Difference | 46 | 2E |
| Y | 138 | 8A |
| Error | 0 | 00 |

The captured waveform confirms that the
arithmetic result matches the expected value.

## 12. Cycle-by-Cycle Propagation

The following table describes theoretical
timing after reset, relative to the first
accepted input transaction.

| Cycle | Valid In | Valid S1 | Valid Out | Valid Result |
|-------|----------|----------|-----------|--------------|
| 1 | 1 | 0 | 0 | Invalid |
| 2 | 0 | 1 | 0 | Invalid |
| 3 | 1 | 0 | 1 | 138 |
| 4 | 0 | 1 | 0 | Invalid |
| 5 | 1 | 0 | 1 | 138 |
| 6 | 0 | 1 | 0 | Invalid |
| 7 | 1 | 0 | 1 | 138 |
| 8 | 0 | 1 | 0 | Invalid |

Pipeline latency: Two clock cycles.

Steady-state throughput: One valid output
every two clock cycles.

## 13. Waveform Correlation

The actual waveform shows the subtraction
result as 0x2E and the multiplication result
as 0x8A.

These values correspond to decimal 46 and 138.

The valid signals alternate during normal
operation and propagate through the stages.

Because the input operands are constant,
the arithmetic output can remain at 138
even during invalid cycles.

Only outputs associated with valid_out = 1
are considered meaningful transactions.

## 14. Pipeline Partitioning Justification

Subtraction and multiplication are placed
in separate arithmetic processing stages.

This satisfies the assigned pipeline depth
and separates the combinational operations.

Operand C and the valid signal are forwarded
to maintain transaction alignment.

Actual critical-path improvement would require
hardware synthesis and timing analysis.

## 15. Simulation Log

![Simulation Log](../screenshots/03_Simulation_Log.png)

## 16. Conclusion

A personalized two-stage pipelined arithmetic
design was developed using TL-Verilog and
simulated in Makerchip.

The observed arithmetic result of 138 agrees
with the manually calculated expected result.

The waveform demonstrates alternate-cycle
valid control and pipeline signal propagation.

## 17. Supporting Documentation

- [Student ID Derivation](Student_ID_Derivation.md)
- [Pipeline Architecture](Pipeline_Architecture.md)
- [Waveform Analysis](Waveform_Analysis.md)
- [Cycle-by-Cycle Analysis](Cycle_by_Cycle_Analysis.md)
- [Questions and Answers](Questions_and_Answers.md)
- [Expected Results](../verification/Expected_Results.md)
- [Simulation Results](../verification/Simulation_Results.md)

## 18. References

1. Assignment 2: Student-ID-Based Pipelined
   Arithmetic Using TL-Verilog, faculty handout.
2. Faculty clarification on five-digit ID selection.
3. Makerchip IDE: https://makerchip.com/
4. TL-Verilog: https://tl-x.org/


## Additional Makerchip Simulation Evidence

### 1. TL-Verilog Design and Pipeline Architecture

![Makerchip Design Architecture](../screenshots/05_Makerchip_Design_Architecture.png)

The Makerchip editor and architecture diagram
demonstrate the implementation of the two-stage
arithmetic pipeline.

- @0: Input initialization and valid generation.
- @1: Subtraction and operand forwarding.
- @2: Multiplication and output validation.

### 2. Arithmetic and Waveform Verification

![Makerchip Waveform Verification](../screenshots/06_Makerchip_Waveform_Verification.png)

The simulation waveform demonstrates the
intermediate subtraction result of 0x2E (46)
and final multiplication result of 0x8A (138).

The alternating valid signals demonstrate
transaction validity and pipeline propagation.

### 3. Internal Signal and Data Flow Analysis

![Makerchip Signal Analysis](../screenshots/07_Makerchip_Signal_Analysis.png)

The NAV-TLV view highlights the difference signal
and its corresponding waveform.

The subtraction output of 46 is forwarded
to the multiplication stage, producing the
expected result of 138.

The output is meaningful only when valid_out = 1.
