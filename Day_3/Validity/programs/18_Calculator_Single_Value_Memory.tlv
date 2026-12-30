\m5_TLV_version 1d: tl-x.org
\SV
   m5_makerchip_module
\TLV
   |calc
      @0
         $reset = *reset;
         $valid = !$reset && *cyc_cnt[0];
         $op[2:0] = *cyc_cnt[3:1];
         $val2[31:0] = 32'd2;

      @1
         $val1[31:0] = >>2$out;

         $sum[31:0] = $val1 + $val2;
         $diff[31:0] = $val1 - $val2;
         $prod[31:0] = $val1 * $val2;
         $quot[31:0] = $val1 / $val2;

      @2
         $valid_out = $valid;

         $mem[31:0] = $reset ? 32'd0 :
                      ($valid && $op == 3'b100) ?
                      $val1 : >>2$mem;

         $result[31:0] = ($op == 3'b000) ? $sum :
                         ($op == 3'b001) ? $diff :
                         ($op == 3'b010) ? $prod :
                         ($op == 3'b011) ? $quot :
                         ($op == 3'b101) ? $sum :
                         ($op == 3'b110) ? $mem :
                                         $val1;

         $out[31:0] = $reset ? 32'd10 :
                      $valid ? $result : >>2$out;

   *passed = *cyc_cnt > 31;
   *failed = 1'b0;
\SV
   endmodule
