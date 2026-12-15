`timescale 1ns/1ps
// Immediate ALU instructions whose immediate is negative or has bit 30 set.
// The decoder must take the SRA/SRL choice from funct7 only for shifts; for andi/ori the
// upper immediate bits are data. srai is included as a control (it must still shift
// arithmetically). Reads the register file by hierarchical name after the program ends.
module tb_imm_alu;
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
    u_imem.mem[0] = 32'hFFF00113; // addi x2,x0,-1
    u_imem.mem[1] = 32'hFF817093; // andi x1,x2,-8       want 0xFFFFFFF8
    u_imem.mem[2] = 32'h40016193; // ori  x3,x2,0x400    want 0xFFFFFFFF
    u_imem.mem[3] = 32'h0FF17213; // andi x4,x2,0xFF     want 0x000000FF (control)
    u_imem.mem[4] = 32'hFF000293; // addi x5,x0,-16
    u_imem.mem[5] = 32'h4022D313; // srai x6,x5,2        want 0xFFFFFFFC (control)
    u_imem.mem[6] = 32'h0000006F; // jal x0,0
  end
  `define REG(n) u_core.u_decode.u_regfile.regs[n]
  initial begin
    rst_n = 0; repeat(3) @(posedge clk); rst_n = 1;
    repeat(40) @(posedge clk);
    $display("andi x1,x2,-8     : got %08h  want fffffff8  %s", `REG(1), (`REG(1)===32'hfffffff8) ? "ok" : "WRONG"); if (!(`REG(1)===32'hfffffff8)) errors++;
    $display("ori  x3,x2,0x400  : got %08h  want ffffffff  %s", `REG(3), (`REG(3)===32'hffffffff) ? "ok" : "WRONG"); if (!(`REG(3)===32'hffffffff)) errors++;
    $display("andi x4,x2,0xFF   : got %08h  want 000000ff  %s", `REG(4), (`REG(4)===32'h000000ff) ? "ok" : "WRONG"); if (!(`REG(4)===32'h000000ff)) errors++;
    $display("srai x6,x5,2      : got %08h  want fffffffc  %s", `REG(6), (`REG(6)===32'hfffffffc) ? "ok" : "WRONG"); if (!(`REG(6)===32'hfffffffc)) errors++;
    if (errors==0) $display("RESULT: PASS"); else $display("RESULT: FAIL");
    $finish;
  end
`ifdef DUMP
  initial begin $dumpfile("dump.vcd"); $dumpvars(0, tb_imm_alu); end
`endif
endmodule
