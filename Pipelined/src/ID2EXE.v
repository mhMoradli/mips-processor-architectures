`include "defines.v"

module ID2EXE (
    input clk, rst, flush,
    input MEM_R_EN_IN, MEM_W_EN_IN, WB_EN_IN, brTaken_in,
    input [`EXE_CMD_LEN-1:0] EXE_CMD_IN,
    input [`REG_FILE_ADDR_LEN-1:0] destIn, src1_in, src2_in,
    input [`WORD_LEN-1:0] reg2In, val1In, val2In,
    input [`ADDR_LEN-1:0] PCIn,
    input [`ADDR_LEN-1:0] mem_addr_in,

    output reg MEM_R_EN, MEM_W_EN, WB_EN, brTaken_out,
    output reg [`EXE_CMD_LEN-1:0] EXE_CMD,
    output reg [`REG_FILE_ADDR_LEN-1:0] dest, src1_out, src2_out,
    output reg [`WORD_LEN-1:0] ST_value, val1, val2,
    output reg [`ADDR_LEN-1:0] PC,
    output reg [`ADDR_LEN-1:0] mem_addr_out
);

    reg branch_bubble_killer;

    always @(posedge clk) begin
        if (rst)
            branch_bubble_killer <= 1'b0;
        else
            branch_bubble_killer <= brTaken_in;
    end

    always @(posedge clk) begin
        if (rst || flush || branch_bubble_killer) begin
            MEM_R_EN <= 0;
            MEM_W_EN <= 0;
            WB_EN <= 0;
            EXE_CMD <= 0;
            dest <= 0;
            ST_value <= 0;
            val1 <= 0;
            val2 <= 0;
            PC <= 0;
            brTaken_out <= 0;
            src1_out <= 0;
            src2_out <= 0;
            mem_addr_out <= 0;
        end
        else begin
            MEM_R_EN <= MEM_R_EN_IN;
            MEM_W_EN <= MEM_W_EN_IN;
            WB_EN <= WB_EN_IN;
            EXE_CMD <= EXE_CMD_IN;
            dest <= destIn;
            ST_value <= reg2In;
            val1 <= val1In;
            val2 <= val2In;
            PC <= PCIn;
            brTaken_out <= brTaken_in;
            src1_out <= src1_in;
            src2_out <= src2_in;
            mem_addr_out <= mem_addr_in;
        end
    end

endmodule