# Day 3 — Digital Logic with TL-Verilog

Day 3 is organized into combinational, sequential, pipelined and validity-based logic. All eighteen practicals in this Day 3 plan have a TL-Verilog source, PNG/TXT truth or state table, supplied Makerchip diagram, waveform and project URL.

**Combined workshop report:** [PDF](../Documentation/RISC_V_Workshop_Report.pdf) · [Editable Markdown technical report](../Documentation/RISC_V_Workshop_Report.md).

## Sections

| Section | Practicals | Documentation |
| --- | --- | --- |
| [Combinational Logic](Combinational_Logic/) | 01–07: Logic gates, vector addition, single-bit MUX, vector MUX, half adder, full adder, calculator | [Overview](Combinational_Logic/README.md) · [Makerchip URLs](Combinational_Logic/makerchip_urls/README.md) · [Notes](Combinational_Logic/notes/Combinational_Logic_Notes.md) · [Results](Combinational_Logic/results/Combinational_Logic_Results.md) |
| [Sequential Logic](Sequential_Logic/) | 08–11: Up/down counter, D flip-flop, accumulator, sequential calculator | [Overview](Sequential_Logic/README.md) · [Makerchip URLs](Sequential_Logic/makerchip_urls/README.md) · [Notes](Sequential_Logic/notes/Sequential_Logic_Notes.md) · [Results](Sequential_Logic/results/Sequential_Logic_Results.md) |
| [Pipelined Logic](Pipelined_Logic/) | 12–14: Pipelined arithmetic, error conditions, two-cycle calculator | [Overview](Pipelined_Logic/README.md) · [Makerchip URLs](Pipelined_Logic/makerchip_urls/README.md) · [Notes](Pipelined_Logic/notes/Pipelined_Logic_Notes.md) · [Results](Pipelined_Logic/results/Pipelined_Logic_Results.md) |
| [Validity](Validity/) | 15–18: Validity-based logic, total distance, two-cycle calculator with validity, single-value memory | [Overview](Validity/README.md) · [Makerchip URLs](Validity/makerchip_urls/README.md) · [Notes](Validity/notes/Validity_Notes.md) · [Results](Validity/results/Validity_Results.md) |

## All 18 practicals

