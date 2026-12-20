\m4_TLV_version 1d: tl-x.org
\SV
   m4_makerchip_module
\TLV
   $in1 = *cyc_cnt[0];
   $in2 = *cyc_cnt[1];
   $sel = *cyc_cnt[2];

   $out = $sel ? $in1 : $in2;

   *passed = *cyc_cnt > 7;
   *failed = 1'b0;
\SV
   endmodule
