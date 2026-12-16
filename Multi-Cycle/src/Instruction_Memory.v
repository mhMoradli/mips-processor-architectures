module Instruction_Memory(
    input       [11:0]  Address,
    output  [18:0]  Instruction
);


    reg [18:0] mem [0:4095];
    assign Instruction = mem[Address];

endmodule