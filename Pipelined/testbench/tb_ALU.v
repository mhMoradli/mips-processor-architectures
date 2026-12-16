`timescale 1ns/1ps
`include "defines.v"

module tb_ALU;

    reg [`WORD_LEN-1:0] val1;
    reg [`WORD_LEN-1:0] val2;
    reg cin;
    reg [`EXE_CMD_LEN-1:0] EXE_CMD;

    wire [`WORD_LEN-1:0] aluOut;

    ALU uut (
        .val1(val1),
        .val2(val2),
        .cin(cin),
        .EXE_CMD(EXE_CMD),
        .aluOut(aluOut)
    );

    initial begin
        val1 = 8'h00;
        val2 = 8'h00;
        cin = 1'b0;
        EXE_CMD = {`EXE_CMD_LEN{1'b0}};
        #10;

        val1 = 8'h05;
        val2 = 8'h02;
        cin = 1'b0;
        EXE_CMD = `EXE_ADD;
        #10;

        val1 = 8'h05;
        val2 = 8'h02;
        cin = 1'b1;
        EXE_CMD = `EXE_ADD;
        #10;

        val1 = 8'hFF;
        val2 = 8'h01;
        cin = 1'b0;
        EXE_CMD = `EXE_ADD;
        #10;

        val1 = 8'hAA;
        val2 = 8'h55;
        cin = 1'b0;
        EXE_CMD = `EXE_AND;
        #10;

        val1 = 8'hA0;
        val2 = 8'h0F;
        cin = 1'b0;
        EXE_CMD = `EXE_OR;
        #10;

        val1 = 8'h5A;
        val2 = 8'h33;
        cin = 1'b0;
        EXE_CMD = `EXE_MOV;
        #10;

        $finish;
    end

endmodule