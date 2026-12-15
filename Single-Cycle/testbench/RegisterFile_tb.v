`timescale 1ns/1ns
module RegisterFile_tb();
    reg reset, clk, RegWrite;
    reg [2:0] Read_register1, Read_register2, Write_register;
    reg [15:0] Write_data;
    wire [15:0] Read_data1, Read_data2;

    RegisterFile uut(
        .reset(reset), .clk(clk), .RegWrite(RegWrite), 
        .Read_register1(Read_register1), .Read_register2(Read_register2), 
        .Write_register(Write_register), .Write_data(Write_data), 
        .Read_data1(Read_data1), .Read_data2(Read_data2)
    );


    always #10 clk = ~clk;

    initial begin
        clk = 0; reset = 1; RegWrite = 0; 
        Read_register1 = 3'b000; Read_register2 = 3'b001; 
        Write_register = 3'b000; Write_data = 16'h0000;
        #25 reset = 0; 
    
        RegWrite = 1; Write_register = 3'b000; Write_data = 16'h0055; #20;
        RegWrite = 0; Read_register1 = 3'b000; Read_register2 = 3'b001; #20;
        
        $stop;
    end
endmodule
