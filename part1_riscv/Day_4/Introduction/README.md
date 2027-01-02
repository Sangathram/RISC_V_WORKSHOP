# Introduction to Simple RISC-V Microarchitecture

## L1 — Microarchitecture

![Workshop CPU block diagram](screenshots/diagrams/L1_RISC_V_Block_Diagram.png)

The processor fetches instructions, decodes them, reads operands, executes the operation, accesses data memory when applicable and writes back the result. The program counter supports sequential and branch targets. The slide's +1 denotes instruction-word indexing; a byte-addressed PC advances by 4 for 32-bit instructions.

## L2–L3 — Starting point code

The [official MYTH starter code](https://github.com/stevehoover/RISC-V_MYTH_Workshop/blob/master/risc-v_shell.tlv) is the base for the Day 4 CPU. The following actual screenshots were supplied from a saved project with the instruction-memory macro enabled:

- [Starter reference slide](screenshots/source_code/L2_Starter_Code_Reference.png) (course slide, not source editor)
- [Makerchip dataflow diagram](screenshots/diagrams/00_Starter_Instruction_Memory_Diagram.png)
- [Makerchip waveform](screenshots/waveforms/00_Starter_Instruction_Memory_Waveform.png)
- [Saved Makerchip project](https://myth.makerchip.com/v244/ide/~0jRfMcX7/p-011ck3)
- [Reference starter TLV](programs/00_Starter_Instruction_Memory.tlv) — upstream template with the instruction-memory macro enabled, not a verified export of the user's editor.

The visible interface has instruction-memory read address, read enable and read data; these are not yet driven by a functional CPU instruction-fetch datapath. No full CPU PASS is claimed.

[Notes](notes/Introduction_Notes.md) · [Results](results/Introduction_Results.md) · [Makerchip links](makerchip_urls/README.md)
