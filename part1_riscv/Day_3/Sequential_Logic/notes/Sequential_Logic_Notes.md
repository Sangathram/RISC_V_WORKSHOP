# Day 3 — Sequential Logic Learning Notes

## Objective

Learn stateful design, reset, direction control and previous-cycle feedback using the TL-Verilog up/down counter, D flip-flop, accumulator and sequential calculator.

## Practical concepts

| Topic | Core concept | Logic / equation |
| --- | --- | --- |
| 08 Up/Down Counter | Sequential logic and feedback | reset → 0; up → previous count + 1; down → previous count - 1 (4-bit modulo 16) |
| 09 D Flip-Flop | Data storage and reset | Q(t) = 0 if reset(t) = 1; otherwise Q(t) = D(t-1) |
| 10 Accumulator | Running sum and state feedback | reset → 0; otherwise sum(t) = sum(t-1) + 3 (modulo 65536) |
| 11 Sequential Calculator | Stateful arithmetic and operation selection | reset → 10; otherwise apply the selected operation to previous out and 2 |

## TL-Verilog concepts

- `$signal` denotes a TL-Verilog signal. A range such as `[3:0]` specifies its width.
- `*cyc_cnt` supplies the simulation cycle count and is used to generate stimulus; `*reset` provides the testbench reset.
- `>>1$count` accesses the preceding cycle's count. The counter diagram's @1 feedback represents this time relationship.
- A multi-bit waveform may display hexadecimal values: 0xF = 15, 0x14 = 20, 0x19 = 25, 0x28 = 40, 0x32 = 50, and 0x64 = 100.
- Reset establishes known state; a 4-bit unsigned counter wraps from 15 to 0 when incrementing and from 0 to 15 when decrementing.

- `>>1$d` accesses the preceding cycle's input. When reset is inactive, the D flip-flop output follows this delayed input; active-high reset forces the output to zero.

- `>>1$sum` accesses the previous accumulated sum. With reset inactive the sum increases by the fixed input 3 every cycle, modulo 65536.

- The sequential calculator uses `>>1$out` for operand 1, a constant operand 2, and an opcode to select arithmetic. Reset initializes the feedback state to 10.

## Workflow

1. Open a topic's [TL-Verilog source](../programs/).
2. Load it in Makerchip using the recorded [topic project link](../makerchip_urls/README.md).
3. Compile and simulate; inspect the generated diagram and waveform.
4. Compare signal behavior with the [truth/state tables](../screenshots/truth_table/).
5. Record observations in the [simulation results](../results/Sequential_Logic_Results.md).

## Learning outcome

Understand how sequential feedback and reset create a stateful counter, including modulo-16 increment and decrement behavior, and understand one-cycle register storage, reset and accumulation.
