`include "defines.v"

module signExtend (in, out);
  input [4:0] in; 
  output [`WORD_LEN-1:0] out;

  assign out = (in[4] == 1) ? {3'b111, in} : {3'b000, in};
endmodule