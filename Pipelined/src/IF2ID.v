`include "defines.v"

module IF2ID (
    input clk, rst, flush, freeze, 
    input [`WORD_LEN-1:0] instructionIn, 
    input [`ADDR_LEN-1:0] PCIn,
    input [`ADDR_LEN-1:0] mem_addr_in,  

    output reg [`WORD_LEN-1:0] instruction,
    output reg [`ADDR_LEN-1:0] PC,
    output reg [`ADDR_LEN-1:0] mem_addr   
);

  always @ (posedge clk) begin
    if (rst) begin
      PC <= 0;
      instruction <= 0;
      mem_addr <= 0;
    end
    else begin
      if (~freeze) begin
        if (flush) begin
          instruction <= 8'hFF;
          PC <= 0;
          mem_addr <= 0; 
        end
        else begin
          instruction <= instructionIn;
          PC <= PCIn;
          mem_addr <= mem_addr_in; 
        end
      end
    end
  end
endmodule // IF2ID