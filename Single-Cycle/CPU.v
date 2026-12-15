
module CPU(reset, clk);
    input reset, clk;


    reg [11:0] PC; 
    wire [11:0] PC_next;

    always @(posedge reset or posedge clk) begin
        if (reset)
            PC <= 12'h000;
        else
            PC <= PC_next;
    end


    wire [15:0] Instruction;
    InstructionMemory instruction_memory1(
        .Address(PC), 
        .Instruction(Instruction)
    );


    wire RegWrite, RegDst, MemRead, MemWrite, MemtoReg, ALUSrc, Branch, Jump;
    Control control1(
        .Opcode(Instruction[15:12]), 
        .Funct(Instruction[8:0]),
        .RegWrite(RegWrite), 
        .RegDst(RegDst), 
        .MemRead(MemRead), 
        .MemWrite(MemWrite), 
        .MemtoReg(MemtoReg),
        .ALUSrc(ALUSrc), 
        .Branch(Branch), 
        .Jump(Jump)
    );


    wire [2:0] Write_register;
    assign Write_register = (RegDst == 1'b1) ? Instruction[11:9] : 3'b000;

    wire [15:0] R0_data;          
    wire [15:0] Ri_data;          
    wire [15:0] Write_back_data;  

    RegisterFile register_file1(
        .reset(reset), 
        .clk(clk), 
        .RegWrite(RegWrite), 
        .Read_register1(3'b000),             
        .Read_register2(Instruction[11:9]),  
        .Write_register(Write_register),
        .Write_data(Write_back_data), 
        .Read_data1(R0_data), 
        .Read_data2(Ri_data)
    );


    wire [2:0] ALUCtl;
    ALUControl alu_control1(
        .Opcode(Instruction[15:12]), 
        .Funct(Instruction[8:0]), 
        .ALUCtl(ALUCtl)
    );

    wire [15:0] ALU_in2;
    assign ALU_in2 = (ALUSrc == 1'b1) ? {4'b0000, Instruction[11:0]} : Ri_data;

    wire [15:0] ALU_out;
    wire Zero;
    ALU alu1(
        .in1(R0_data),    
        .in2(ALU_in2), 
        .ALUCtl(ALUCtl), 
        .out(ALU_out), 
        .zero(Zero)
    );


    wire [15:0] MemRead_data;
    DataMemory data_memory1(
        .reset(reset), 
        .clk(clk), 
        .Address(Instruction[11:0]),  
        .Write_data(R0_data),         
        .Read_data(MemRead_data), 
        .MemRead(MemRead), 
        .MemWrite(MemWrite)
    );


    assign Write_back_data = (MemtoReg == 1'b1) ? MemRead_data : ALU_out;

    wire [11:0] PC_plus_1 = PC + 12'd1;
    
    wire [11:0] Jump_target = Instruction[11:0];
    
    wire [11:0] Branch_target = {PC[11:9], Instruction[8:0]};

    assign PC_next = (Jump == 1'b1) ? Jump_target : ((Branch == 1'b1) && (Zero == 1'b1)) ? Branch_target : PC_plus_1;

endmodule