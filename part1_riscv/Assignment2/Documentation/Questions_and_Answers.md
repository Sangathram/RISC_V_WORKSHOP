# Assignment 2 - Questions and Answers

## Q1. What is your original Student ID?

Answer:
25EG504H03.

## Q2. How did you select your five-digit Student ID?

Answer:
I excluded the alphabetic characters E, G and H
from my original Student ID.

The remaining numerical sequence is 2550403.

According to the faculty clarification, any five
numerical digits may be selected.

I selected the last five digits in their
original order, resulting in 50403.

## Q3. What are your arithmetic operands?

Answer:
A = 50
B = 4
C = 3
D = 12

## Q4. What is your assigned arithmetic operation?

Answer:
The last digit of 50403 is 3.

Therefore, the assigned operation is:

Y = (A - B) x C

## Q5. What is your required pipeline depth?

Answer:
The second-last digit is 0.

According to the assignment selection table,
the required pipeline depth is two stages.

## Q6. What is your valid-control condition?

Answer:
The first digit is 5.

Therefore, input transactions are accepted
on alternate clock cycles.

## Q7. What is the expected arithmetic result?

Answer:
Y = (50 - 4) x 3
Y = 46 x 3
Y = 138

## Q8. Why is operand D not used?

Answer:
The assigned arithmetic expression requires
only A, B and C. D is calculated and documented
according to the assignment requirements.

## Q9. What operation is performed in Stage 1?

Answer:
Subtraction.

Difference = A - B = 46.

## Q10. What operation is performed in Stage 2?

Answer:
Multiplication.

Y = Difference x C = 138.

## Q11. Why is operand C forwarded?

Answer:
Operand C must remain aligned with the
corresponding intermediate subtraction result.

## Q12. What is a pipeline?

Answer:
A pipeline divides a computation into multiple
processing stages separated by clocked storage.

## Q13. What is pipeline latency?

Answer:
The number of clock cycles required for a
transaction to travel from input to output.

The designed latency is two clock cycles.

## Q14. What is the valid signal?

Answer:
It identifies whether the data associated
with a pipeline stage is meaningful.

## Q15. Why must the valid signal propagate?

Answer:
It must remain aligned with its corresponding
data transaction throughout the pipeline.

## Q16. What happens when valid_out is zero?

Answer:
The numerical output may still be present,
but it must not be treated as a valid transaction.

## Q17. What is the hexadecimal output?

Answer:
0x8A, equivalent to decimal 138.

## Q18. What is the hexadecimal subtraction result?

Answer:
0x2E, equivalent to decimal 46.

## Q19. Why are appropriate signal widths required?

Answer:
Insufficient signal widths can cause truncation
or arithmetic overflow.

## Q20. Why is the output width 17 bits?

Answer:
The difference signal is 9 bits and the
multiplication operand is 8 bits.

A 17-bit output accommodates their unsigned
full-width multiplication result.

## Q21. What is TL-Verilog?

Answer:
Transaction-Level Verilog is a hardware
description language that supports transaction
timing, pipeline stages and signal alignment.

## Q22. What is Makerchip?

Answer:
Makerchip is an online hardware design and
simulation environment supporting TL-Verilog.

## Q23. What is the throughput of this design?

Answer:
One valid output every two clock cycles
during steady-state operation.

## Q24. Why did you partition the arithmetic
operations into two stages?

Answer:
The first stage performs subtraction and the
second performs multiplication, satisfying
the assigned pipeline depth.

This separates the combinational operations
and preserves data and valid alignment.

## Q25. Does the simulation match the manual result?

Answer:
Yes. The captured waveform shows the output
as hexadecimal 8A, equivalent to decimal 138.

The error signal is zero in the captured
waveform.
