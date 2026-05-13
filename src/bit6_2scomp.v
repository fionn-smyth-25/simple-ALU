`timescale 1ns / 1ps

module bit6_2scomp(x, out);
    input[5:0] x;
    output[5:0] out;
    
    wire[5:0] y;
    
    //invert each bit
    not n0 (y[0], x[0]);
    not n1 (y[1], x[1]);
    not n2 (y[2], x[2]);
    not n3 (y[3], x[3]);
    not n4 (y[4], x[4]);
    not n5 (y[5], x[5]);
    
    //add 1 to result
    bit6_ripple_adder bra1 (.x(y), .y(6'b000001), .sel(0), .v(), .c(), .s(out));
endmodule
