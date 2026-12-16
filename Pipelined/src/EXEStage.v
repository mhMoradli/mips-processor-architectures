`include "defines.v"

module EXEStage (
    clk,
    EXE_CMD,
    val1_sel, val2_sel, ST_val_sel,
    val1, val2, ALU_res_MEM, result_WB, ST_value_in,
    cin,
    ALUResult, ST_value_out,
    status_flags
);
  input clk;
  input [`FORW_SEL_LEN-1:0] val1_sel, val2_sel, ST_val_sel;
  input [`EXE_CMD_LEN-1:0] EXE_CMD;
  input [`WORD_LEN-1:0] val1, val2, ALU_res_MEM, result_WB, ST_value_in;
  input cin;

  output [`WORD_LEN-1:0] ALUResult, ST_value_out;
  output [`FLAGS_LEN-1:0] status_flags;

  wire [`WORD_LEN-1:0] ALU_val1, ALU_val2;

  mux_3input #(.LENGTH(`WORD_LEN)) mux_val1 (
    .in1(val1),
    .in2(ALU_res_MEM),
    .in3(result_WB),
    .sel(val1_sel),
    .out(ALU_val1)
  );

  mux_3input #(.LENGTH(`WORD_LEN)) mux_val2 (
    .in1(val2),
    .in2(ALU_res_MEM),
    .in3(result_WB),
    .sel(val2_sel),
    .out(ALU_val2)
  );

  mux_3input #(.LENGTH(`WORD_LEN)) mux_ST_value (
    .in1(ST_value_in),
    .in2(ALU_res_MEM),
    .in3(result_WB),
    .sel(ST_val_sel),
    .out(ST_value_out)
  );

  ALU ALU(
    .val1(ALU_val1),
    .val2(ALU_val2),
    .cin(cin),
    .EXE_CMD(EXE_CMD),
    .aluOut(ALUResult)
  );

  wire [8:0] add_full = {1'b0, ALU_val1} + {1'b0, ALU_val2} + cin;

  wire c_out = (EXE_CMD == `EXE_ADD) ? add_full[8] : cin;
  wire z_out = (ALUResult == 8'b0) ? 1'b1 : 1'b0;
  wire n_out = ALUResult[7];

  assign status_flags = {c_out, z_out, n_out};

endmodule