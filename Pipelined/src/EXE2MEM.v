`include "defines.v"

module EXE2MEM (
    input clk, rst, 
    input WB_EN_IN, MEM_R_EN_IN, MEM_W_EN_IN, 
    input [`REG_FILE_ADDR_LEN-1:0] destIn,
    input [`WORD_LEN-1:0] ALUResIn, STValIn,
    input [`ADDR_LEN-1:0] PCIn, 
    input [`ADDR_LEN-1:0] mem_addr_in,

    output reg WB_EN, MEM_R_EN, MEM_W_EN,
    output reg [`REG_FILE_ADDR_LEN-1:0] dest,
    output reg [`WORD_LEN-1:0] ALURes, STVal,
    output reg [`ADDR_LEN-1:0] PC,
    output reg [`ADDR_LEN-1:0] mem_addr_out 
);

  always @ (posedge clk) begin
    if (rst) begin
      {WB_EN, MEM_R_EN, MEM_W_EN, PC, ALURes, STVal, dest, mem_addr_out} <= 0;
    end
    else begin
      WB_EN <= WB_EN_IN;
      MEM_R_EN <= MEM_R_EN_IN;
      MEM_W_EN <= MEM_W_EN_IN;
      PC <= PCIn;
      ALURes <= ALUResIn;
      STVal <= STValIn;
      dest <= destIn;
      mem_addr_out <= mem_addr_in; 
    end
  end
endmodule // EXE2MEM