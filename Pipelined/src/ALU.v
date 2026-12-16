`include "defines.v"

module ALU (val1, val2, cin, EXE_CMD, aluOut);
  input  [`WORD_LEN-1:0] val1, val2;
  input                  cin;
  input  [`EXE_CMD_LEN-1:0] EXE_CMD;
  output reg [`WORD_LEN-1:0] aluOut;

  always @(*) begin
    case (EXE_CMD)
      `EXE_ADD: aluOut = val1 + val2 + cin;
      `EXE_AND: aluOut = val1 & val2;
      `EXE_OR:  aluOut = val1 | val2;
      `EXE_MOV: aluOut = val1;
      default:  aluOut = 8'b0;
    endcase
  end
endmodule