`include "defines.v"

module MEMStage (
    input clk, rst, MEM_R_EN, MEM_W_EN,
    input [`WORD_LEN-1:0] ALU_res, ST_value,
    input [`ADDR_LEN-1:0] mem_addr,
    output [`WORD_LEN-1:0] dataMem_out
);

  dataMem dataMem (
    .clk(clk),
    .rst(rst),
    .writeEn(MEM_W_EN),
    .readEn(MEM_R_EN),
    .address(mem_addr),
    .dataIn(ST_value),
    .dataOut(dataMem_out)
  );

endmodule