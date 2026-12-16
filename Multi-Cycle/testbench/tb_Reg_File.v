`timescale 1ns/1ps

module tb_Reg_File;
    reg               clk;
    reg               rst_n;
    reg       [18:0]  Instr;
    reg       [2:0]   WriteReg;
    reg       [7:0]   WriteRegData;
    reg               RegWrite;
    
    wire      [7:0]   RD1;
    wire      [7:0]   RD2;

    Reg_File uut (
        .clk            (clk),
        .rst_n          (rst_n),
        .A1             (Instr[10:8]),
        .A2             (Instr[7:5]),
        .A3             (WriteReg),
        .WD3            (WriteRegData),
        .RegWrite       (RegWrite),
        .RD1            (RD1),
        .RD2            (RD2)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0; 
        rst_n = 0; 
        RegWrite = 0;
        Instr = 19'b0; 
        WriteReg = 3'b0; 
        WriteRegData = 8'b0;
        
        #12 rst_n = 1; 

        WriteReg = 3'd1; 
        WriteRegData = 8'hAA; 
        RegWrite = 1; 
        #10;
        
        WriteReg = 3'd2; 
        WriteRegData = 8'h55; 
        RegWrite = 1; 
        #10;
        
        RegWrite = 0;

        Instr[10:8] = 3'd1; 
        Instr[7:5]  = 3'd2; 
        #10;
        
        Instr[10:8] = 3'd0; 
        Instr[7:5]  = 3'd1; 
        #10;
        
        $finish;
    end
endmodule