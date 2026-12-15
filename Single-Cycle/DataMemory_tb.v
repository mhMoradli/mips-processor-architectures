`timescale 1ns/1ns

module DataMemory_tb();
    reg reset, clk, MemRead, MemWrite;
    reg [11:0] Address;
    reg [15:0] Write_data;
    wire [15:0] Read_data;

    DataMemory uut(
        .reset(reset), .clk(clk), .Address(Address), 
        .Write_data(Write_data), .Read_data(Read_data), 
        .MemRead(MemRead), .MemWrite(MemWrite)
    );

    always #10 clk = ~clk;

    initial begin
        clk = 0; reset = 1; MemRead = 0; MemWrite = 0; Address = 12'd0; Write_data = 16'h0000;
        #25 reset = 0;
        MemWrite = 1; Address = 12'd5; Write_data = 16'hABCD; #20;
        MemWrite = 0; MemRead = 1; Address = 12'd5; #20;
        
        $stop;
    end
endmodule
