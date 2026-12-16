
`timescale 1ns/1ps
`include "defines.v"

module tb_dataMem;

    reg clk;
    reg rst;
    reg writeEn;
    reg readEn;
    reg [`ADDR_LEN-1:0] address;
    reg [`WORD_LEN-1:0] dataIn;

    wire [`WORD_LEN-1:0] dataOut;

    dataMem uut (
        .clk(clk),
        .rst(rst),
        .writeEn(writeEn),
        .readEn(readEn),
        .address(address),
        .dataIn(dataIn),
        .dataOut(dataOut)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        writeEn = 0;
        readEn = 0;
        address = {`ADDR_LEN{1'b0}};
        dataIn = 8'b0;
        #12;

        rst = 0;
        #10;

        address = 13'h0050;
        dataIn = 8'h07;
        writeEn = 1;
        readEn = 0;
        #10;

        address = 13'h0054;
        dataIn = 8'h0A;
        writeEn = 1;
        readEn = 0;
        #10;

        writeEn = 0;
        #10;

        address = 13'h0050;
        readEn = 1;
        #10;

        address = 13'h0054;
        readEn = 1;
        #10;

        address = 13'h0020;
        readEn = 1;
        #10;

        $finish;
    end

endmodule