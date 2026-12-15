module InstructionMemory(Address, Instruction);
    input [11:0] Address;
    output [15:0] Instruction;

    reg [15:0] mem [0:4095];
    
    assign Instruction = mem[Address];
    
endmodule