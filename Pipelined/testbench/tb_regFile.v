
`timescale 1ns/1ps
`include "defines.v"

module tb_regFile;

    reg clk;
    reg rst;
    reg writeEn;
    reg [`REG_FILE_ADDR_LEN-1:0] src1;
    reg [`REG_FILE_ADDR_LEN-1:0] src2;
    reg [`REG_FILE_ADDR_LEN-1:0] dest;
    reg [`WORD_LEN-1:0] writeVal;

    wire [`WORD_LEN-1:0] reg1;
    wire [`WORD_LEN-1:0] reg2;

    regFile uut (
        .clk(clk),
        .rst(rst),
        .writeEn(writeEn),
        .src1(src1),
        .src2(src2),
        .dest(dest),
        .writeVal(writeVal),
        .reg1(reg1),
        .reg2(reg2)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        writeEn = 0;
        src1 = 0;
        src2 = 0;
        dest = 0;
        writeVal = 8'b0;

        #12 rst = 0;

        dest = 3'd1;
        writeVal = 8'hAA;
        writeEn = 1;
        #10;

        dest = 3'd2;
        writeVal = 8'h55;
        writeEn = 1;
        #10;

        writeEn = 0;
        src1 = 3'd1;
        src2 = 3'd2;
        #10;

        src1 = 3'd0;
        src2 = 3'd1;
        #10;

        $finish;
    end

endmodule