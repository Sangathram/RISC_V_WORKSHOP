\m4_TLV_version 1d: tl-x.org
\SV
   m4_makerchip_module
\TLV
   $a = *cyc_cnt[1];
   $b = *cyc_cnt[0];

   $not_gate = ~$a;
   $and_gate = $a & $b;
   $or_gate = $a | $b;
   $xor_gate = $a ^ $b;
   $nand_gate = ~($a & $b);
   $nor_gate = ~($a | $b);
   $xnor_gate = ~($a ^ $b);

   *passed = *cyc_cnt > 7;
   *failed = 1'b0;
\SV
   endmodule
