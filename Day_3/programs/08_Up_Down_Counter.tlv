\m4_TLV_version 1d: tl-x.org
\SV
   m4_makerchip_module
\TLV
   $reset = *reset;
   $up = ~*cyc_cnt[2];

   $count[3:0] = $reset ? 4'd0 :
                 $up ? (>>1$count + 4'd1) :
                       (>>1$count - 4'd1);

   *passed = *cyc_cnt > 15;
   *failed = 1'b0;
\SV
   endmodule
