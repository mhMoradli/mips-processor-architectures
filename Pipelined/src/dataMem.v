`include "defines.v"

module dataMem (
    input                   clk,
    input                   rst,
    input                   writeEn,
    input                   readEn,
    input  [`ADDR_LEN-1:0]  address,
    input  [`WORD_LEN-1:0]  dataIn,
    output [`WORD_LEN-1:0]  dataOut
);

    reg [`WORD_LEN-1:0] dataMem [0:`DATA_MEM_SIZE-1];

    integer i;
    initial begin
        for (i = 0; i < `DATA_MEM_SIZE; i = i + 1)
            dataMem[i] = 8'h00;

        dataMem[13'h0020] = 8'hAA;
        dataMem[13'h0021] = 8'h55;
    end

    always @(posedge clk) begin
        if (writeEn)
            dataMem[address] <= dataIn;
    end

    assign dataOut = readEn ? dataMem[address] : 8'h00;

endmodule