module ALU(in1, in2, Cin, ALUCtl, out, zero, Cout);
    input [7:0] in1, in2;
    input [2:0] ALUCtl;
    input Cin;
    output reg [7:0] out;
    output zero;
    output Cout;
    
    reg carry;
    assign zero = (out == 8'h00);
    assign Cout = carry;
    
    always @(*) begin
        carry = 1'b0;
        out = 8'h00;
        
        case (ALUCtl)
            3'b000 : {carry, out} = in1 + in2;        // ADD
            3'b001 : {carry, out} = in1 + in2 + Cin;   // ADDC
            3'b010 : {carry, out} = in1 - in2;         // SUB
            3'b011 : {carry, out} = in1 - in2 - Cin;   // SUBC
            3'b100 : out = in1 & in2;                  // AND
            3'b101 : out = in1 | in2;                  // OR
            3'b110 : out = in1 ^ in2;                  // XOR
            default: out = 8'h00;
        endcase
    end
endmodule