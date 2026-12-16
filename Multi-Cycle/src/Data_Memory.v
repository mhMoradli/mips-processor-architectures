module Data_Memory(reset, clk, Address, Write_data, Read_data, MemRead, MemWrite);

	input reset, clk;
	input [7:0] Write_data;
    input [7:0] Address;
	input MemRead, MemWrite;
	output [7:0] Read_data;
	
	parameter RAM_SIZE = 256;
	
	reg [7:0] RAM_data[RAM_SIZE - 1: 0];
	assign Read_data = MemRead? RAM_data[Address]: 8'h00;
	
	integer i;
	always @(posedge reset or posedge clk)
		if (reset)
			for (i = 0; i < RAM_SIZE; i = i + 1)
				RAM_data[i] <= 8'h00;
		else if (MemWrite)
			RAM_data[Address] <= Write_data;
			
endmodule



