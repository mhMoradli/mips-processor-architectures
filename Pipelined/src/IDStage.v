`include "defines.v"

module IDStage (
    input clk, rst, hazard_detected_in,
    input [`WORD_LEN-1:0] instruction, reg1, reg2,
    input [`FLAGS_LEN-1:0] flags,
    input [`ADDR_LEN-1:0] mem_addr_in,
    output brTaken, MEM_R_EN, MEM_W_EN, WB_EN, is_imm_out, ST_or_BNE_out,
    output [1:0] branch_comm,
    output [`EXE_CMD_LEN-1:0] EXE_CMD,
    output [`REG_FILE_ADDR_LEN-1:0] src1, src2_reg_file, src2_forw,
    output [`WORD_LEN-1:0] val1, val2,
    output [`ADDR_LEN-1:0] branch_target
);

    wire CU2and, Cond2and;
    wire [1:0] CU2Cond;
    wire Is_Imm, ST_or_BNE;
    wire [`WORD_LEN-1:0] signExt2Mux;

    wire is_Acc_Inst = (instruction[7:6] == 2'b10);
    wire is_Mem_Inst = (instruction[7] == 1'b0);
    wire is_LDI      = (instruction[7:5] == 3'b111);
    wire is_JMP      = (instruction[7:5] == 3'b110);

    reg [4:0] DI;

    always @(posedge clk) begin
        if (rst)
            DI <= 5'b0;
        else if (is_LDI || is_JMP)
            DI <= instruction[4:0];
    end

    controller controller(
        .opCode(instruction[7:4]),
        .branchEn(CU2and),
        .EXE_CMD(EXE_CMD),
        .Branch_command(CU2Cond),
        .Is_Imm(Is_Imm),
        .ST_or_BNE(ST_or_BNE),
        .WB_EN(WB_EN),
        .MEM_R_EN(MEM_R_EN),
        .MEM_W_EN(MEM_W_EN),
        .hazard_detected(hazard_detected_in)
    );

    assign src1 = is_Acc_Inst ? instruction[3:2] :
                  is_Mem_Inst ? DI[4:3] :
                  2'b00;

    assign src2_reg_file = is_Acc_Inst ? instruction[1:0] :
                           ST_or_BNE ? DI[4:3] :
                           2'b00;

    assign src2_forw = src2_reg_file;

    mux #(.LENGTH(`WORD_LEN)) mux_val2 (
        .in1(reg2),
        .in2(signExt2Mux),
        .sel(Is_Imm),
        .out(val2)
    );

    signExtend signExtend(
        .in(instruction[4:0]),
        .out(signExt2Mux)
    );

    conditionChecker conditionChecker (
        .flags(flags),
        .cuBranchComm(CU2Cond),
        .brCond(Cond2and)
    );

    assign brTaken = CU2and && Cond2and;
    assign val1 = reg1;
    assign is_imm_out = Is_Imm;
    assign ST_or_BNE_out = ST_or_BNE;
    assign branch_comm = CU2Cond;
    assign branch_target = mem_addr_in;

endmodule