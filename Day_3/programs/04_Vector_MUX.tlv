\m4_TLV_version 1d: tl-x.org
\SV
   m4_makerchip_module
\TLV
   $in1[7:0] = 8'd40;
   $in2[7:0] = 8'd50;
   $sel = *cyc_cnt[0];

   $out[7:0] = $sel ? $in1 : $in2;

   *passed = *cyc_cnt > 7;
   *failed = 1'b0;
\SV
   endmodule
