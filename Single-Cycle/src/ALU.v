
module ALU(in1, in2, ALUCtl, out, zero);
	input [15:0] in1, in2;
	input [2:0] ALUCtl;
	output reg [15:0] out;
	output zero;
	
	assign zero = (out == 0);
	
	always @(*)
		case (ALUCtl)
			3'b000: out <= in1 + in2;
			3'b001: out <= in1 - in2;
			3'b010: out <= in1 & in2;
			3'b011: out <= in1 | in2;
            3'b100: out <= ~in1;
            3'b101: out <= in1;
            3'b110: out <= in2;
			default: out <= 16'h0000;
		endcase
	
endmodule