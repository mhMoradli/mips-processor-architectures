
`timescale 1ns/1ps
`include "defines.v"

module tb_instructionMem;

    reg rst;
    reg [`ADDR_LEN-1:0] addr;

    wire [`WORD_LEN-1:0] instruction;
    wire [`WORD_LEN-1:0] instruction_byte2;

    instructionMem uut (
        .rst(rst),
        .addr(addr),
        .instruction(instruction),
        .instruction_byte2(instruction_byte2)
    );

    initial begin
        rst = 1'b1;
        addr = {`ADDR_LEN{1'b0}};
        #15;

        rst = 1'b0;
        #10;

        addr = 0; #10;
        addr = 1; #10;
        addr = 2; #10;
        addr = 3; #10;
        addr = 4; #10;

        rst = 1'b1;
        #10;
        rst = 1'b0;
        addr = 0; #10;

        $finish;
    end

endmodule
