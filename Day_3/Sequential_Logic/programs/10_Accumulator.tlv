\m5_TLV_version 1d: tl-x.org
\SV
   m5_makerchip_module
\TLV
   $reset = *reset;
   $in[3:0] = 4'd3;

   $sum[15:0] = $reset ? 16'd0 :
                >>1$sum + $in;

   *passed = *cyc_cnt > 15;
   *failed = 1'b0;
\SV
   endmodule
