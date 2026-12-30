\m5_TLV_version 1d: tl-x.org
\SV
   m5_makerchip_module
\TLV
   |pipe
      @0
         $a[3:0] = *cyc_cnt[3:0];
         $b[3:0] = *cyc_cnt[0] ? 4'd0 : 4'd10;

      @1
         $sum[4:0] = $a + $b;
         $overflow = $sum[4];
         $div_zero = ($b == 4'd0);

      @2
         $error = $overflow | $div_zero;
         $quot[3:0] = $div_zero ? 4'd0 : $a / $b;

   *passed = *cyc_cnt > 15;
   *failed = 1'b0;
\SV
   endmodule
