\m4_TLV_version 1d: tl-x.org
\SV
   m4_makerchip_module
\TLV
   // Assignment 2: Pipelined Arithmetic
   // Student: B. Sangathram
   // Student ID: 25EG504H03
   // Selected numerical ID: 50403
   // Operation: Y = (A - B) * C
   // Pipeline depth: 2 stages
   // Valid control: Alternate cycles
   // Expected result: 138

   |arithmetic
      @0
         // Input preparation and valid generation
         $reset = *reset;

         $a[7:0] = 8'd50;
         $b[7:0] = 8'd4;
         $c[7:0] = 8'd3;
         $d[7:0] = 8'd12;

         // Alternate-cycle input acceptance
         $valid_in = $reset ? 1'b0 :
                     !>>1$valid_in;

      @1
         // Stage 1: Subtraction
         $difference[8:0] = $reset ? 9'd0 :
                            ({1'b0, $a} - {1'b0, $b});

         $c_forward[7:0] = $c;
         $valid_s1 = !$reset && $valid_in;

      @2
         // Stage 2: Multiplication
         $y[16:0] = $reset ? 17'd0 :
                     ($difference * $c_forward);

         $valid_out = !$reset && $valid_s1;

         // Verify every valid arithmetic result
         $error = $valid_out && ($y != 17'd138);

         // Count verified output transactions
         $count[7:0] = $reset ? 8'd0 :
                       >>1$count + {7'd0, $valid_out};

         // Sticky failure flag
         $failed = $reset ? 1'b0 :
                   (>>1$failed || $error);

         *failed = $failed;
         *passed = ($count >= 8'd5) && !$failed;

\SV
   endmodule
