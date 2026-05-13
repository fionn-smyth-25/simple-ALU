`timescale 1ns / 1ps

module bit6xnor(x, y, out);
    input[5:0] x, y;
    output[5:0] out;
    
    //perform xnor on each pair of bits
    xnor x0 (out[0], x[0], y[0]);
    xnor x1 (out[1], x[1], y[1]);
    xnor x2 (out[2], x[2], y[2]);
    xnor x3 (out[3], x[3], y[3]);
    xnor x4 (out[4], x[4], y[4]);
    xnor x5 (out[5], x[5], y[5]);   
endmodule
