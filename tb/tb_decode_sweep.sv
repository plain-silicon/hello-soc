`timescale 1ns/1ps
// Table-driven sweep of the decoder.
//   - every valid opcode x funct3 x instruction bit 30, each with many random fills of the
//     remaining bits: control signals, ALU operation, immediate and register fields are
//     compared with an independent description of RV32I written here;
//   - every opcode that is not one of the nine we implement must do nothing at all.
// The expected values are written from the instruction-set definition, not read from the RTL.
module tb_decode_sweep;
  logic [31:0] instr;
  wire  [4:0]  rs1_addr, rs2_addr, rd_addr;
  wire  [31:0] imm;
  wire  [3:0]  alu_op;
  wire         alu_src_b, mem_wr, mem_rd, reg_wr, branch, jal, jalr, auipc;

  rv32i_decode dut (.instr(instr), .rs1_addr(rs1_addr), .rs2_addr(rs2_addr), .rd_addr(rd_addr),
    .imm(imm), .alu_op(alu_op), .alu_src_b(alu_src_b), .mem_wr(mem_wr), .mem_rd(mem_rd),
    .reg_wr(reg_wr), .branch(branch), .jal(jal), .jalr(jalr), .auipc(auipc));

  localparam [3:0] ADD=0, SUB=1, AND=2, OR=3, XOR=4, SLL=5, SRL=6, SRA=7, SLT=8, SLTU=9, LUI=10;
  localparam [6:0] OP_R=7'b0110011, OP_I=7'b0010011, OP_LD=7'b0000011, OP_ST=7'b0100011,
                   OP_BR=7'b1100011, OP_JAL=7'b1101111, OP_JALR=7'b1100111, OP_LUI=7'b0110111,
                   OP_AUIPC=7'b0010111;

  int errors = 0, checks = 0;

  // sign-extend the low `w` bits of v
  function automatic [31:0] sext(input [31:0] v, input int w);
    sext = (v << (32 - w)); sext = $signed(sext) >>> (32 - w);
  endfunction

  function automatic [3:0] alu_for(input [2:0] f3, input b30, input bit allow_sub);
    case (f3)
      3'b000: alu_for = (allow_sub && b30) ? SUB : ADD;
      3'b001: alu_for = SLL;
      3'b010: alu_for = SLT;
      3'b011: alu_for = SLTU;
      3'b100: alu_for = XOR;
      3'b101: alu_for = b30 ? SRA : SRL;
      3'b110: alu_for = OR;
      default: alu_for = AND;
    endcase
  endfunction

  task automatic check(input [31:0] i);
    logic [6:0] op; logic [2:0] f3; logic b30;
    logic e_regwr, e_srcb, e_memrd, e_memwr, e_br, e_jal, e_jalr, e_auipc; logic [3:0] e_alu; logic [31:0] e_imm;
    op = i[6:0]; f3 = i[14:12]; b30 = i[30];
    e_regwr=0; e_srcb=0; e_memrd=0; e_memwr=0; e_br=0; e_jal=0; e_jalr=0; e_auipc=0; e_alu=ADD; e_imm=sext(i[31:20],12);
    case (op)
      OP_R:    begin e_regwr=1; e_alu=alu_for(f3, b30, 1); end
      OP_I:    begin e_regwr=1; e_srcb=1; e_alu=alu_for(f3, b30 && f3==3'b101, 0); end
      OP_LD:   begin e_regwr=1; e_srcb=1; e_memrd=1; end
      OP_ST:   begin e_srcb=1; e_memwr=1; e_imm=sext({i[31:25], i[11:7]}, 12); end
      OP_BR:   begin e_br=1; e_alu=SUB;
                     e_imm=sext({i[31], i[7], i[30:25], i[11:8], 1'b0}, 13); end
      OP_JAL:  begin e_regwr=1; e_jal=1;
                     e_imm=sext({i[31], i[19:12], i[20], i[30:21], 1'b0}, 21); end
      OP_JALR: begin e_regwr=1; e_jalr=1; e_srcb=1; end
      OP_LUI:  begin e_regwr=1; e_srcb=1; e_alu=LUI; e_imm={i[31:12], 12'h0}; end
      OP_AUIPC:begin e_regwr=1; e_srcb=1; e_auipc=1; e_imm={i[31:12], 12'h0}; end
      default: begin e_imm = 32'hx; end                         // not implemented: must do nothing
    endcase
    instr = i; #1; checks++;
    if (rs1_addr !== i[19:15] || rs2_addr !== i[24:20] || rd_addr !== i[11:7]) begin
      errors++; $display("FAIL %08h: register fields %0d %0d %0d", i, rs1_addr, rs2_addr, rd_addr); end
    if (reg_wr!==e_regwr || alu_src_b!==e_srcb || mem_rd!==e_memrd || mem_wr!==e_memwr ||
        branch!==e_br || jal!==e_jal || jalr!==e_jalr || auipc!==e_auipc) begin
      errors++; $display("FAIL %08h (op %b f3 %b): controls regwr=%b srcb=%b rd=%b wr=%b br=%b jal=%b jalr=%b auipc=%b",
        i, op, f3, reg_wr, alu_src_b, mem_rd, mem_wr, branch, jal, jalr, auipc); end
    else if (op inside {OP_R, OP_I, OP_LD, OP_ST, OP_BR, OP_JAL, OP_JALR, OP_LUI, OP_AUIPC}) begin
      if (alu_op !== e_alu) begin errors++; $display("FAIL %08h (op %b f3 %b b30 %b): alu_op %0d want %0d", i, op, f3, b30, alu_op, e_alu); end
      if (imm !== e_imm && op != OP_R) begin errors++; $display("FAIL %08h (op %b): imm %08h want %08h", i, op, imm, e_imm); end
    end
  endtask

  initial begin
    // valid instructions
    for (int k = 0; k < 9; k++) begin
      logic [6:0] op;
      case (k) 0: op=OP_R; 1: op=OP_I; 2: op=OP_LD; 3: op=OP_ST; 4: op=OP_BR; 5: op=OP_JAL;
               6: op=OP_JALR; 7: op=OP_LUI; default: op=OP_AUIPC; endcase
      for (int f3 = 0; f3 < 8; f3++)
        for (int b30 = 0; b30 < 2; b30++)
          for (int n = 0; n < 200; n++) begin
            logic [31:0] r;
            // In an R-type, bit 30 is only meaningful for add/sub and srl/sra; the other
            // combinations are not RV32I instructions and are not swept here.
            if (op == OP_R && b30 == 1 && f3 != 0 && f3 != 5) continue;
            r = $urandom;
            if (n == 0) r = 32'h0;             // all-zero fields
            if (n == 1) r = 32'hFFFF_FFFF;     // all-one fields
            r[6:0] = op; r[14:12] = f3[2:0]; r[30] = b30[0];
            if (op == OP_R) r[31:25] = {1'b0, b30[0], 5'b0};   // a valid R-type has funct7 = 0 or 0x20
            check(r);
          end
    end
    // everything that is not implemented must do nothing
    for (int op = 0; op < 128; op++) begin
      if (op inside {OP_R, OP_I, OP_LD, OP_ST, OP_BR, OP_JAL, OP_JALR, OP_LUI, OP_AUIPC}) continue;
      for (int n = 0; n < 50; n++) begin
        logic [31:0] r;
        r = $urandom; r[6:0] = op[6:0]; check(r);
      end
    end
    // immediate boundaries, spelled out
    check(32'h7FF00093);   // addi x1,x0,2047
    check(32'h80000093);   // addi x1,x0,-2048
    check(32'hFFF00093);   // addi x1,x0,-1
    check(32'h7E000FE3);   // beq x0,x0,+4094
    check(32'h80000063);   // beq x0,x0,-4096
    check(32'h7FFFF0EF);   // jal x1,+1048574
    check(32'h800000EF);   // jal x1,-1048576
    check(32'h80000037);   // lui x0,0x80000
    $display("%0d decoder checks, %0d errors", checks, errors);
    if (errors == 0) $display("RESULT: PASS"); else $display("RESULT: FAIL");
    $finish;
  end
`ifdef DUMP
  initial begin $dumpfile("dump.vcd"); $dumpvars(0, tb_decode_sweep); end
`endif
endmodule
