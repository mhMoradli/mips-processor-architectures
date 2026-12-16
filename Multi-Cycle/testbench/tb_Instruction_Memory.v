`timescale 1ns/1ps

module tb_Instruction_Memory;
    reg               clk;
    reg       [11:0]  Address;
    reg               IRWrite;
    wire      [18:0]  Instruction;

    Instruction_Memory uut(
        .clk(clk),
        .Address(Address),
        .IRWrite(IRWrite),
        .Instruction(Instruction)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        Address = 12'd0;
        IRWrite = 0;
        #12; 

        IRWrite = 1;
        Address = 12'd0; #10; 
        Address = 12'd1; #10; 
        Address = 12'd2; #10; 


        IRWrite = 0;
        Address = 12'd3; #10; 
        Address = 12'd4; #10;

        $stop;
    end
endmodule