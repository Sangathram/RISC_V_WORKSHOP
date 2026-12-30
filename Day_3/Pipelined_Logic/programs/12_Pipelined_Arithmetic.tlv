\m5_TLV_version 1d: tl-x.org
\SV
   m5_makerchip_module
\TLV
   |pipe
      @0
         $a[7:0] = *cyc_cnt[7:0];
         $b[7:0] = 8'd5;
         $c[7:0] = 8'd3;

      @1
         $sum[8:0] = $a + $b;

      @2
         $result[15:0] = $sum * $c;

   *passed = *cyc_cnt > 15;
   *failed = 1'b0;
\SV
   endmodule
