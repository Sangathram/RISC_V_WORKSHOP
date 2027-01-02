\m5_TLV_version 1d: tl-x.org
\SV
   m5_makerchip_module
\TLV
   $reset = *reset;
   $d = *cyc_cnt[1];

   $q = $reset ? 1'b0 : >>1$d;

   *passed = *cyc_cnt > 11;
   *failed = 1'b0;
\SV
   endmodule
