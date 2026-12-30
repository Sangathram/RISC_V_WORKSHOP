# Day 3 — Digital Logic with TL-Verilog

This folder records the TL-Verilog exercises, Makerchip simulations, and verification evidence. Work is in progress; the existing source files and truth tables are retained.

## Folder structure

- `programs/` — TL-Verilog source code
- [`makerchip_urls/`](makerchip_urls/) — saved Makerchip project links and topic-wise URL index
- `screenshots/truth_table/` — existing truth tables (PNG and text)
- `screenshots/diagrams/` — circuit diagrams from Makerchip
- `screenshots/waveforms/` — simulation waveforms from Makerchip
- `screenshots/source_code/` — source editor screenshots
- `screenshots/simulation_logs/` — simulation log screenshots
- `results/` — verified results
- `notes/` — exercise notes

## Existing exercises

| No. | Topic | Source | Truth table | Simulation evidence |
| --- | --- | --- | --- | --- |
| 01 | Logic Gates | [TLV](programs/01_Logic_Gates.tlv) | [PNG](screenshots/truth_table/01_Logic_Gates_Truth_Table.png) · [TXT](screenshots/truth_table/01_Logic_Gates_Truth_Table.txt) | [Diagram](screenshots/diagrams/01_Logic_Gates_Diagram.png) · [Waveform](screenshots/waveforms/01_Logic_Gates_Waveform.png) (captures supplied) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0Aqcrk) |
| 02 | Vector Addition | [TLV](programs/02_Vector_Addition.tlv) | [PNG](screenshots/truth_table/02_Vector_Addition_Truth_Table.png) · [TXT](screenshots/truth_table/02_Vector_Addition_Truth_Table.txt) | [Diagram](screenshots/diagrams/02_Vector_Addition_Diagram.png) · [Waveform](screenshots/waveforms/02_Vector_Addition_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0BocPw) |
| 03 | Single-Bit MUX | [TLV](programs/03_Single_Bit_MUX.tlv) | [PNG](screenshots/truth_table/03_Single_Bit_MUX_Truth_Table.png) · [TXT](screenshots/truth_table/03_Single_Bit_MUX_Truth_Table.txt) | [Diagram](screenshots/diagrams/03_Single_Bit_MUX_Diagram.png) · [Waveform](screenshots/waveforms/03_Single_Bit_MUX_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0DNcj8) |
| 04 | Vector MUX | [TLV](programs/04_Vector_MUX.tlv) | [PNG](screenshots/truth_table/04_Vector_MUX_Truth_Table.png) · [TXT](screenshots/truth_table/04_Vector_MUX_Truth_Table.txt) | [Diagram](screenshots/diagrams/04_Vector_MUX_Diagram.png) · [Waveform](screenshots/waveforms/04_Vector_MUX_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0EOc6J) |
| 05 | Half Adder | [TLV](programs/05_Half_Adder.tlv) | [PNG](screenshots/truth_table/05_Half_Adder_Truth_Table.png) · [TXT](screenshots/truth_table/05_Half_Adder_Truth_Table.txt) | [Diagram](screenshots/diagrams/05_Half_Adder_Diagram.png) · [Waveform](screenshots/waveforms/05_Half_Adder_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0GncL1) |
| 06 | Full Adder | [TLV](programs/06_Full_Adder.tlv) | [PNG](screenshots/truth_table/06_Full_Adder_Truth_Table.png) · [TXT](screenshots/truth_table/06_Full_Adder_Truth_Table.txt) | [Diagram](screenshots/diagrams/06_Full_Adder_Diagram.png) · [Waveform](screenshots/waveforms/06_Full_Adder_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0JDcQ8) |
| 07 | Combinational Calculator | [TLV](programs/07_Combinational_Calculator.tlv) | [PNG](screenshots/truth_table/07_Combinational_Calculator_Truth_Table.png) · [TXT](screenshots/truth_table/07_Combinational_Calculator_Truth_Table.txt) | [Diagram](screenshots/diagrams/07_Combinational_Calculator_Diagram.png) · [Waveform](screenshots/waveforms/07_Combinational_Calculator_Waveform.png) · [Makerchip project](https://makerchip.com/v244/ide/~0n5fqclW/p-0L6cYN) |
| 08 | Up/Down Counter | [TLV](programs/08_Up_Down_Counter.tlv) | [PNG](screenshots/truth_table/08_Up_Down_Counter_Truth_Table.png) · [TXT](screenshots/truth_table/08_Up_Down_Counter_Truth_Table.txt) | Pending capture and verification |

## Makerchip project URLs

The [topic-wise URL list](makerchip_urls/makerchip_url.txt) records the saved simulation project for each exercise. Individual `.url` shortcut templates are present for all eight existing exercises. The first seven project URLs have been supplied; other `URL=` fields remain blank until their exact saved project URLs are confirmed.

## Evidence naming convention

For each topic, save actual Makerchip captures with matching numbering, for example:

- `screenshots/diagrams/01_Logic_Gates_Diagram.png`
- `screenshots/waveforms/01_Logic_Gates_Waveform.png`
- `screenshots/source_code/01_Logic_Gates_Source.png`
- `screenshots/simulation_logs/01_Logic_Gates_Log.png`

The remaining screenshot folders contain `.gitkeep` files until evidence is captured. Practicals 01–07 have supplied Makerchip diagrams and waveforms; formal PASS results are not claimed from screenshots alone. Capture only actual results for subsequent exercises.
