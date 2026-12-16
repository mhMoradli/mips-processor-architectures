`include "defines.v"

module hazard_detection(
    input [`REG_FILE_ADDR_LEN-1:0] src1_ID, src2_ID,
    input [`REG_FILE_ADDR_LEN-1:0] dest_EXE, dest_MEM,
    input [1:0]                    branch_comm,
    input                          forward_EN, WB_EN_EXE, WB_EN_MEM, is_imm, ST_or_BNE, MEM_R_EN_EXE,
    input                          WB_EN_ID,       
    input                          fetch_stall_in,
    input                          brTaken, 
    output                         pc_freeze,
    output                         if2id_freeze,
    output                         if2id_flush, 
    output                         id2exe_flush
);

    wire src1_is_valid = WB_EN_ID || ST_or_BNE;
    wire src2_is_valid = (~is_imm) || ST_or_BNE;

    wire exe_has_hazard = WB_EN_EXE && ((src1_is_valid && (src1_ID == dest_EXE)) || (src2_is_valid && (src2_ID == dest_EXE)));
    wire mem_has_hazard = WB_EN_MEM && ((src1_is_valid && (src1_ID == dest_MEM)) || (src2_is_valid && (src2_ID == dest_MEM)));

    wire hazard = (exe_has_hazard || mem_has_hazard);
    wire instr_is_branch = (branch_comm == `COND_C || branch_comm == `COND_Z || branch_comm == `COND_N);

    wire data_hazard = ~forward_EN ? hazard : ((instr_is_branch && hazard) || (MEM_R_EN_EXE && exe_has_hazard));

    assign pc_freeze    = data_hazard;
    assign if2id_freeze = data_hazard | fetch_stall_in;
    assign id2exe_flush = data_hazard | fetch_stall_in;
    assign if2id_flush  = brTaken; 

endmodule