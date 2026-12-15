`timescale 1ns/1ns

module InstructionMemory_tb();
    reg [11:0] Address;
    wire [15:0] Instruction;

    InstructionMemory uut(
        .Address(Address), .Instruction(Instruction)
    );

    initial begin
        $readmemh("program.hex", uut.mem);
        
        Address = 12'd0; #20;
        Address = 12'd1; #20;
        Address = 12'd2; #20;
        
        $stop;
    end
endmodule
