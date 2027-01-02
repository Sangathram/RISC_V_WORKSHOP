# Day 3 — Sequential Logic

[Back to Day 3](../README.md)

This section introduces stateful digital design in TL-Verilog. The up/down counter uses reset, direction control and previous-cycle feedback; the D flip-flop introduces one-cycle data storage, the accumulator adds a constant input to its previous sum, and the sequential calculator feeds back the preceding result.

## Practicals

| No. | Topic | Source | Truth/state table | Simulation evidence |
| --- | --- | --- | --- | --- |
| 08 | Up/Down Counter | [TLV](programs/08_Up_Down_Counter.tlv) | [PNG](screenshots/truth_table/08_Up_Down_Counter_Truth_Table.png) · [TXT](screenshots/truth_table/08_Up_Down_Counter_Truth_Table.txt) | [Diagram](screenshots/diagrams/08_Up_Down_Counter_Diagram.png) · [Waveform](screenshots/waveforms/08_Up_Down_Counter_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0MDc66) |
| 09 | D Flip-Flop | [TLV](programs/09_D_Flip_Flop.tlv) | [PNG](screenshots/truth_table/09_D_Flip_Flop_Truth_Table.png) · [TXT](screenshots/truth_table/09_D_Flip_Flop_Truth_Table.txt) | [Diagram](screenshots/diagrams/09_D_Flip_Flop_Diagram.png) · [Waveform](screenshots/waveforms/09_D_Flip_Flop_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0Olc2Z) |
| 10 | Accumulator | [TLV](programs/10_Accumulator.tlv) | [PNG](screenshots/truth_table/10_Accumulator_Truth_Table.png) · [TXT](screenshots/truth_table/10_Accumulator_Truth_Table.txt) | [Diagram](screenshots/diagrams/10_Accumulator_Diagram.png) · [Waveform](screenshots/waveforms/10_Accumulator_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0Pmc5o) |
| 11 | Sequential Calculator | [TLV](programs/11_Sequential_Calculator.tlv) | [PNG](screenshots/truth_table/11_Sequential_Calculator_Truth_Table.png) · [TXT](screenshots/truth_table/11_Sequential_Calculator_Truth_Table.txt) | [Diagram](screenshots/diagrams/11_Sequential_Calculator_Diagram.png) · [Waveform](screenshots/waveforms/11_Sequential_Calculator_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0QJcN9) |

## Folder structure

- [programs/](programs/) — TL-Verilog source code
- [makerchip_urls/](makerchip_urls/) — individual project shortcuts and URL list
- [screenshots/truth_table/](screenshots/truth_table/) — PNG and TXT truth/state tables
- [screenshots/diagrams/](screenshots/diagrams/) — Makerchip diagrams
- [screenshots/waveforms/](screenshots/waveforms/) — original Makerchip waveform captures
- [screenshots/source_code/](screenshots/source_code/) and [screenshots/simulation_logs/](screenshots/simulation_logs/) — reserved for additional actual captures
- [Learning notes](notes/Sequential_Logic_Notes.md)
- [Simulation results and observations](results/Sequential_Logic_Results.md)

All four sequential practicals have the original program, truth/state table, supplied diagram and waveform, and saved project URL. The captures support a visual check, not an exhaustive automated PASS result. The examples retain the M5 Makerchip header.
