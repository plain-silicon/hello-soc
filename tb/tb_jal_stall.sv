`timescale 1ns/1ps
// A jal whose link write must survive a bus stall that lands while it is in EX.
// Run once per stall position:  +stall_at=N  (cycle index of the stall, -1 = none).
module tb_jal_stall;
  logic clk=0, rst_n, mem_stall=0;
  always #5 clk = ~clk;
  logic [31:0] imem_addr, imem_data, dmem_addr, dmem_wr_data, dmem_rd_data;
  logic [3:0] dmem_wr_en; logic dmem_rd_en;
  rv32i_core u_core(.clk(clk),.rst_n(rst_n),.mem_stall(mem_stall),
    .imem_addr(imem_addr),.imem_data(imem_data),.dmem_addr(dmem_addr),
    .dmem_wr_data(dmem_wr_data),.dmem_wr_en(dmem_wr_en),.dmem_rd_en(dmem_rd_en),
    .dmem_rd_data(dmem_rd_data));
  instr_sram u_imem(.addr(imem_addr),.data(imem_data));
  data_sram  u_dmem(.clk(clk),.addr(dmem_addr),.wr_data(dmem_wr_data),.wr_en(dmem_wr_en),
    .rd_en(dmem_rd_en),.rd_data(dmem_rd_data));
  initial begin
    u_imem.mem[0] = 32'h00100093; // addi x1,x0,1
    u_imem.mem[1] = 32'h008002EF; // jal x5,+8   (to pc=12; link = 8)
    u_imem.mem[2] = 32'h00900313; // addi x6,x0,9  (skipped)
    u_imem.mem[3] = 32'h00700393; // addi x7,x0,7
    u_imem.mem[4] = 32'h0000006F; // jal x0,0
  end
  int cyc = 0, stall_at, errors = 0;
  `define REG(n) u_core.u_decode.u_regfile.regs[n]
  always @(posedge clk) if (rst_n) begin cyc <= cyc+1; mem_stall <= (cyc+1 == stall_at); end
  initial begin
    if (!$value$plusargs("stall_at=%d", stall_at)) stall_at = -1;
    rst_n = 0; repeat(3) @(posedge clk); #1 rst_n = 1; repeat(25) @(posedge clk);
    if (`REG(5) !== 32'd8) begin errors++; $display("FAIL stall_at=%0d: link x5=%0d, want 8", stall_at, `REG(5)); end
    if (`REG(6) !== 32'd0) begin errors++; $display("FAIL stall_at=%0d: skipped instruction ran, x6=%0d", stall_at, `REG(6)); end
    if (`REG(7) !== 32'd7) begin errors++; $display("FAIL stall_at=%0d: jump target not reached, x7=%0d", stall_at, `REG(7)); end
    if (errors==0) $display("RESULT: PASS (stall_at=%0d)", stall_at); else $display("RESULT: FAIL");
    $finish;
  end
`ifdef DUMP
  initial begin $dumpfile("dump.vcd"); $dumpvars(0, tb_jal_stall); end
`endif
endmodule
