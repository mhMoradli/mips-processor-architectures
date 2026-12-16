`include "defines.v"

module conditionChecker (flags, cuBranchComm, brCond);
  input  [`FLAGS_LEN-1:0] flags;
  input  [1:0] cuBranchComm;
  output reg brCond;

  wire C = flags[2];
  wire Z = flags[1];
  wire N = flags[0];

  always @(*) begin
    case (cuBranchComm)
      `COND_NONE: brCond = 1'b1;
      `COND_C:    brCond = C;
      `COND_Z:    brCond = Z;
      `COND_N:    brCond = N;
      default:    brCond = 1'b0;
    endcase
  end
endmodule