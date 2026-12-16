module PC_Counter(
    input               clk,
    input               rst_n,
    input       [18:0]  IR,
    input               PCEn,
    input       [1:0]   PCSrc,
    input       [11:0]  Jump_Target, 
    input       [7:0]   ALUOut,      
    output      [11:0]  Adr,
    output reg  [11:0]  PC
);
    reg [11:0] PC_Next;
    
    assign Adr = PC;

    always @(*) begin
        case(PCSrc)
            2'b00: PC_Next = PC + 12'd1;                                
            2'b01: PC_Next = PC + {{4{IR[7]}}, IR[7:0]};
            2'b10: PC_Next = Jump_Target;                               
            default: PC_Next = PC + 12'd1;
        endcase
    end

    always @(posedge clk or negedge rst_n) begin
        if(~rst_n) 
            PC <= 12'b0;
        else if (PCEn) 
            PC <= PC_Next;
    end
endmodule