| No. | Topic | Source | Truth/state table | Simulation evidence |
| --- | --- | --- | --- | --- |
| 01 | Logic Gates | [TLV](Combinational_Logic/programs/01_Logic_Gates.tlv) | [PNG](Combinational_Logic/screenshots/truth_table/01_Logic_Gates_Truth_Table.png) · [TXT](Combinational_Logic/screenshots/truth_table/01_Logic_Gates_Truth_Table.txt) | [Diagram](Combinational_Logic/screenshots/diagrams/01_Logic_Gates_Diagram.png) · [Waveform](Combinational_Logic/screenshots/waveforms/01_Logic_Gates_Waveform.png) (captures supplied) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0Aqcrk) |
| 02 | Vector Addition | [TLV](Combinational_Logic/programs/02_Vector_Addition.tlv) | [PNG](Combinational_Logic/screenshots/truth_table/02_Vector_Addition_Truth_Table.png) · [TXT](Combinational_Logic/screenshots/truth_table/02_Vector_Addition_Truth_Table.txt) | [Diagram](Combinational_Logic/screenshots/diagrams/02_Vector_Addition_Diagram.png) · [Waveform](Combinational_Logic/screenshots/waveforms/02_Vector_Addition_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0BocPw) |
| 03 | Single-Bit MUX | [TLV](Combinational_Logic/programs/03_Single_Bit_MUX.tlv) | [PNG](Combinational_Logic/screenshots/truth_table/03_Single_Bit_MUX_Truth_Table.png) · [TXT](Combinational_Logic/screenshots/truth_table/03_Single_Bit_MUX_Truth_Table.txt) | [Diagram](Combinational_Logic/screenshots/diagrams/03_Single_Bit_MUX_Diagram.png) · [Waveform](Combinational_Logic/screenshots/waveforms/03_Single_Bit_MUX_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0DNcj8) |
| 04 | Vector MUX | [TLV](Combinational_Logic/programs/04_Vector_MUX.tlv) | [PNG](Combinational_Logic/screenshots/truth_table/04_Vector_MUX_Truth_Table.png) · [TXT](Combinational_Logic/screenshots/truth_table/04_Vector_MUX_Truth_Table.txt) | [Diagram](Combinational_Logic/screenshots/diagrams/04_Vector_MUX_Diagram.png) · [Waveform](Combinational_Logic/screenshots/waveforms/04_Vector_MUX_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0EOc6J) |
| 05 | Half Adder | [TLV](Combinational_Logic/programs/05_Half_Adder.tlv) | [PNG](Combinational_Logic/screenshots/truth_table/05_Half_Adder_Truth_Table.png) · [TXT](Combinational_Logic/screenshots/truth_table/05_Half_Adder_Truth_Table.txt) | [Diagram](Combinational_Logic/screenshots/diagrams/05_Half_Adder_Diagram.png) · [Waveform](Combinational_Logic/screenshots/waveforms/05_Half_Adder_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0GncL1) |
| 06 | Full Adder | [TLV](Combinational_Logic/programs/06_Full_Adder.tlv) | [PNG](Combinational_Logic/screenshots/truth_table/06_Full_Adder_Truth_Table.png) · [TXT](Combinational_Logic/screenshots/truth_table/06_Full_Adder_Truth_Table.txt) | [Diagram](Combinational_Logic/screenshots/diagrams/06_Full_Adder_Diagram.png) · [Waveform](Combinational_Logic/screenshots/waveforms/06_Full_Adder_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0JDcQ8) |
| 07 | Combinational Calculator | [TLV](Combinational_Logic/programs/07_Combinational_Calculator.tlv) | [PNG](Combinational_Logic/screenshots/truth_table/07_Combinational_Calculator_Truth_Table.png) · [TXT](Combinational_Logic/screenshots/truth_table/07_Combinational_Calculator_Truth_Table.txt) | [Diagram](Combinational_Logic/screenshots/diagrams/07_Combinational_Calculator_Diagram.png) · [Waveform](Combinational_Logic/screenshots/waveforms/07_Combinational_Calculator_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0L6cYN) |
| 08 | Up/Down Counter | [TLV](Sequential_Logic/programs/08_Up_Down_Counter.tlv) | [PNG](Sequential_Logic/screenshots/truth_table/08_Up_Down_Counter_Truth_Table.png) · [TXT](Sequential_Logic/screenshots/truth_table/08_Up_Down_Counter_Truth_Table.txt) | [Diagram](Sequential_Logic/screenshots/diagrams/08_Up_Down_Counter_Diagram.png) · [Waveform](Sequential_Logic/screenshots/waveforms/08_Up_Down_Counter_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0MDc66) |
| 09 | D Flip-Flop | [TLV](Sequential_Logic/programs/09_D_Flip_Flop.tlv) | [PNG](Sequential_Logic/screenshots/truth_table/09_D_Flip_Flop_Truth_Table.png) · [TXT](Sequential_Logic/screenshots/truth_table/09_D_Flip_Flop_Truth_Table.txt) | [Diagram](Sequential_Logic/screenshots/diagrams/09_D_Flip_Flop_Diagram.png) · [Waveform](Sequential_Logic/screenshots/waveforms/09_D_Flip_Flop_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0Olc2Z) |
| 10 | Accumulator | [TLV](Sequential_Logic/programs/10_Accumulator.tlv) | [PNG](Sequential_Logic/screenshots/truth_table/10_Accumulator_Truth_Table.png) · [TXT](Sequential_Logic/screenshots/truth_table/10_Accumulator_Truth_Table.txt) | [Diagram](Sequential_Logic/screenshots/diagrams/10_Accumulator_Diagram.png) · [Waveform](Sequential_Logic/screenshots/waveforms/10_Accumulator_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0Pmc5o) |
| 11 | Sequential Calculator | [TLV](Sequential_Logic/programs/11_Sequential_Calculator.tlv) | [PNG](Sequential_Logic/screenshots/truth_table/11_Sequential_Calculator_Truth_Table.png) · [TXT](Sequential_Logic/screenshots/truth_table/11_Sequential_Calculator_Truth_Table.txt) | [Diagram](Sequential_Logic/screenshots/diagrams/11_Sequential_Calculator_Diagram.png) · [Waveform](Sequential_Logic/screenshots/waveforms/11_Sequential_Calculator_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0QJcN9) |
| 12 | Pipelined Arithmetic | [TLV](Pipelined_Logic/programs/12_Pipelined_Arithmetic.tlv) | [PNG](Pipelined_Logic/screenshots/truth_table/12_Pipelined_Arithmetic_Truth_Table.png) · [TXT](Pipelined_Logic/screenshots/truth_table/12_Pipelined_Arithmetic_Truth_Table.txt) | [Diagram](Pipelined_Logic/screenshots/diagrams/12_Pipelined_Arithmetic_Diagram.png) · [Waveform](Pipelined_Logic/screenshots/waveforms/12_Pipelined_Arithmetic_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0WOcy0) |
| 13 | Pipelined Error Conditions | [TLV](Pipelined_Logic/programs/13_Pipelined_Error_Conditions.tlv) | [PNG](Pipelined_Logic/screenshots/truth_table/13_Pipelined_Error_Conditions_Truth_Table.png) · [TXT](Pipelined_Logic/screenshots/truth_table/13_Pipelined_Error_Conditions_Truth_Table.txt) | [Diagram](Pipelined_Logic/screenshots/diagrams/13_Pipelined_Error_Conditions_Diagram.png) · [Waveform](Pipelined_Logic/screenshots/waveforms/13_Pipelined_Error_Conditions_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-024cEO) |
| 14 | Two-Cycle Calculator | [TLV](Pipelined_Logic/programs/14_Two_Cycle_Calculator.tlv) | [PNG](Pipelined_Logic/screenshots/truth_table/14_Two_Cycle_Calculator_Truth_Table.png) · [TXT](Pipelined_Logic/screenshots/truth_table/14_Two_Cycle_Calculator_Truth_Table.txt) | [Diagram](Pipelined_Logic/screenshots/diagrams/14_Two_Cycle_Calculator_Diagram.png) · [Waveform](Pipelined_Logic/screenshots/waveforms/14_Two_Cycle_Calculator_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-04mc7o) |
| 15 | Validity-Based Logic | [TLV](Validity/programs/15_Validity_Based_Logic.tlv) | [PNG](Validity/screenshots/truth_table/15_Validity_Based_Logic_Truth_Table.png) · [TXT](Validity/screenshots/truth_table/15_Validity_Based_Logic_Truth_Table.txt) | [Diagram](Validity/screenshots/diagrams/15_Validity_Based_Logic_Diagram.png) · [Waveform](Validity/screenshots/waveforms/15_Validity_Based_Logic_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0rZcDY) |
| 16 | Validity-Based Total Distance | [TLV](Validity/programs/16_Validity_Total_Distance.tlv) | [PNG](Validity/screenshots/truth_table/16_Validity_Total_Distance_Truth_Table.png) · [TXT](Validity/screenshots/truth_table/16_Validity_Total_Distance_Truth_Table.txt) | [Diagram](Validity/screenshots/diagrams/16_Validity_Total_Distance_Diagram.png) · [Waveform](Validity/screenshots/waveforms/16_Validity_Total_Distance_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0vqcy9) |
| 17 | Two-Cycle Calculator with Validity | [TLV](Validity/programs/17_Two_Cycle_Calculator_With_Validity.tlv) | [PNG](Validity/screenshots/truth_table/17_Two_Cycle_Calculator_With_Validity_Truth_Table.png) · [TXT](Validity/screenshots/truth_table/17_Two_Cycle_Calculator_With_Validity_Truth_Table.txt) | [Diagram](Validity/screenshots/diagrams/17_Two_Cycle_Calculator_With_Validity_Diagram.png) · [Waveform](Validity/screenshots/waveforms/17_Two_Cycle_Calculator_With_Validity_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0w9cR6) |
| 18 | Calculator with Single-Value Memory | [TLV](Validity/programs/18_Calculator_Single_Value_Memory.tlv) | [PNG](Validity/screenshots/truth_table/18_Calculator_Single_Value_Memory_Truth_Table.png) · [TXT](Validity/screenshots/truth_table/18_Calculator_Single_Value_Memory_Truth_Table.txt) | [Diagram](Validity/screenshots/diagrams/18_Calculator_Single_Value_Memory_Diagram.png) · [Waveform](Validity/screenshots/waveforms/18_Calculator_Single_Value_Memory_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0xqcQ3) |

