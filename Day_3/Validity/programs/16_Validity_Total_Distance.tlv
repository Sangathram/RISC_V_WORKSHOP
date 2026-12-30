\m5_TLV_version 1d: tl-x.org
\SV
   m5_makerchip_module
\TLV
   |distance
      @0
         $reset = *reset;
         $valid = !$reset && *cyc_cnt[0];

         $speed[7:0] = 8'd4;
         $time[7:0] = 8'd2;

      @1
         $distance[15:0] = $speed * $time;

         $total[31:0] = $reset ? 32'd0 :
                        $valid ? (>>1$total + $distance) :
                                 >>1$total;

   *passed = *cyc_cnt > 15;
   *failed = 1'b0;
\SV
   endmodule
