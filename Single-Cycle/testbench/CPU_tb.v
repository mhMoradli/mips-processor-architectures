module CPU_tb();
	
	reg reset;
	reg clk;
	
	CPU cpu1(reset, clk);
	
	initial begin
        $readmemh("program.hex", cpu1.instruction_memory1.mem);
        reset = 1;
        clk = 0;      
        #100 reset = 0;
        #2000 $stop;
	end
	
	always #50 clk = ~clk;
		
endmodule