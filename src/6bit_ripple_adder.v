`timescale 1ns / 1ps

module bit6_ripple_adder(x, y, sel, v, c, s);

    // inputs and outputs
    //x, y are our 6-bit inputs
    //sel = 0 -> y + x; sel = 1 -> y - x;
    //s is our 6-bit output
    //c = carry; v = overflow
    input[5:0] x, y;
    input sel;
    output[5:0] s;
    output v, c;
    
    //internal products
    //c1,...,c6 are internal ripple carry bits
    //g0,...,g1 are 2's complement of each bit of input x
    wire c1, c2, c3, c4, c5, c6;
    wire g0, g1, g2, g3, g4, g5;
    
    //xor each bit of x
    xor e1(g0, x[0], sel);
    xor e2(g1, x[1], sel);
    xor e3(g2, x[2], sel);
    xor e4(g3, x[3], sel);
    xor e5(g4, x[4], sel);
    xor e6(g5, x[5], sel);
    
    //ripple add
    FullAdder f0(g0, y[0], sel, s[0], c1);
    FullAdder f1(g1, y[1], c1, s[1], c2);
    FullAdder f2(g2, y[2], c2, s[2], c3);
    FullAdder f3(g3, y[3], c3, s[3], c4);
    FullAdder f4(g4, y[4], c4, s[4], c5);
    FullAdder f5(g5, y[5], c5, s[5], c6);
    
    //final xor for overflow
    xor e0(v, c5, c6);
    assign c = c6;
    
endmodule
