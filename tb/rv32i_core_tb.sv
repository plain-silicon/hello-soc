// rv32i_core testbench
// Instantiates the core plus instruction and data SRAMs.
// Instructions are loaded directly into instr_sram memory before reset release.
// After enough cycles, checks register values via hierarchical reference.

`timescale 1ns/1ps

module rv32i_core_tb;

    // -------------------------------------------------------------------------
    // Clock and reset
    // -------------------------------------------------------------------------
    logic clk, rst_n;

    initial clk = 0;
    always #5 clk = ~clk;  // 100 MHz

    // -------------------------------------------------------------------------
    // DUT wiring
    // -------------------------------------------------------------------------
    logic [31:0] imem_addr, imem_data;
    logic [31:0] dmem_addr, dmem_wr_data, dmem_rd_data;
    logic [3:0]  dmem_wr_en;
    logic        dmem_rd_en;

    rv32i_core u_core (
        .clk          (clk),
        .rst_n        (rst_n),
        .mem_stall    (1'b0),    // no AHB adapter in this TB; bus always ready
        .imem_addr    (imem_addr),
        .imem_data    (imem_data),
        .dmem_addr    (dmem_addr),
        .dmem_wr_data (dmem_wr_data),
        .dmem_wr_en   (dmem_wr_en),
        .dmem_rd_en   (dmem_rd_en),
        .dmem_rd_data (dmem_rd_data)
    );

    instr_sram u_imem (
        .addr (imem_addr),
        .data (imem_data)
    );

    data_sram u_dmem (
        .clk     (clk),
        .addr    (dmem_addr),
        .wr_data (dmem_wr_data),
        .wr_en   (dmem_wr_en),
        .rd_en   (dmem_rd_en),
        .rd_data (dmem_rd_data)
    );

    // -------------------------------------------------------------------------
    // Load instructions (hand-assembled from sw/test.S)
    // See test.S for full annotation.  Summary of expected results:
    //   x1=5  x2=3  x3=8  x4=13  x5=13  x6=16
    //   x7=1  x8=1  x9=77 x10=52 x11=55
    //   x12=60 x13=68 x14=72
    // -------------------------------------------------------------------------
    initial begin
        // PC=0  ADDI x1, x0, 5
        u_imem.mem[0]  = 32'h00500093;
        // PC=4  ADDI x2, x0, 3
        u_imem.mem[1]  = 32'h00300113;
        // PC=8  ADD  x3, x1, x2   (tests EX/MEM + MEM/WB forwarding)
        u_imem.mem[2]  = 32'h002081B3;
        // PC=12 ADD  x4, x3, x1   (tests EX/MEM forwarding on x3)
        u_imem.mem[3]  = 32'h00118233;
        // PC=16 SW   x4, 0(x0)
        u_imem.mem[4]  = 32'h00402023;
        // PC=20 LW   x5, 0(x0)
        u_imem.mem[5]  = 32'h00002283;
        // PC=24 ADD  x6, x5, x2   (tests load-use stall on x5)
        u_imem.mem[6]  = 32'h00228333;
        // PC=28 ADDI x7, x0, 1
        u_imem.mem[7]  = 32'h00100393;
        // PC=32 ADDI x8, x0, 1
        u_imem.mem[8]  = 32'h00100413;
        // PC=36 BEQ  x7, x8, +8   (taken: skips mem[10])
        u_imem.mem[9]  = 32'h00838463;
        // PC=40 ADDI x9, x0, 99   (SKIPPED by branch)
        u_imem.mem[10] = 32'h06300493;
        // PC=44 ADDI x9, x0, 77
        u_imem.mem[11] = 32'h04D00493;
        // PC=48 JAL  x10, +8        (x10=52, jumps to PC=56)
        u_imem.mem[12] = 32'h0080056F;
        // PC=52 ADDI x11, x0, 99  (SKIPPED by JAL)
        u_imem.mem[13] = 32'h06300593;
        // PC=56 ADDI x11, x0, 55
        u_imem.mem[14] = 32'h03700593;
        // PC=60 AUIPC x12, 0       (x12=60)
        u_imem.mem[15] = 32'h00000617;
        // PC=64 JALR x13, 13(x12)  (x13=68; 60+13=73 is odd, bit 0 is cleared: jumps to PC=72)
        u_imem.mem[16] = 32'h00D606E7;
        // PC=68 ADDI x14, x0, 99  (SKIPPED by JALR)
        u_imem.mem[17] = 32'h06300713;
        // PC=72 AUIPC x14, 0       (x14 = the PC itself: 72, or 73 if bit 0 was kept)
        u_imem.mem[18] = 32'h00000717;
        // PC=76 JAL  x0, 0          (halt: infinite loop)
        u_imem.mem[19] = 32'h0000006F;
    end

    // -------------------------------------------------------------------------
    // Shorthand for peeking at the register file
    // -------------------------------------------------------------------------
    `define REG(n) u_core.u_decode.u_regfile.regs[n]

    // -------------------------------------------------------------------------
    // Test flow
    // -------------------------------------------------------------------------
    integer pass_count, fail_count;

    task check(input [4:0] reg_num, input [31:0] expected, input string name);
        logic [31:0] actual;
        actual = `REG(reg_num);
        if (actual === expected) begin
            $display("  PASS  %s = %0d", name, actual);
            pass_count++;
        end else begin
            $display("  FAIL  %s : expected %0d, got %0d", name, expected, actual);
            fail_count++;
        end
    endtask

    initial begin
        pass_count = 0;
        fail_count = 0;

        // Hold reset for 3 cycles
        rst_n = 0;
        repeat(3) @(posedge clk);
        rst_n = 1;

        // Run enough cycles for all instructions to complete.
        // 20 instructions + 5-stage pipeline + 1 load-use stall + 6 flush cycles
        // (branch=2 + JAL=2 + JALR=2) + margin = ~60 cycles
        repeat(80) @(posedge clk);

        $display("");
        $display("=== rv32i_core register check ===");
        check( 1, 32'd5,  "x1  (ADDI 5)");
        check( 2, 32'd3,  "x2  (ADDI 3)");
        check( 3, 32'd8,  "x3  (x1+x2, fwd)");
        check( 4, 32'd13, "x4  (x3+x1, EX/MEM fwd)");
        check( 5, 32'd13, "x5  (LW from dmem[0])");
        check( 6, 32'd16, "x6  (x5+x2, load-use stall)");
        check( 7, 32'd1,  "x7  (ADDI 1)");
        check( 8, 32'd1,  "x8  (ADDI 1)");
        check( 9, 32'd77, "x9  (BEQ taken: got 77 not 99)");
        check(10, 32'd52, "x10 (JAL return addr)");
        check(11, 32'd55, "x11 (JAL jumped over 99, got 55)");
        check(12, 32'd60, "x12 (AUIPC, base for JALR)");
        check(13, 32'd68, "x13 (JALR return addr)");
        check(14, 32'd72, "x14 (JALR odd target: bit 0 cleared)");

        $display("");
        if (fail_count == 0)
            $display("ALL %0d TESTS PASSED", pass_count);
        else
            $display("%0d PASSED, %0d FAILED", pass_count, fail_count);
        if (fail_count == 0) $display("RESULT: PASS"); else $display("RESULT: FAIL");
        $display("=================================");
        $finish;
    end

    // Timeout watchdog
    initial begin
        #10000;
        $display("TIMEOUT");
        $display("RESULT: FAIL");
        $finish;
    end

    // Optional: dump waveforms (build with +define+DUMP and verilator --trace)
`ifdef DUMP
    initial begin
        $dumpfile("cpu_core.vcd");
        $dumpvars(0, rv32i_core_tb);
    end
`endif

endmodule
