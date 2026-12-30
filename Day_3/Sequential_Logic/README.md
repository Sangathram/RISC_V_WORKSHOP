# Day 3 — Sequential Logic

[Back to Day 3](../README.md)

This section introduces stateful digital design in TL-Verilog. The up/down counter uses reset, direction control and previous-cycle feedback.

## Practicals

| No. | Topic | Source | Truth/state table | Simulation evidence |
| --- | --- | --- | --- | --- |
| 08 | Up/Down Counter | [TLV](programs/08_Up_Down_Counter.tlv) | [PNG](screenshots/truth_table/08_Up_Down_Counter_Truth_Table.png) · [TXT](screenshots/truth_table/08_Up_Down_Counter_Truth_Table.txt) | [Diagram](screenshots/diagrams/08_Up_Down_Counter_Diagram.png) · [Waveform](screenshots/waveforms/08_Up_Down_Counter_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0MDc66) |

## Folder structure

- [programs/](programs/) — TL-Verilog source code
- [makerchip_urls/](makerchip_urls/) — individual project shortcuts and URL list
- [screenshots/truth_table/](screenshots/truth_table/) — PNG and TXT truth/state tables
- [screenshots/diagrams/](screenshots/diagrams/) — Makerchip diagrams
- [screenshots/waveforms/](screenshots/waveforms/) — original Makerchip waveform captures
- [screenshots/source_code/](screenshots/source_code/) and [screenshots/simulation_logs/](screenshots/simulation_logs/) — reserved for additional actual captures
- [Learning notes](notes/Sequential_Logic_Notes.md)
- [Simulation results and observations](results/Sequential_Logic_Results.md)

The counter practical has the original program, truth/state table, supplied diagram and waveform, and saved project URL. The captures support a visual check, not an exhaustive automated PASS result. The examples retain the M5 Makerchip header.
