`timescale 1 ns/10 ps

module bit8gtoe
   (
    input  wire[7:0] ia, ib,		// ia and ib are the two 8-bit numbers to compare
    output wire[2:0] out			// 3 bit output -> out[2]=LT, out[1]=EQ, out[0]=GT
   );
   
   // ia > ib | ia = ib | ia < ib |
   //    LT   |    EQ   |    GT   |
   //  out[2] |  out[1] |  out[0] |
   
   wire[2:0] gtoe1, gtoe2, gtoe3, gtoe4;
   
   //compare all 2-bit pairs
   eq3 check1 (.c(ia[7:6]), .d(ib[7:6]), .o(gtoe1));
   eq3 check2 (.c(ia[5:4]), .d(ib[5:4]), .o(gtoe2));
   eq3 check3 (.c(ia[3:2]), .d(ib[3:2]), .o(gtoe3));
   eq3 check4 (.c(ia[1:0]), .d(ib[1:0]), .o(gtoe4));
   
   //equal case
   //gtoe 1 = EQ and gtoe 2 = EQ and gtoe 3 = EQ and gtoe 4 = EQ
   assign out[1] = gtoe1[1] & gtoe2[1] & gtoe3[1] & gtoe4[1];
   
   //less than case
   //either: gtoe 1 = LT 
   //     or gtoe 1 = EQ and gtoe 2 = LT 
   //     or gtoe 1 = EQ and gtoe 2 = EQ and gtoe 3 = LT
   //     or gtoe 1 = EQ and gtoe 2 = EQ and gtoe 3 = EQ and gtoe 4 = LT
   assign out[2] =  gtoe1[2]
                 | (gtoe1[1] & gtoe2[2])
				 | (gtoe1[1] & gtoe2[1] & gtoe3[2])
				 | (gtoe1[1] & gtoe2[1] & gtoe3[1] & gtoe4[2]);
    
   //greater than case
   //either: gtoe 1 = GT 
   //     or gtoe 1 = EQ and gtoe 2 = GT 
   //     or gtoe 1 = EQ and gtoe 2 = EQ and gtoe 3 = GT
   //     or gtoe 1 = EQ and gtoe 2 = EQ and gtoe 3 = EQ and gtoe 4 = GT
  assign out[0] =  gtoe1[0]
			 | (gtoe1[1] & gtoe2[0])
			 | (gtoe1[1] & gtoe2[1] & gtoe3[0])
			 | (gtoe1[1] & gtoe2[1] & gtoe3[1] & gtoe4[0]);
   
endmodule