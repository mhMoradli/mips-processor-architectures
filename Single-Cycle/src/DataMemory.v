
module DataMemory(reset, clk, Address, Write_data, Read_data, MemRead, MemWrite);
	input reset, clk;
	input [15:0] Write_data;
    input [11:0] Address;
	input MemRead, MemWrite;
	output [15:0] Read_data;
	
	parameter RAM_SIZE = 4096;
	
	reg [15:0] RAM_data[RAM_SIZE - 1: 0];
	assign Read_data = MemRead? RAM_data[Address]: 16'h0000;
	
	integer i;
	always @(posedge reset or posedge clk)
		if (reset)
			for (i = 0; i < RAM_SIZE; i = i + 1)
				RAM_data[i] <= 16'h0000;
		else if (MemWrite)
			RAM_data[Address] <= Write_data;
			
endmodule

