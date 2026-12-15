`timescale 1ns/1ns
module ALU_tb();
    reg [15:0] in1, in2;
    reg [2:0] ALUCtl;
    wire [15:0] out;
    wire zero;

    ALU uut(
        .in1(in1), .in2(in2), .ALUCtl(ALUCtl), 
        .out(out), .zero(zero)
    );

    initial begin
        in1 = 16'h000A; 
        in2 = 16'h0005; 
        
        ALUCtl = 3'b000; #20; 
        ALUCtl = 3'b001; #20; 
        ALUCtl = 3'b010; #20; 
        
        $stop;
    end
endmodule
