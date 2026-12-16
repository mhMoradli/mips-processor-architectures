`include "defines.v"

module processor (
    input CLOCK_50,
    input rst,
    input forward_EN
);

    wire clock = CLOCK_50;

    wire [`ADDR_LEN-1:0] PC_IF, PC_ID, PC_EXE, PC_MEM;
    wire [`ADDR_LEN-1:0] mem_addr_IF, mem_addr_ID, mem_addr_EXE, mem_addr_MEM;

    wire [`WORD_LEN-1:0] inst_IF, inst_ID;
    wire [`WORD_LEN-1:0] reg1_ID, reg2_ID, ST_value_EXE, ST_value_EXE2MEM, ST_value_MEM;
    wire [`WORD_LEN-1:0] val1_ID, val1_EXE;
    wire [`WORD_LEN-1:0] val2_ID, val2_EXE;
    wire [`WORD_LEN-1:0] ALURes_EXE, ALURes_MEM, ALURes_WB;
    wire [`WORD_LEN-1:0] dataMem_out_MEM, dataMem_out_WB;
    wire [`WORD_LEN-1:0] WB_result;

    wire [`REG_FILE_ADDR_LEN-1:0] dest_EXE, dest_MEM, dest_WB;
    wire [`REG_FILE_ADDR_LEN-1:0] src1_ID, src2_regFile_ID, src2_forw_ID, src2_forw_EXE, src1_forw_EXE;

    wire [`EXE_CMD_LEN-1:0] EXE_CMD_ID, EXE_CMD_EXE;
    wire [`FORW_SEL_LEN-1:0] val1_sel, val2_sel, ST_val_sel;
    wire [1:0] branch_comm;
    wire Br_Taken_ID, IF_Flush, Br_Taken_EXE;
    wire MEM_R_EN_ID, MEM_R_EN_EXE, MEM_R_EN_MEM, MEM_R_EN_WB;
    wire MEM_W_EN_ID, MEM_W_EN_EXE, MEM_W_EN_MEM;
    wire WB_EN_ID, WB_EN_EXE, WB_EN_MEM, WB_EN_WB;
    wire is_imm, ST_or_BNE;
    wire [`ADDR_LEN-1:0] branch_target_ID;

    wire pc_freeze, if2id_freeze, id2exe_flush, fetch_stall;

    wire [`FLAGS_LEN-1:0] flags_EXE;

    regFile regFile(
        .clk(clock),
        .rst(rst),
        .src1(src1_ID),
        .src2(src2_regFile_ID),
        .dest(dest_WB),
        .writeVal(WB_result),
        .writeEn(WB_EN_WB),
        .reg1(reg1_ID),
        .reg2(reg2_ID)
    );

    hazard_detection hazard (
        .src1_ID(src1_ID),
        .src2_ID(src2_regFile_ID),
        .dest_EXE(dest_EXE),
        .dest_MEM(dest_MEM),
        .branch_comm(branch_comm),
        .WB_EN_ID(WB_EN_ID),
        .forward_EN(forward_EN),
        .WB_EN_EXE(WB_EN_EXE),
        .WB_EN_MEM(WB_EN_MEM),
        .is_imm(is_imm),
        .ST_or_BNE(ST_or_BNE),
        .MEM_R_EN_EXE(MEM_R_EN_EXE),
        .fetch_stall_in(fetch_stall),
        .pc_freeze(pc_freeze),
        .if2id_freeze(if2id_freeze),
        .id2exe_flush(id2exe_flush)
    );

    forwarding_EXE forwarding_EXE (
        .src1_EXE(src1_forw_EXE),
        .src2_EXE(src2_forw_EXE),
        .ST_src_EXE(dest_EXE),
        .dest_MEM(dest_MEM),
        .dest_WB(dest_WB),
        .WB_EN_MEM(WB_EN_MEM),
        .WB_EN_WB(WB_EN_WB),
        .src2_is_valid(~is_imm | ST_or_BNE),
        .val1_sel(val1_sel),
        .val2_sel(val2_sel),
        .ST_val_sel(ST_val_sel)
    );

    IFStage IFStage (
        .clk(clock),
        .rst(rst),
        .pc_freeze(pc_freeze),
        .brTaken(Br_Taken_ID),
        .brTarget(branch_target_ID),
        .instruction(inst_IF),
        .PC(PC_IF),
        .mem_addr_out(mem_addr_IF),
        .fetch_stall(fetch_stall)
    );

    IDStage IDStage (
        .clk(clock),
        .rst(rst),
        .hazard_detected_in(pc_freeze),
        .instruction(inst_ID),
        .reg1(reg1_ID),
        .reg2(reg2_ID),
        .flags(flags_EXE),
        .src1(src1_ID),
        .src2_reg_file(src2_regFile_ID),
        .src2_forw(src2_forw_ID),
        .val1(val1_ID),
        .val2(val2_ID),
        .brTaken(Br_Taken_ID),
        .EXE_CMD(EXE_CMD_ID),
        .MEM_R_EN(MEM_R_EN_ID),
        .MEM_W_EN(MEM_W_EN_ID),
        .WB_EN(WB_EN_ID),
        .is_imm_out(is_imm),
        .ST_or_BNE_out(ST_or_BNE),
        .branch_comm(branch_comm),
        .mem_addr_in(mem_addr_ID),
        .branch_target(branch_target_ID)
    );

    EXEStage EXEStage (
        .clk(clock),
        .EXE_CMD(EXE_CMD_EXE),
        .val1_sel(val1_sel),
        .val2_sel(val2_sel),
        .ST_val_sel(ST_val_sel),
        .val1(val1_EXE),
        .val2(val2_EXE),
        .ALU_res_MEM(ALURes_MEM),
        .result_WB(WB_result),
        .ST_value_in(ST_value_EXE),
        .cin(1'b0),
        .ALUResult(ALURes_EXE),
        .ST_value_out(ST_value_EXE2MEM),
        .status_flags(flags_EXE)
    );

    MEMStage MEMStage (
        .clk(clock),
        .rst(rst),
        .MEM_R_EN(MEM_R_EN_MEM),
        .MEM_W_EN(MEM_W_EN_MEM),
        .ALU_res(ALURes_MEM),
        .ST_value(ST_value_MEM),
        .mem_addr(mem_addr_MEM),
        .dataMem_out(dataMem_out_MEM)
    );

    WBStage WBStage (
        .MEM_R_EN(MEM_R_EN_WB),
        .memData(dataMem_out_WB),
        .aluRes(ALURes_WB),
        .WB_res(WB_result)
    );

    IF2ID IF2IDReg (
        .clk(clock),
        .rst(rst),
        .flush(IF_Flush),
        .freeze(if2id_freeze),
        .PCIn(PC_IF),
        .instructionIn(inst_IF),
        .mem_addr_in(mem_addr_IF),
        .PC(PC_ID),
        .instruction(inst_ID),
        .mem_addr(mem_addr_ID)
    );

    ID2EXE ID2EXEReg (
        .clk(clock),
        .rst(rst | id2exe_flush | Br_Taken_ID),
        .destIn(src1_ID),
        .src1_in(src1_ID),
        .src2_in(src2_forw_ID),
        .reg2In(reg2_ID),
        .val1In(val1_ID),
        .val2In(val2_ID),
        .flush(id2exe_flush),
        .PCIn(PC_ID),
        .EXE_CMD_IN(EXE_CMD_ID),
        .MEM_R_EN_IN(MEM_R_EN_ID),
        .MEM_W_EN_IN(MEM_W_EN_ID),
        .WB_EN_IN(WB_EN_ID),
        .brTaken_in(Br_Taken_ID),
        .mem_addr_in(mem_addr_ID),
        .src1_out(src1_forw_EXE),
        .src2_out(src2_forw_EXE),
        .dest(dest_EXE),
        .ST_value(ST_value_EXE),
        .val1(val1_EXE),
        .val2(val2_EXE),
        .PC(PC_EXE),
        .EXE_CMD(EXE_CMD_EXE),
        .MEM_R_EN(MEM_R_EN_EXE),
        .MEM_W_EN(MEM_W_EN_EXE),
        .WB_EN(WB_EN_EXE),
        .brTaken_out(Br_Taken_EXE),
        .mem_addr_out(mem_addr_EXE)
    );

    EXE2MEM EXE2MEMReg (
        .clk(clock),
        .rst(rst),
        .WB_EN_IN(WB_EN_EXE),
        .MEM_R_EN_IN(MEM_R_EN_EXE),
        .MEM_W_EN_IN(MEM_W_EN_EXE),
        .PCIn(PC_EXE),
        .ALUResIn(ALURes_EXE),
        .STValIn(ST_value_EXE2MEM),
        .destIn(dest_EXE),
        .mem_addr_in(mem_addr_EXE),
        .WB_EN(WB_EN_MEM),
        .MEM_R_EN(MEM_R_EN_MEM),
        .MEM_W_EN(MEM_W_EN_MEM),
        .PC(PC_MEM),
        .ALURes(ALURes_MEM),
        .STVal(ST_value_MEM),
        .dest(dest_MEM),
        .mem_addr_out(mem_addr_MEM)
    );

    MEM2WB MEM2WB(
        .clk(clock),
        .rst(rst),
        .WB_EN_IN(WB_EN_MEM),
        .MEM_R_EN_IN(MEM_R_EN_MEM),
        .ALUResIn(ALURes_MEM),
        .memReadValIn(dataMem_out_MEM),
        .destIn(dest_MEM),
        .WB_EN(WB_EN_WB),
        .MEM_R_EN(MEM_R_EN_WB),
        .ALURes(ALURes_WB),
        .memReadVal(dataMem_out_WB),
        .dest(dest_WB)
    );

    assign IF_Flush = Br_Taken_ID;

endmodule
