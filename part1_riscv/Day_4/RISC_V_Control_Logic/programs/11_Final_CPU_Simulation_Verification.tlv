\m4_TLV_version 1d: tl-x.org
\SV
   // This code can be found in: https://github.com/stevehoover/RISC-V_MYTH_Workshop
   
   m4_include_lib(['https://raw.githubusercontent.com/BalaDhinesh/RISC-V_MYTH_Workshop/master/tlv_lib/risc-v_shell_lib.tlv'])

\SV
   m4_makerchip_module   // (Expanded in Nav-TLV pane.)
\TLV

   // /====================\
   // | Sum 1 to 9 Program |
   // \====================/
   //
   // Program for MYTH Workshop to test RV32I
   // Add 1,2,3,...,9 (in that order).
   //
   // Regs:
   //  r10 (a0): In: 0, Out: final sum
   //  r12 (a2): 10
   //  r13 (a3): 1..10
   //  r14 (a4): Sum
   // 
   // External to function:
   m4_asm(ADD, r10, r0, r0)             // Initialize r10 (a0) to 0.
   // Function:
   m4_asm(ADD, r14, r10, r0)            // Initialize sum register a4 with 0x0
   m4_asm(ADDI, r12, r10, 1010)         // Store count of 10 in register a2.
   m4_asm(ADD, r13, r10, r0)            // Initialize intermediate sum register a3 with 0
   // Loop:
   m4_asm(ADD, r14, r13, r14)           // Incremental addition
   m4_asm(ADDI, r13, r13, 1)            // Increment intermediate register by 1
   m4_asm(BLT, r13, r12, 1111111111000) // If a3 is less than a2, branch to label named <loop>
   m4_asm(ADD, r10, r14, r0)            // Store final result to register a0 so that it can be read by main program
   
   // Optional:
   // m4_asm(JAL, r7, 00000000000000000000) // Done. Jump to itself (infinite loop). (Up to 20-bit signed immediate plus implicit 0 bit (unlike JALR) provides byte address; last immediate bit should also be 0)
   m4_define_hier(['M4_IMEM'], M4_NUM_INSTRS)

   |cpu
      @0
         $reset = *reset;



      @1
         // Keep PC and execution at the same stage. The next instruction
         // uses the previous transaction's completed branch decision.
         $pc[31:0] = ($reset || >>1$reset) ? 32'd0 :
                     >>1$branch_cond ? >>1$branch_target :
                     (>>1$pc >= 32'd32) ? 32'd32 :
                     >>1$pc + 32'd4;
         $program_done = !$reset && ($pc == 32'd32);
         // Eight 32-bit instructions in the supplied program.
         $imem_rd_en = !$reset && ($pc < 32'd32);
         $imem_rd_addr[2:0] = $pc[4:2];
         $instr[31:0] = $imem_rd_data;

         // Classify the 7-bit opcode of each valid fetched instruction.
         // RV32I R, I, S, B, U and J instruction formats.
         $opcode[6:0] = $instr[6:0];

         $is_r_instr = $imem_rd_en && ($opcode == 7'b0110011);
         $is_i_instr = $imem_rd_en && (($opcode == 7'b0010011) ||
                                       ($opcode == 7'b0000011) ||
                                       ($opcode == 7'b1100111) ||
                                       ($opcode == 7'b0001111) ||
                                       ($opcode == 7'b1110011));
         $is_s_instr = $imem_rd_en && ($opcode == 7'b0100011);
         $is_b_instr = $imem_rd_en && ($opcode == 7'b1100011);
         $is_u_instr = $imem_rd_en && (($opcode == 7'b0110111) ||
                                       ($opcode == 7'b0010111));
         $is_j_instr = $imem_rd_en && ($opcode == 7'b1101111);

         // Decode the immediate according to the instruction format.
         // Sign extension uses instruction bit 31; B/J offsets include bit 0 = 0.
         $imm_valid = $is_i_instr || $is_s_instr || $is_b_instr ||
                      $is_u_instr || $is_j_instr;

         $imm[31:0] = $is_i_instr ? {{21{$instr[31]}}, $instr[30:20]} :
                      $is_s_instr ? {{21{$instr[31]}}, $instr[30:25], $instr[11:7]} :
                      $is_b_instr ? {{20{$instr[31]}}, $instr[7], $instr[30:25], $instr[11:8], 1'b0} :
                      $is_u_instr ? {$instr[31:12], 12'b0} :
                      $is_j_instr ? {{12{$instr[31]}}, $instr[19:12], $instr[20], $instr[30:21], 1'b0} :
                      32'b0;

         // Instruction format field validity and decoded field values.
         // These flags describe the format; instruction semantics are decoded next.
         $rs1_valid = $is_r_instr || $is_i_instr || $is_s_instr || $is_b_instr;
         $rs2_valid = $is_r_instr || $is_s_instr || $is_b_instr;
         $rd_valid = $is_r_instr || $is_i_instr || $is_u_instr || $is_j_instr;
         $funct3_valid = $is_r_instr || $is_i_instr || $is_s_instr || $is_b_instr;
         $funct7_valid = $is_r_instr;

         $rs1[4:0] = $rs1_valid ? $instr[19:15] : 5'b0;
         $rs2[4:0] = $rs2_valid ? $instr[24:20] : 5'b0;
         $rd[4:0] = $rd_valid ? $instr[11:7] : 5'b0;
         $funct3[2:0] = $funct3_valid ? $instr[14:12] : 3'b0;
         $funct7[6:0] = $funct7_valid ? $instr[31:25] : 7'b0;

         // Decode the individual instructions used by the starter program.
         $is_add = $is_r_instr && ($funct3 == 3'b000) && ($funct7 == 7'b0000000);
         $is_addi = $is_i_instr && ($opcode == 7'b0010011) && ($funct3 == 3'b000);
         $is_blt = $is_b_instr && ($funct3 == 3'b100);

         // Supported three-instruction subset; not a full RV32I decoder.
         $supported_instr = $is_add || $is_addi || $is_blt;

         // Register file read port controls.
         $rf_rd_en1 = $supported_instr && $rs1_valid;
         $rf_rd_en2 = $supported_instr && $rs2_valid;
         $rf_rd_index1[4:0] = $rs1;
         $rf_rd_index2[4:0] = $rs2;

         // Read operands, zeroing an unused port.
         $src1_value[31:0] = $rf_rd_en1 ? $rf_rd_data1 : 32'b0;
         $src2_value[31:0] = $rf_rd_en2 ? $rf_rd_data2 : 32'b0;

         // ALU operand selection: ADD uses rs2, ADDI uses the immediate.
         $alu_op1[31:0] = $src1_value;
         $alu_op2[31:0] = $is_addi ? $imm : $src2_value;

         $result_valid = $is_add || $is_addi;
         $result[31:0] = $result_valid ? ($alu_op1 + $alu_op2) : 32'b0;

         // Signed BLT comparison: compare sign bits first, then magnitude
         // using the unsigned bit patterns when the sign bits are equal.
         $branch_less = ($src1_value[31] != $src2_value[31]) ?
                        $src1_value[31] : ($src1_value < $src2_value);
         $branch_cond = $is_blt && $branch_less;
         $branch_target[31:0] = $pc + $imm;

         // Register file write-back; arithmetic only, never x0.
         $rf_wr_en = !$reset && $result_valid && $rd_valid && ($rd != 5'd0);
         $rf_wr_index[4:0] = $rf_wr_en ? $rd : 5'd0;
         $rf_wr_data[31:0] = $rf_wr_en ? $result : 32'd0;

         // Practical 09: read-only views of the register array.
         $reg_x0[31:0] = /xreg[0]$value;
         $reg_x10[31:0] = /xreg[10]$value;
         $reg_x12[31:0] = /xreg[12]$value;
         $reg_x13[31:0] = /xreg[13]$value;
         $reg_x14[31:0] = /xreg[14]$value;

         // Practical 11: self-check the completed sample program.
         $check_instructions[7:0] = $reset ? 8'd0 :
            >>1$check_instructions + (($imem_rd_en && $supported_instr) ? 8'd1 : 8'd0);
         $check_branches[7:0] = $reset ? 8'd0 :
            >>1$check_branches + ($is_blt ? 8'd1 : 8'd0);
         $check_taken[7:0] = $reset ? 8'd0 :
            >>1$check_taken + ($branch_cond ? 8'd1 : 8'd0);

         $check_done = $program_done;
         $check_sum[31:0] = $reg_x10;

         $check_pass = $check_done &&
                       ($check_sum == 32'd45) &&
                       ($reg_x0 == 32'd0) &&
                       ($reg_x12 == 32'd10) &&
                       ($reg_x13 == 32'd10) &&
                       ($reg_x14 == 32'd45) &&
                       ($check_instructions == 8'd35) &&
                       ($check_branches == 8'd10) &&
                       ($check_taken == 8'd9);
         $check_fail = !$reset && (($check_done && !$check_pass) ||
                                   ((*cyc_cnt > 70) && !$check_pass));

         // Report real success/failure to the Makerchip testbench.
         *passed = $check_pass;
         *failed = $check_fail;

      // Note: Because of the magic we are using for visualisation, if visualisation is enabled below,
      //       be sure to avoid having unassigned signals (which you might be using for random inputs)
      //       other than those specifically expected in the labs. You'll get strange errors for these.

   
   
   // Macro instantiations for:
   //  o instruction memory
   //  o register file
   //  o data memory
   //  o CPU visualization
   |cpu
      m4+imem(@1)    // Args: (read stage)
      m4+rf(@1, @1)  // Args: (read stage, write stage) - if equal, no register bypass is required
      //m4+dmem(@4)    // Args: (read/write stage)

   //m4+cpu_viz(@4)    // For visualisation, argument should be at least equal to the last stage of CPU logic. @4 would work for all labs.
\SV
   endmodule
