`timescale 1 ns/10 ps
module eq3
   (
    input  wire[1:0] c, d,			// a adn b are the two 2-bit numbers to compare
    output wire[2:0] o				// 3 bit output. MSB is high if c > d LSB if c < d
   );
   
   //check if equal using module from task 1
   eq2 is_equal (.a(c), .b(d), .aeqb(o[1]));

   //SOP expression from truth table
   assign o[2] = (~c[1]&d[1]) | (~c[1] & ~c[0] & d[0]) | (~c[0] & d[1] & d[0]);
   
   //if not gt or e then lt
   assign o[0] = ~o[2] & ~o[1];

endmodule