`timescale 1ns / 1ps
module mux2to1(i0, i1, s, o);
    input i0, i1, s;
    output o;
    
    wire e1, e2, e3;
    and g1 (e1, i0, e3);
    and g2 (e2, i1, s);
    not g3 (e3, s);
    or g4 (o, e1, e2);
endmodule