Each section contains its own programs, project shortcuts, truth tables, diagrams, waveforms, notes and results. Source-code editor and simulation-log screenshots are reserved for future actual captures. The supplied waveforms support visual observations, not an exhaustive automated PASS result.

## Documentation summary

| Section | Programs | Makerchip shortcuts | Truth/state table files | Diagrams | Waveforms |
| --- | ---: | ---: | ---: | ---: | ---: |
| Combinational Logic | 7 | 7 | 14 | 7 | 7 |
| Sequential Logic | 4 | 4 | 8 | 4 | 4 |
| Pipelined Logic | 3 | 3 | 6 | 3 | 3 |
| Validity | 4 | 4 | 8 | 4 | 4 |
| **Total** | **18** | **18** | **36** | **18** | **18** |

## Learning outcomes

- Implement Boolean gates, vector arithmetic, multiplexers and adders.
- Design resettable counters, flip-flops, accumulators and sequential arithmetic.
- Partition arithmetic into pipeline stages and align operands and error flags.
- Use conditional validity, controlled state updates, two-cycle feedback, and memory storage and recall.
- Interpret Makerchip dataflow diagrams and hexadecimal waveforms and compare them with theoretical truth/state tables.

## Reproduce a practical

1. Open the topic's TL-Verilog program or supplied Makerchip project link.
2. Compile and simulate in Makerchip.
3. Inspect the diagram and waveform; align signals by their pipeline stages.
4. Compare with the theoretical truth/state table and section-specific simulation observations.

All 18 practicals in the agreed plan are documented. The diagrams and waveforms are supplied Makerchip captures; truth/state and calculation tables are theoretical. Saved project URLs are participant-supplied and their future accessibility depends on Makerchip. Separate source-editor and simulation-log captures were not collected; the demonstrations use cycle-count completion rather than independent exhaustive assertions.

## Wrap-up and next step

The bonus introduction to hierarchy explains nested design scopes and replicated structures. No additional practical was reported for the wrap-up. The 18 practicals are documented; completion of the course-platform closer is not independently verified. Day 4 is the next study topic.
