`timescale 1ns/1ps

module tb_ALU;
    reg               clk;
    reg               ALUSrcA;
    reg       [1:0]   ALUSrcB;
    reg       [7:0]   A;
    reg       [7:0]   B;
    reg       [11:0]  PC;
    reg       [7:0]   SignImm;
    reg       [2:0]   ALUControl;
    reg               cin;

    wire      [11:0]  ALUResult;
    wire      [11:0]  ALUOut;
    wire              Zero;
    wire              Carry;

    ALU uut (
        .clk(clk),
        .ALUSrcA(ALUSrcA),
        .ALUSrcB(ALUSrcB),
        .A(A),
        .B(B),
        .PC(PC),
        .SignImm(SignImm),
        .ALUControl(ALUControl),
        .cin(cin),
        .ALUResult(ALUResult),
        .ALUOut(ALUOut),
        .Zero(Zero),
        .Carry(Carry)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        ALUSrcA = 0; ALUSrcB = 2'b01; PC = 12'h0FF; A = 0; B = 0; SignImm = 0; ALUControl = 3'b000; cin = 0; #10;
        
        ALUSrcA = 1; ALUSrcB = 2'b00; A = 8'h05; B = 8'h02; ALUControl = 3'b000; #10;
        ALUControl = 3'b010; #10;
        A = 8'hFF; B = 8'h01; ALUControl = 3'b000; #10;
        A = 8'h05; B = 8'h05; ALUControl = 3'b010; #10;
        A = 8'hAA; B = 8'h55; ALUControl = 3'b100; #10;
        
        $finish;
    end
endmodule