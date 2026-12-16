`timescale 1ns/1ps
module MIPS_Multi_Cycle_tb;

    reg clk;
    reg rst_n;

    MIPS_Multi_Cycle DUT (
        .clk(clk),
        .rst_n(rst_n)
    );

    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    initial begin
        rst_n = 0;  
        #20;
        rst_n = 1;  
    end

    initial begin
        $readmemh("program.hex", DUT.u_Instruction_Memory.mem);


        #1000;

        $display("Simulation finished");
        $finish;
    end


    initial begin
        $monitor(
            "Time=%0t | PC=%h | State=%0d | Instr=%h | ALUOut=%h | Flags(Z=%b, C=%b) | RegWrite=%b | WriteReg=%d | WriteData=%h | memread=%b | memwrite=%b | ALU_in1=%h | ALUin2=%h",
            $time,
            DUT.PC,
            DUT.u_Control_Unit.state,
            DUT.IR,
            DUT.ALUOut,
            DUT.Z_flag,
            DUT.C_flag,
            DUT.RegWrite,
            DUT.WriteReg,
            DUT.WriteRegData,
            DUT.MemRead,
            DUT.MemWrite,
            DUT.A,
            DUT.ALU_in2
        );
    end

endmodule