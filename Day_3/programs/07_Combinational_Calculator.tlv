\m4_TLV_version 1d: tl-x.org
\SV
   m4_makerchip_module
\TLV
   $in1[31:0] = 32'd20;
   $in2[31:0] = 32'd5;
   $op[1:0] = *cyc_cnt[1:0];

   $sum[31:0] = $in1 + $in2;
   $diff[31:0] = $in1 - $in2;
   $prod[31:0] = $in1 * $in2;
   $quot[31:0] = ($in2 != 0) ? $in1 / $in2 : 32'd0;

   $out[31:0] = ($op == 2'b00) ? $sum :
                ($op == 2'b01) ? $diff :
                ($op == 2'b10) ? $prod :
                                $quot;

   *passed = *cyc_cnt > 7;
   *failed = 1'b0;
\SV
   endmodule
