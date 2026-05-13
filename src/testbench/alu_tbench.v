`timescale 1ns / 1ps
module alu_tbench;
    reg[5:0] test_in0, test_in1;
    reg[2:0] test_fn;
    wire[5:0] test_out;
    
    ALU uut 
    (.a(test_in0), .b(test_in1), .fxn(test_fn), .x(test_out));
    
    initial
    begin
    //a
    test_in0 = 6'b100101;
    test_in1 = 6'b110011;
    test_fn = 3'b000;
    #200
    
    //b
    test_in0 = 6'b100101;
    test_in1 = 6'b110011;
    test_fn = 3'b001;
    #200
    
    //-a
    test_in0 = 6'b001100;
    test_in1 = 6'b110011;
    test_fn = 3'b010;
    #200
    
    //-b
    test_in0 = 6'b001100;
    test_in1 = 6'b110011;
    test_fn = 3'b011;
    #200  
    
    //a < b
    test_in0 = 6'b001111;
    test_in1 = 6'b111111;
    test_fn = 3'b100;
    #200
    
    //a xnor b
    test_in0 = 6'b110011;
    test_in1 = 6'b010001;
    test_fn = 3'b101;
    #200
    
    //a + b
    test_in0 = 6'b001100;
    test_in1 = 6'b011101;
    test_fn = 3'b110;
    #200
    
    //a - b
    test_in0 = 6'b001111;
    test_in1 = 6'b000011;
    test_fn = 3'b111;
    #200  
    $stop;
    end  
endmodule
