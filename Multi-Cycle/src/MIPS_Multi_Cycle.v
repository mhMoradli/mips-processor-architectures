module MIPS_Multi_Cycle(
    input               clk,
    input               rst_n
);

    wire [11:0]         PC;
    wire [11:0]         Adr;
    wire [18:0]         Instr; 
    
    reg [18:0]          IR; 
    
    wire [7:0]          ALUResult; 
    reg [7:0]           ALUOut; 
    wire [7:0]          Data;
    wire [7:0]          A, B;
    wire [7:0]          WriteRegData;
    wire [2:0]          WriteReg;
    wire [2:0]          ALUControl;
    
    wire                MemWrite, RegWrite, IorD;
    wire                MemtoReg, MemRead;
    wire                Branch, Zero, Carry;
    wire                PCEn, PCWrite, IRWrite;
    wire                ALUSrcA;
    wire [1:0]          ALUSrcB;
    wire [1:0]          PCSrc;
    wire [2:0] read_reg2_addr;
    reg [7:0] MDR;
    reg Z_flag, C_flag;

    assign read_reg2_addr = (IR[18:14] == 5'b10010) ? IR[13:11] : IR[7:5];
    
    always @(posedge clk) begin
        if (IRWrite) IR <= Instr;
    end
    always @(posedge clk) begin
        MDR <= Data;
    end
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            Z_flag <= 0;
            C_flag <= 0;
        end else if (RegWrite) begin
            Z_flag <= Zero;
            C_flag <= Carry;
        end
    end

    reg Branch_Eval;
    always @(*) begin
        case(IR[15:14])
            2'b00: Branch_Eval = Z_flag;
            2'b01: Branch_Eval = ~Z_flag;
            2'b10: Branch_Eval = C_flag;
            2'b11: Branch_Eval = ~C_flag;
        endcase
    end

    assign PCEn = (Branch & Branch_Eval) | PCWrite;
    
    assign PCSrc = (IR[18:14] == 5'b11100) ? 2'b10 : 
                (Branch & Branch_Eval) ? 2'b01 : 
                2'b00;
                    
    assign WriteReg = IR[13:11];
    assign WriteRegData = MemtoReg ? MDR : ALUOut;
    wire [7:0] ALU_in2 = (ALUSrcB == 2'b10) ? IR[7:0] : B;

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) ALUOut <= 8'b0;
        else ALUOut <= ALUResult;
    end

    PC_Counter u_PC_Counter(
        .clk(clk), .rst_n(rst_n), .PCEn(PCEn), .PCSrc(PCSrc),
        .Jump_Target(IR[11:0]), .ALUOut(ALUOut), .Adr(Adr), .PC(PC), .IR(IR)
    );

    Instruction_Memory u_Instruction_Memory(
        .Address(Adr), .Instruction(Instr) 
    );

    Data_Memory u_Data_Memory(
        .reset(~rst_n), .clk(clk), .Address(ALUOut), 
        .Write_data(B), .MemRead(MemRead), .MemWrite(MemWrite), .Read_data(Data)
    );

    Control_Unit u_Control_Unit(
        .clk(clk), .rst(~rst_n),
        .opcode(IR[18:14]),
        .fn(IR[16:14]),
        .IRWrite(IRWrite), .PCWrite(PCWrite), .RegWrite(RegWrite),
        .ALUSrcA(ALUSrcA), .ALUSrcB(ALUSrcB), .MemtoReg(MemtoReg),
        .MemWrite(MemWrite), .MemRead(MemRead), 
        .IorD(IorD), .Branch(Branch), .ALUControl(ALUControl)
    );

    RegisterFile u_Reg_File(
        .reset(~rst_n), .clk(clk), .RegWrite(RegWrite),
        .Read_register1(IR[10:8]), .Read_register2(read_reg2_addr),
        .Write_register(WriteReg), .Write_data(WriteRegData),
        .Read_data1(A), .Read_data2(B)
    );

    ALUControl u_ALUControl(
        .Opcode(IR[18:14]), .Funct(IR[16:14]), .ALUCtl(ALUControl)
    );

    ALU u_ALU(
        .in1(A), .in2(ALU_in2), .Cin(1'b0), .ALUCtl(ALUControl),
        .out(ALUResult), .zero(Zero), .Cout(Carry)
    );

endmodule