`timescale 1ns / 1ps

module mux8to1(i0, i1, i2, i3, i4, i5, i6, i7, s0, s1, s2, o);
    input i0, i1, i2, i3, i4, i5, i6, i7, s0, s1, s2;
    output o;
    
    //8to1 mux requires 7 2to1 mux
    wire e0, e1, e2, e3, e4, e5;
    
    //layer 1 (s0)
    mux2to1 m1 (.i0(i0), .i1(i1), .s(s0), .o(e0));
    mux2to1 m2 (.i0(i2), .i1(i3), .s(s0), .o(e1));
    mux2to1 m3 (.i0(i4), .i1(i5), .s(s0), .o(e2));
    mux2to1 m4 (.i0(i6), .i1(i7), .s(s0), .o(e3));
    
    //layer 2 (s1)
    mux2to1 m5 (.i0(e0), .i1(e1), .s(s1), .o(e4));
    mux2to1 m6 (.i0(e2), .i1(e3), .s(s1), .o(e5));
    
    //layer 3 (s2)
    mux2to1 m7 (.i0(e4), .i1(e5), .s(s2), .o(o));  
endmodule
