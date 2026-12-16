module Control_Unit(
    input clk,
    input rst,
    input [4:0] opcode,
    input [2:0] fn,
    output reg IRWrite,
    output reg PCWrite,
    output reg RegWrite,
    output reg ALUSrcA,
    output reg [1:0] ALUSrcB,
    output reg [2:0] ALUControl,
    output reg MemtoReg,
    output reg MemWrite,
    output reg MemRead,
    output reg IorD,
    output reg Branch
);

    parameter S_FETCH  = 3'd0;
    parameter S_DECODE = 3'd1;
    parameter S_EXEC   = 3'd2;
    parameter S_MEM    = 3'd3;
    parameter S_WB     = 3'd4; 

    reg [2:0] state, next_state;

    always @(posedge clk or posedge rst) begin
        if (rst) state <= S_FETCH;
        else state <= next_state;
    end

    always @(*) begin
        case(state)
            S_FETCH:  next_state = S_DECODE;
            S_DECODE: next_state = S_EXEC;
            S_EXEC: begin
                casex(opcode)
                    5'b101_xx: next_state = S_FETCH;
                    5'b11100:  next_state = S_FETCH;
                    5'b100_xx: next_state = S_MEM;
                    5'b00_xxx, 5'b01_xxx: next_state = S_WB;
                    default: next_state = S_FETCH;  
                endcase
            end
            S_MEM: begin
                if (fn[1:0] == 2'b01) next_state = S_WB;
                else next_state = S_FETCH;
            end
            S_WB: next_state = S_FETCH;
            default: next_state = S_FETCH;
        endcase
    end

    always @(*) begin
        IRWrite = 0; PCWrite = 0; RegWrite = 0; ALUSrcA = 0;
        ALUSrcB = 2'b00; ALUControl = 3'b000; MemtoReg = 0; 
        MemWrite = 0; MemRead = 0; IorD = 0; Branch = 0;

        case(state)
            S_FETCH: begin
                IRWrite = 1; 
                PCWrite = 1; 
                ALUSrcB = 2'b01;
                IorD = 0;
            end
            
            S_DECODE: begin
            end
            
            S_EXEC: begin
                ALUSrcA = 1;
                casex(opcode)
                    5'b00_xxx: begin
                        ALUSrcB = 2'b00;
                        ALUControl = fn;
                    end
                    5'b01_xxx: begin
                        ALUSrcB = 2'b10;
                        ALUControl = fn;
                    end
                    5'b100_xx: begin
                        ALUSrcB = 2'b10;
                        ALUControl = 3'b000;
                    end
                    5'b101_xx: begin
                        ALUSrcA = 0;
                        ALUSrcB = 2'b10;
                        ALUControl = 3'b000;
                        Branch = 1;
                    end
                    5'b11100: begin
                        PCWrite = 1;
                    end
                endcase
            end
            
            S_MEM: begin
                IorD = 1;
                if (fn[1:0] == 2'b01) MemRead = 1;
                else if (fn[1:0] == 2'b10) MemWrite = 1;
            end
            
            S_WB: begin
                RegWrite = 1;
                if (opcode[4:2] == 3'b100) MemtoReg = 1;
                else MemtoReg = 0;
            end
        endcase
    end
endmodule