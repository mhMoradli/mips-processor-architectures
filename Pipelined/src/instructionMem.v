`include "defines.v"

module instructionMem (
    input                       rst,
    input   [`ADDR_LEN-1:0]     addr,
    output  [`WORD_LEN-1:0]     instruction,
    output  [`WORD_LEN-1:0]     instruction_byte2
);

    reg [`WORD_LEN-1:0] instMem [0:(1<<`ADDR_LEN)-1];

    initial begin
        $readmemh("program.hex", instMem);
    end

    assign instruction       = rst ? 8'h00 : instMem[addr];
    assign instruction_byte2 = rst ? 8'h00 : instMem[addr + 1'b1];

endmodule