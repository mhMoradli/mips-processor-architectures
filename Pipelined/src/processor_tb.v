`timescale 1ns/1ns

module processor_tb ();

  reg clk, rst, forward_EN;
  integer cycle_count;

  processor top_module (
    .CLOCK_50(clk),
    .rst(rst),
    .forward_EN(forward_EN)
  );

  initial begin
    clk = 1;
    forever #10 clk = ~clk;
  end

  initial begin
    cycle_count = 0;
    rst = 1;
    forward_EN = 1;
    #45;
    rst = 0;

    #435;
    $display("\nSimulation finished");
    $finish;
  end

  always @(posedge clk) begin
    if (!rst) begin
      cycle_count = cycle_count + 1;

      $display("\n---------------- Cycle: %0d (Time: %0t ns) ----------------", cycle_count, $time);

      $display("[IF Stage ] PC = 0x%04h | Fetching Inst = 0x%02h",
               top_module.PC_IF, top_module.inst_IF);

      $display("[ID Stage ] PC = 0x%04h | Inst = 0x%02h | Src1 = AC%0d | Src2 = AC%0d | Hazard = %b | BrTaken = %b",
               top_module.PC_ID, top_module.inst_ID, top_module.src1_ID, top_module.src2_regFile_ID,
               top_module.pc_freeze, top_module.Br_Taken_ID);

      $display("[EXE Stage] ALU Result = 0x%02h | CZN Flags = %03b",
               top_module.ALURes_EXE, top_module.flags_EXE);

      $display("[MEM Stage] ALU Res = 0x%02h | Mem Out = 0x%02h | WriteMemEn = %b | ReadMemEn = %b",
               top_module.ALURes_MEM, top_module.dataMem_out_MEM, top_module.MEM_W_EN_MEM, top_module.MEM_R_EN_MEM);

      $display("[WB Stage ] Target Reg = AC%0d | Write Val = 0x%02h | WB_EN_WB = %b | WB_EN_MEM = %b | WB_EN_EXE = %b | WB_EN_ID = %b",
               top_module.dest_WB, top_module.WB_result, top_module.WB_EN_WB, top_module.WB_EN_MEM,
               top_module.WB_EN_EXE, top_module.WB_EN_ID);

      $display("[Reg File ] AC0 = 0x%02h | AC1 = 0x%02h | AC2 = 0x%02h | AC3 = 0x%02h",
               top_module.regFile.regMem[0],
               top_module.regFile.regMem[1],
               top_module.regFile.regMem[2],
               top_module.regFile.regMem[3]);

      $display("[MEM STAGE] mem_addr_MEM=%h | MEM_R_EN_MEM=%b | dataMem_out_MEM=%h",
               top_module.mem_addr_MEM,
               top_module.MEM_R_EN_MEM,
               top_module.dataMem_out_MEM);
    end
  end

endmodule