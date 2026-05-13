`timescale 1ns / 1ps
module ALU(fxn, a, b, x);
    input[5:0] a, b;
    input[2:0] fxn;
    output[5:0] x;
    
    //internal products
    wire[5:0] e2, e3, e5, e6, e7;
    wire[2:0] e4;
    
    //e0: a
    //e1:b
    
    //e2: -a
    bit6_2scomp b1 (.x(a), .out(e2));
    
    //e3: -b
    bit6_2scomp b2 (.x(b), .out(e3));
    
    //e4: a < b
    bit8gtoe comp1 (.ia({2'b00, a}), .ib({2'b00, b}), .out(e4));
    
    //e5: a xnor b 
    bit6xnor x1 (.x(a), .y(b), .out(e5));
    
    //e6: a + b
    bit6_ripple_adder ra1 (.x(a), .y(b), .sel(0), .v(), .c(), .s(e6));
    
    //e7: a - b
    bit6_ripple_adder ra2 (.x(a), .y(b), .sel(1), .v(), .c(), .s(e7));
    
    //8to1 mux on each bit
    mux8to1 m0 (.i0(a[0]), .i1(b[0]), .i2(e2[0]), .i3(e3[0]), 
                .i4(e4[0]), .i5(e5[0]), .i6(e6[0]), .i7(e7[0]), 
                .s0(fxn[0]), .s1(fxn[1]), .s2(fxn[2]), .o(x[0]));
                
    mux8to1 m1 (.i0(a[1]), .i1(b[1]), .i2(e2[1]), .i3(e3[1]), 
                .i4(1'b0), .i5(e5[1]), .i6(e6[1]), .i7(e7[1]), 
                .s0(fxn[0]), .s1(fxn[1]), .s2(fxn[2]), .o(x[1]));
                
    mux8to1 m2 (.i0(a[2]), .i1(b[2]), .i2(e2[2]), .i3(e3[2]), 
                .i4(1'b0), .i5(e5[2]), .i6(e6[2]), .i7(e7[2]), 
                .s0(fxn[0]), .s1(fxn[1]), .s2(fxn[2]), .o(x[2]));
                
    mux8to1 m3 (.i0(a[3]), .i1(b[3]), .i2(e2[3]), .i3(e3[3]), 
                .i4(1'b0), .i5(e5[3]), .i6(e6[3]), .i7(e7[3]), 
                .s0(fxn[0]), .s1(fxn[1]), .s2(fxn[2]), .o(x[3]));
                
    mux8to1 m4 (.i0(a[4]), .i1(b[4]), .i2(e2[4]), .i3(e3[4]), 
                .i4(1'b0), .i5(e5[4]), .i6(e6[4]), .i7(e7[4]), 
                .s0(fxn[0]), .s1(fxn[1]), .s2(fxn[2]), .o(x[4]));
                
    mux8to1 m5 (.i0(a[5]), .i1(b[5]), .i2(e2[5]), .i3(e3[5]), 
                .i4(1'b0), .i5(e5[5]), .i6(e6[5]), .i7(e7[5]), 
                .s0(fxn[0]), .s1(fxn[1]), .s2(fxn[2]), .o(x[5]));
endmodule
