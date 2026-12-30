\m5_TLV_version 1d: tl-x.org
\SV
   m5_makerchip_module
\TLV
   $reset = *reset;
   $val1[31:0] = >>1$out;
   $val2[31:0] = 32'd2;
   $op[1:0] = *cyc_cnt[1:0];

   $sum[31:0] = $val1 + $val2;
   $diff[31:0] = $val1 - $val2;
   $prod[31:0] = $val1 * $val2;
   $quot[31:0] = $val1 / $val2;

   $out[31:0] = $reset ? 32'd10 :
                 ($op == 2'b00) ? $sum :
                 ($op == 2'b01) ? $diff :
                 ($op == 2'b10) ? $prod :
                                 $quot;

   *passed = *cyc_cnt > 15;
   *failed = 1'b0;
\SV
   endmodule
