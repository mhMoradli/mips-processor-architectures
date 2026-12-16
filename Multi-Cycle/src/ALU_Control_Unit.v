module ALUControl(Opcode, Funct, ALUCtl);
    input [4:0] Opcode;  
    input [2:0] Funct;
    output reg [2:0] ALUCtl; 
    
    always @(*) begin
        casex (Opcode)
            
            5'b00_xxx, 5'b01_xxx: 
                ALUCtl = Funct;

            5'b100_xx: 
                ALUCtl = 3'b000; 

            5'b101_xx: 
                ALUCtl = 3'b000; 

            5'b11100: 
                ALUCtl = 3'b000;

            default:
                ALUCtl = 3'b000;
        endcase
    end
endmodule