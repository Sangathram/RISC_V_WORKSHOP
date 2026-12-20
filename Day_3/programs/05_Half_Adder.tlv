\m4_TLV_version 1d: tl-x.org
\SV
   m4_makerchip_module
\TLV
   $a = *cyc_cnt[1];
   $b = *cyc_cnt[0];

   $sum = $a ^ $b;
   $carry = $a & $b;

   *passed = *cyc_cnt > 7;
   *failed = 1'b0;
\SV
   endmodule
