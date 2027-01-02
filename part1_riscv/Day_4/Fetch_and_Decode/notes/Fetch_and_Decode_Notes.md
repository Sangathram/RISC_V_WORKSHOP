# Learning notes — Fetch and Decode

## Practical 01

- PC is 32-bit and byte-addressed; normal sequential advance is +4.
- The delayed reset initializes the PC to zero.
- Instruction memory contains eight 32-bit words; word index is PC[4:2] and read enable is restricted to the program address range.
- The fetched instruction is read at @1. Later decoding and branch control will use the instruction fields.
- Expected table is computed from the official starter assembly, not captured from a simulator.

## Practical 01 — Actual observation

The diagram shows PC feedback at @0, reset, and the @1 instruction-memory datapath. The supplied waveform shows sequential byte addresses, word index 0 through 7, and read enable deasserting outside the valid range. The instruction bus represents the transaction displaced into @1.

## Practical 02 — Instruction formats

- `instr[6:0]` is the seven-bit opcode.
- R (register-register) = 0x33; I (ALU immediate) = 0x13, with other I-format opcodes included; S = 0x23; B = 0x63; U = 0x37 or 0x17; J = 0x6F.
- The starter program contains R, I and B instructions; the other flags are implemented but cannot be exercised by this program alone.
- Gate type flags with the valid instruction-memory read enable. The expected table is theoretical until the next capture arrives.

### Practical 02 observation

The valid fetch window shows R-R-I-R-R-I-B-R and the other types stay low. The diagram includes all six format flags driven by opcode and read enable.

## Practical 03 — Immediate extraction

I-type uses bits [31:20]. S-type joins [31:25] with [11:7]. B-type reorders [31], [7], [30:25] and [11:8], appending a zero bit. U-type shifts the upper 20 bits left by 12; J-type reorders the encoded signed offset and appends a zero bit. I/S/B/J sign-extend to 32 bits. R-type has no immediate. The starter program exercises +10, +1, and -8 only; other forms are implemented but not exercised.

### Practical 03 observation

Actual source and type flags flow into immediate decoding. The waveform visibly shows +10 and +1 and asserts immediate validity during BLT; the branch value label is shortened at the captured zoom. The theoretically decoded offset is -8.

## Practical 04 — Instruction fields

The register fields are rs1 = instruction[19:15], rs2 = instruction[24:20], rd = instruction[11:7]. funct3 is instruction[14:12]; R-format funct7 is instruction[31:25]. Format-specific validity distinguishes register fields from bits that encode immediates. Invalid fields are shown as zero with their respective valid flag low. Semantic control and supported-operation detection are handled in the following lab.

### Practical 04 observation

The supplied waveform shows decoded source/destination registers and function code. Makerchip uses hex register indices: A=10, C=12, D=13, E=14. BLT has funct3=4 and no destination register. I-type does not have an rs2 operand in this program. R-format funct7 is zero for ADD.

## Practical 05 — Individual instructions

The starter program requires three operations: ADD (opcode 0x33, funct3 0, funct7 0), ADDI (opcode 0x13, funct3 0), and BLT (opcode 0x63, funct3 4). The individual decode flags combine the format classification and instruction fields; supported_instr is their OR. The flags are gated by instruction validity through the format flags. This deliberately implements a small subset suitable for the supplied program, not a full RV32I decoder.

### Practical 05 observation

The actual waveform shows the ADD, ADDI and BLT decode flags aligned with the instruction types. The actual diagram connects the three individual decode signals to supported_instr. With all five fetch/decode checkpoints documented, the next work is register-file reads and arithmetic/control.
