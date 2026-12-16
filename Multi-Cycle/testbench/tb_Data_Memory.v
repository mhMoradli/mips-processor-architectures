`timescale 1ns/1ps

module tb_Data_Memory;
    reg               clk;
    reg       [7:0]   A;
    reg       [7:0]   WD;
    reg               MemWrite;
    wire      [7:0]   Data;

    Data_Memory uut (
        .clk(clk),
        .A(A),
        .WD(WD),
        .MemWrite(MemWrite),
        .Data(Data)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        A = 0;
        WD = 0;
        MemWrite = 0;
        #10;

        A = 8'h50; WD = 8'h07; MemWrite = 1; #10;
        A = 8'h54; WD = 8'h0A; MemWrite = 1; #10;
        MemWrite = 0;
        
        A = 8'h50; #10;
        A = 8'h54; #10;
        
        $finish;
    end
endmodule
