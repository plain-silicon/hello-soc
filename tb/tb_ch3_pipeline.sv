`timescale 1ns/1ps
// Chapter 3 check: five independent instructions flow through the five stages,
// the first result lands after the pipe fills, then one result per cycle, and
// the bubbles that follow reset never write a register or memory.
module tb_ch3_pipeline;
  logic clk=0, rst_n;
  always #5 clk = ~clk;
  logic [31:0] imem_addr, imem_data, dmem_addr, dmem_wr_data, dmem_rd_data;
  logic [3:0] dmem_wr_en; logic dmem_rd_en;
  rv32i_core u_core(.clk(clk),.rst_n(rst_n),.mem_stall(1'b0),
    .imem_addr(imem_addr),.imem_data(imem_data),.dmem_addr(dmem_addr),
    .dmem_wr_data(dmem_wr_data),.dmem_wr_en(dmem_wr_en),.dmem_rd_en(dmem_rd_en),
    .dmem_rd_data(dmem_rd_data));
  instr_sram u_imem(.addr(imem_addr),.data(imem_data));
  data_sram  u_dmem(.clk(clk),.addr(dmem_addr),.wr_data(dmem_wr_data),.wr_en(dmem_wr_en),
    .rd_en(dmem_rd_en),.rd_data(dmem_rd_data));
  initial begin
    u_imem.mem[0] = 32'h00100093; // addi x1,x0,1
    u_imem.mem[1] = 32'h00200113; // addi x2,x0,2
    u_imem.mem[2] = 32'h00300193; // addi x3,x0,3
    u_imem.mem[3] = 32'h00400213; // addi x4,x0,4
    u_imem.mem[4] = 32'h00500293; // addi x5,x0,5
    u_imem.mem[5] = 32'h0000006F; // jal x0,0 (park)
  end
  int cyc = 0, wb_cycle [1:5], errors = 0;
  logic stray_write = 0;
  always @(posedge clk) if (rst_n) begin
    // cycle 0 = first fetch; a write seen here is committed at the end of this cycle
    if (u_core.wb_reg_wr && u_core.wb_rd_addr >= 1 && u_core.wb_rd_addr <= 5
        && wb_cycle[u_core.wb_rd_addr] == 0)
      wb_cycle[u_core.wb_rd_addr] = cyc + 1;   // store cycle+1 so 0 means "not yet"
    if (u_core.wb_reg_wr && u_core.wb_rd_addr != 0 && cyc < 4) stray_write = 1;
    if (|dmem_wr_en) stray_write = 1;
    cyc <= cyc + 1;
  end
  initial begin
    for (int k=1;k<=5;k++) wb_cycle[k]=0;
    rst_n = 0; repeat(3) @(posedge clk); #1 rst_n = 1; repeat(14) @(posedge clk);
    for (int k=1;k<=5;k++) begin
      // x1 reaches write-back in the fifth cycle (index 4), then one per cycle
      if (wb_cycle[k] !== k+4) begin errors++; $display("FAIL x%0d written in cycle %0d, want %0d", k, wb_cycle[k]-1, k+3); end
      else $display("PASS x%0d written in cycle index %0d", k, wb_cycle[k]-1);
      if (u_core.u_decode.u_regfile.regs[k] !== k) begin errors++; $display("FAIL x%0d value %0d", k, u_core.u_decode.u_regfile.regs[k]); end
    end
    if (stray_write) begin errors++; $display("FAIL: a register or memory was written by a bubble"); end
    else $display("PASS no stray writes after reset");
    if (errors==0) $display("RESULT: PASS"); else $display("RESULT: FAIL");
    $finish;
  end
`ifdef DUMP
  initial begin $dumpfile("dump.vcd"); $dumpvars(0, tb_ch3_pipeline); end
`endif
endmodule
