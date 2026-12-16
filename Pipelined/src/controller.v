`include "defines.v"

module controller (
    input                         hazard_detected,
    input  [3:0]                  opCode,
    output reg                    branchEn,
    output reg [`EXE_CMD_LEN-1:0] EXE_CMD,
    output reg [1:0]              Branch_command,
    output reg                    Is_Imm,
    output reg                    ST_or_BNE,
    output reg                    WB_EN,
    output reg                    MEM_R_EN,
    output reg                    MEM_W_EN
);

  always @(*) begin
    branchEn       = 1'b0;
    EXE_CMD        = `EXE_NOP;
    Branch_command = `COND_NONE;
    Is_Imm         = 1'b0;
    ST_or_BNE      = 1'b0;
    WB_EN          = 1'b0;
    MEM_R_EN       = 1'b0;
    MEM_W_EN       = 1'b0;

    if (!hazard_detected) begin
      casez (opCode)
        4'b000?: begin
          EXE_CMD  = `EXE_MOV;
          WB_EN    = 1'b1;
          MEM_R_EN = 1'b1;
          Is_Imm   = 1'b1;
        end

        4'b001?: begin
          EXE_CMD   = `EXE_NOP;
          MEM_W_EN  = 1'b1;
          ST_or_BNE = 1'b1;
          Is_Imm    = 1'b1;
        end

        4'b010?: begin
          EXE_CMD  = `EXE_ADD;
          WB_EN    = 1'b1;
          MEM_R_EN = 1'b1;
          Is_Imm   = 1'b1;
        end

        4'b011?: begin
          EXE_CMD  = `EXE_AND;
          WB_EN    = 1'b1;
          MEM_R_EN = 1'b1;
          Is_Imm   = 1'b1;
        end

        `OP_MVR: begin
          EXE_CMD = `EXE_MOV;
          WB_EN   = 1'b1;
        end

        `OP_ADR: begin
          EXE_CMD = `EXE_ADD;
          WB_EN   = 1'b1;
        end

        `OP_ANR: begin
          EXE_CMD = `EXE_AND;
          WB_EN   = 1'b1;
        end

        `OP_ORR: begin
          EXE_CMD = `EXE_OR;
          WB_EN   = 1'b1;
        end

        4'b110?: begin
          branchEn = 1'b1;
          Is_Imm   = 1'b1;
          EXE_CMD  = `EXE_NOP;
        end

        4'b111?: begin
          EXE_CMD = `EXE_MOV;
          WB_EN   = 1'b0;
          Is_Imm  = 1'b1;
        end

        default: begin
          {branchEn, EXE_CMD, Branch_command, Is_Imm, ST_or_BNE, WB_EN, MEM_R_EN, MEM_W_EN} = 0;
        end
      endcase
    end
  end

endmodule