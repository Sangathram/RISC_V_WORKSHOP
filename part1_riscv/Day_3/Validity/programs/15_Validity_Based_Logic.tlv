\m5_TLV_version 1d: tl-x.org
\SV
   m5_makerchip_module
\TLV
   |pipe
      @0
         $valid = !*reset && *cyc_cnt[0];
         $a[7:0] = *cyc_cnt[7:0];
         $b[7:0] = 8'd5;

      @1
         ?$valid
            $sum[8:0] = $a + $b;

   *passed = *cyc_cnt > 15;
   *failed = 1'b0;
\SV
   endmodule
