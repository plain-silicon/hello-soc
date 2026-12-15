`timescale 1ns/1ps
// Runs one assembled program on the bare core (no bus, no peripherals).
//   +hex=<file>        program, one word per line (from sw/build_asm.sh)
//   +stall_pct=<N>     optional: freeze the whole pipeline in N% of cycles, at random
//   +seed=<N>          seed for the stall pattern
// The program reports by storing to TOHOST (0x0001_0FFC): 1 = pass, >=2 = failed check.
module tb_core_asm;
  logic clk = 0, rst_n, mem_stall = 0;
  always #5 clk = ~clk;
  logic [31:0] imem_addr, imem_data, dmem_addr, dmem_wr_data, dmem_rd_data;
  logic [3:0]  dmem_wr_en; logic dmem_rd_en;
  rv32i_core u_core(.clk(clk),.rst_n(rst_n),.mem_stall(mem_stall),
    .imem_addr(imem_addr),.imem_data(imem_data),.dmem_addr(dmem_addr),
    .dmem_wr_data(dmem_wr_data),.dmem_wr_en(dmem_wr_en),.dmem_rd_en(dmem_rd_en),
    .dmem_rd_data(dmem_rd_data));
  instr_sram #(.DEPTH(8192)) u_imem(.addr(imem_addr),.data(imem_data));
  data_sram  u_dmem(.clk(clk),.addr(dmem_addr),.wr_data(dmem_wr_data),.wr_en(dmem_wr_en),
    .rd_en(dmem_rd_en),.rd_data(dmem_rd_data));

  string hex; int stall_pct = 0, seed = 1;
  initial begin
    if (!$value$plusargs("hex=%s", hex)) begin $display("no +hex"); $display("RESULT: FAIL"); $finish; end
    void'($value$plusargs("stall_pct=%d", stall_pct));
    void'($value$plusargs("seed=%d", seed));
    for (int i = 0; i < 8192; i++) u_imem.mem[i] = 32'h0000_0013;
    for (int i = 0; i < 1024; i++) u_dmem.mem[i] = 32'h0;
    $readmemh(hex, u_imem.mem);
  end

  // Random whole-pipeline freezes; they must change timing only, never results.
  always @(posedge clk) if (rst_n) mem_stall <= (stall_pct != 0) && (($urandom % 100) < stall_pct);

  int cycles = 0;
  always @(posedge clk) begin
    if (rst_n) cycles <= cycles + 1;
    if (|dmem_wr_en && dmem_addr == 32'h0001_0FFC) begin
      if (dmem_wr_data == 32'd1) $display("RESULT: PASS  (%0d cycles, stall_pct=%0d)", cycles, stall_pct);
      else                       $display("RESULT: FAIL  check %0d failed (stall_pct=%0d)", dmem_wr_data, stall_pct);
      $finish;
    end
  end

  initial begin
    void'($urandom(seed));
    rst_n = 0; repeat (3) @(posedge clk); #1 rst_n = 1;
    #200000; $display("RESULT: FAIL  timeout"); $finish;
  end
`ifdef DUMP
  initial begin $dumpfile("core_asm.vcd"); $dumpvars(0, tb_core_asm); end
`endif
endmodule
