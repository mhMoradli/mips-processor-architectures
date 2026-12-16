`include "defines.v"

module register #(parameter LENGTH = `WORD_LEN) (
    input clk, rst, writeEn,
    input [LENGTH-1:0] regIn,
    output reg [LENGTH-1:0] regOut
);

  always @ (posedge clk) begin
    if (rst) 
      regOut <= 0;
    else if (writeEn) 
      regOut <= regIn;
  end
endmodule // register