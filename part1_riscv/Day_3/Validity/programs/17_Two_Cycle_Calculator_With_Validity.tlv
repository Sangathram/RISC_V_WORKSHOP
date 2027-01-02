\m5_TLV_version 1d: tl-x.org
\SV
   m5_makerchip_module
\TLV
   |calc
      @0
         $reset = *reset;
         $valid = !$reset && *cyc_cnt[0];
         $val2[31:0] = 32'd2;
         $op[1:0] = *cyc_cnt[2:1];

      @1
         $val1[31:0] = >>2$out;

         $sum[31:0] = $val1 + $val2;
         $diff[31:0] = $val1 - $val2;
         $prod[31:0] = $val1 * $val2;
         $quot[31:0] = $val1 / $val2;

      @2
         $valid_out = $valid;

         $result[31:0] = ($op == 2'b00) ? $sum :
                         ($op == 2'b01) ? $diff :
                         ($op == 2'b10) ? $prod :
                                         $quot;

         $out[31:0] = $reset ? 32'd10 :
                      $valid ? $result : >>2$out;

   *passed = *cyc_cnt > 20;
   *failed = 1'b0;
\SV
   endmodule
