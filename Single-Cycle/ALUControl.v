module ALUControl(Opcode, Funct, ALUCtl);
    input [3:0] Opcode;
    input [8:0] Funct;
    output reg [2:0] ALUCtl; 
    
    always @(*) begin
        case (Opcode)
            4'b1000: begin 
                case (Funct)
                    9'b000000001: ALUCtl = 3'b101; // MoveTo
                    9'b000000010: ALUCtl = 3'b110; // MoveFrom
                    9'b000000100: ALUCtl = 3'b000; // Add
                    9'b000001000: ALUCtl = 3'b001; // Sub
                    9'b000010000: ALUCtl = 3'b010; // And
                    9'b000100000: ALUCtl = 3'b011; // Or
                    9'b001000000: ALUCtl = 3'b100; // Not
                    default:      ALUCtl = 3'b000;
                endcase
            end
            
            4'b0100: ALUCtl = 3'b001; 
            
            4'b1100: ALUCtl = 3'b000; // Addi
            4'b1101: ALUCtl = 3'b001; // Subi
            4'b1110: ALUCtl = 3'b010; // Andi
            4'b1111: ALUCtl = 3'b011; // Ori
            
            default: ALUCtl = 3'b000; 
        endcase
    end
endmodule