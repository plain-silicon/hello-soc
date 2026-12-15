`timescale 1ns/1ps
// auipc must add the upper immediate to the PC of the auipc itself, not to a register.
// Two auipc at different addresses give different results; a nop first keeps the PC non-zero.
module tb_auipc;
  int errors = 0;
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
    u_imem.mem[0] = 32'h00000013; // nop at pc=0
    u_imem.mem[1] = 32'h00001397; // auipc x7,0x1 at pc=4  want 0x00001004
    u_imem.mem[2] = 32'h00001417; // auipc x8,0x1 at pc=8  want 0x00001008
    u_imem.mem[3] = 32'h0000006F; // jal x0,0
  end
  `define REG(n) u_core.u_decode.u_regfile.regs[n]
  initial begin
    rst_n = 0; repeat(3) @(posedge clk); rst_n = 1;
    repeat(40) @(posedge clk);
    $display("auipc x7,0x1 @4 : got %08h  want 00001004  %s", `REG(7), (`REG(7)===32'h00001004) ? "ok" : "WRONG"); if (!(`REG(7)===32'h00001004)) errors++;
    $display("auipc x8,0x1 @8 : got %08h  want 00001008  %s", `REG(8), (`REG(8)===32'h00001008) ? "ok" : "WRONG"); if (!(`REG(8)===32'h00001008)) errors++;
    if (errors==0) $display("RESULT: PASS"); else $display("RESULT: FAIL");
    $finish;
  end
`ifdef DUMP
  initial begin $dumpfile("dump.vcd"); $dumpvars(0, tb_auipc); end
`endif
endmodule

