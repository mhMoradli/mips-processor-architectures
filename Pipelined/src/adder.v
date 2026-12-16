`include "defines.v"

module adder #(parameter LENGTH = `ADDR_LEN) (
    input  [LENGTH-1:0] in1, in2,
    output [LENGTH-1:0] out
);

  assign out = in1 + in2;
endmodule // adder