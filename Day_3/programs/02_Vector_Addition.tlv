\m4_TLV_version 1d: tl-x.org
\SV
   m4_makerchip_module
\TLV
   $in1[3:0] = *cyc_cnt[3:0];
   $in2[3:0] = 4'd5;
   $out[4:0] = $in1 + $in2;

   *passed = *cyc_cnt > 15;
   *failed = 1'b0;
\SV
   endmodule
