module RegisterFile(reset, clk, RegWrite, Read_register1, Read_register2, Write_register, Write_data, Read_data1, Read_data2);
    input reset, clk;
    input RegWrite;
    input [2:0] Read_register1, Read_register2, Write_register;
    input [7:0] Write_data;
    output [7:0] Read_data1, Read_data2;
    
    reg [7:0] RF_data[7:0];
    

    assign Read_data1 = (Read_register1 == 3'b000) ? 8'h00 : RF_data[Read_register1];
    assign Read_data2 = (Read_register2 == 3'b000) ? 8'h00 : RF_data[Read_register2];
    integer i;
    always @(posedge reset or posedge clk) begin
        if (reset) begin
            for (i = 0; i < 8; i = i + 1)
                RF_data[i] <= 8'h00;
        end
        else if (RegWrite && (Write_register != 3'b000)) begin
            RF_data[Write_register] <= Write_data;
        end
    end
endmodule