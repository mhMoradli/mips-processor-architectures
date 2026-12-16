`include "defines.v"

module IFStage (
    input                       clk, rst, brTaken, pc_freeze,
    input       [`ADDR_LEN-1:0] brTarget,    
    output      [`ADDR_LEN-1:0] PC,            
    output      [`WORD_LEN-1:0] instruction,   
    output      [`ADDR_LEN-1:0] mem_addr_out,  
    output                      fetch_stall    
);

    wire [`WORD_LEN-1:0] instruction_byte2;
    instructionMem instructions (
        .rst(rst),
        .addr(PC),
        .instruction(instruction),
        .instruction_byte2(instruction_byte2)
    );
  
    wire is_two_byte = (~instruction[7]) || (instruction[7:5] == 3'b110);

    wire [`ADDR_LEN-1:0] pc_increment = is_two_byte ? 13'd2 : 13'd1;

    wire [`ADDR_LEN-1:0] next_pc = brTaken ? brTarget : (PC + pc_increment);

    register #(.LENGTH(`ADDR_LEN)) PCReg (
        .clk(clk),
        .rst(rst),
        .writeEn(~pc_freeze),
        .regIn(next_pc),
        .regOut(PC)
    );

    assign mem_addr_out = {instruction[4:0], instruction_byte2}; 
    
    assign fetch_stall = 1'b0; 

endmodule