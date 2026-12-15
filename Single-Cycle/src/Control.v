module Control(Opcode, Funct,
    RegWrite, RegDst, 
    MemRead, MemWrite, MemtoReg, 
    ALUSrc, Branch, Jump);
    
    input [3:0] Opcode; 
    input [8:0] Funct;  
    
    output reg RegWrite; 
    output reg RegDst;   
    output reg MemRead;  
    output reg MemWrite; 
    output reg MemtoReg; 
    output reg ALUSrc;   
    output reg Branch;   
    output reg Jump;     
    
    always @(*) begin
  
        RegWrite = 0; RegDst = 0; 
        MemRead = 0; MemWrite = 0; MemtoReg = 0; 
        ALUSrc = 0; Branch = 0; Jump = 0;
        
        case (Opcode)
            4'b0000: begin 
                RegWrite = 1; 
                RegDst = 0;   
                MemRead = 1; 
                MemtoReg = 1; 
            end
            
            4'b0001: begin 
                MemWrite = 1;
            end
            
            4'b0010: begin 
                Jump = 1;
            end
            
            4'b0100: begin 
                Branch = 1; 
                ALUSrc = 0; 
            end
            
            4'b1000: begin 
                if (Funct == 9'b010000000) begin
                  
                    RegWrite = 0;
                end 
                else if (Funct == 9'b000000001) begin
                   
                    RegWrite = 1; 
                    RegDst = 1; 
                end 
                else begin
                    
                    RegWrite = 1; 
                    RegDst = 0; 
                    ALUSrc = 0; 
                end
            end
            
            4'b1100, 4'b1101, 4'b1110, 4'b1111: begin 
                RegWrite = 1; 
                RegDst = 0; 
                ALUSrc = 1;
            end
        endcase
    end
endmodule
