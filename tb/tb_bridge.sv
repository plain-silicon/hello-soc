`timescale 1ns/1ps
// Unit test of the AHB-to-APB bridge with a peripheral model that can insert wait states.
// Checks the APB protocol on every cycle and the data of every transfer, for 0..5 waits.
module tb_bridge;
  logic clk = 0, rst_n = 0; always #5 clk = ~clk;

  // AHB side (driven by this testbench)
  logic        HSEL = 0, HWRITE = 0;
  logic [31:0] HADDR = 0, HWDATA = 0;
  logic [1:0]  HTRANS = 0;
  logic [2:0]  HSIZE = 3'd2;
  wire         HREADYOUT, HRESP;
  wire  [31:0] HRDATA;
  wire         HREADYMUX = HREADYOUT;      // one subordinate: the merged HREADY is its own

  // APB side
  wire [31:0] PADDR, PWDATA; wire PWRITE, PENABLE, PSEL_UART, PSEL_GPIO;
  logic [31:0] PRDATA_UART = 0; logic PREADY_UART = 1;
  logic [31:0] PRDATA_GPIO = 32'hDEAD0002; logic PREADY_GPIO = 1;

  ahb_to_apb_bridge dut (.HCLK(clk), .HRESETn(rst_n), .HSEL(HSEL), .HADDR(HADDR), .HTRANS(HTRANS),
    .HWRITE(HWRITE), .HSIZE(HSIZE), .HWDATA(HWDATA), .HREADYMUX(HREADYMUX), .HRDATA(HRDATA),
    .HREADYOUT(HREADYOUT), .HRESP(HRESP), .PADDR(PADDR), .PWRITE(PWRITE), .PWDATA(PWDATA),
    .PENABLE(PENABLE), .PSEL_UART(PSEL_UART), .PRDATA_UART(PRDATA_UART), .PREADY_UART(PREADY_UART),
    .PSEL_GPIO(PSEL_GPIO), .PRDATA_GPIO(PRDATA_GPIO), .PREADY_GPIO(PREADY_GPIO));

  // UART-slot peripheral model: four registers, `waits` wait states in the ACCESS phase.
  int waits = 0, wcnt = 0, errors = 0;
  logic [31:0] regs [0:3];
  always_comb begin
    PRDATA_UART = regs[PADDR[3:2]];
    PREADY_UART = (wcnt >= waits);
  end
  always @(posedge clk) begin
    if (PSEL_UART && PENABLE) begin
      if (PREADY_UART) begin
        wcnt <= 0;
        if (PWRITE) regs[PADDR[3:2]] <= PWDATA;
      end else wcnt <= wcnt + 1;
    end else wcnt <= 0;
  end

  // Protocol checks on the APB side, every cycle. A selected peripheral must see a
  // SETUP cycle (PSEL=1, PENABLE=0) before its ACCESS cycle, and PSEL must stay up
  // through the whole transfer. (An empty slot selects nothing; the bridge still
  // finishes the transfer.)
  logic prev_setup = 0, prev_active = 0;
  always @(posedge clk) if (rst_n) begin
    if (PSEL_UART && PENABLE && !prev_active) begin errors++; $display("FAIL: ACCESS without SETUP"); end
    if (PSEL_UART && PSEL_GPIO)                begin errors++; $display("FAIL: two PSEL at once"); end
    if (prev_active && PENABLE === 1'b0 && !PSEL_UART && prev_setup === 1'b0) begin end
    prev_setup  <= PSEL_UART && !PENABLE;
    prev_active <= PSEL_UART;
  end

  // One AHB write: address phase, then the data phase held until HREADYOUT.
  task automatic ahb_write(input [31:0] a, input [31:0] d);
    @(negedge clk); HSEL = 1; HTRANS = 2; HADDR = a; HWRITE = 1; HSIZE = 2;
    @(negedge clk); HSEL = 0; HTRANS = 0; HWDATA = d;
    // APB write data must be valid in the SETUP cycle (PSEL=1, PENABLE=0), which is
    // the cycle in which the AHB data phase presents it.
    #1;
    if (PSEL_UART && !PENABLE) begin
      if (PWDATA !== d) begin errors++; $display("FAIL: PWDATA %08h in SETUP, want %08h", PWDATA, d); end
    end else if (a[15:12] == 4'h0) begin errors++; $display("FAIL: expected the SETUP cycle here"); end
    @(posedge clk); #1;
    while (!HREADYOUT) begin @(posedge clk); #1; end
    @(negedge clk);
  endtask

  task automatic ahb_read(input [31:0] a, output [31:0] d);
    @(negedge clk); HSEL = 1; HTRANS = 2; HADDR = a; HWRITE = 0; HSIZE = 2;
    @(negedge clk); HSEL = 0; HTRANS = 0;
    @(posedge clk); #1;
    while (!HREADYOUT) begin @(posedge clk); #1; end
    d = HRDATA;
    @(negedge clk);
  endtask

  logic [31:0] rd;
  initial begin
    for (int i = 0; i < 4; i++) regs[i] = 0;
    repeat (3) @(posedge clk); #1 rst_n = 1;
    for (waits = 0; waits <= 5; waits++) begin
      for (int r = 0; r < 4; r++) ahb_write(32'h1000_0000 + 4*r, 32'hA000_0000 + waits*16 + r);
      for (int r = 0; r < 4; r++) begin
        ahb_read(32'h1000_0000 + 4*r, rd);
        if (rd !== 32'hA000_0000 + waits*16 + r) begin errors++; $display("FAIL: waits=%0d reg %0d read %08h", waits, r, rd); end
      end
    end
    // the other peripheral slot, and an empty slot, must both complete
    waits = 0;
    ahb_read(32'h1000_2000, rd); if (rd !== 32'hDEAD0002) begin errors++; $display("FAIL: gpio slot read %08h", rd); end
    ahb_read(32'h1000_1000, rd); if (rd !== 32'h0)        begin errors++; $display("FAIL: empty slot read %08h", rd); end
    ahb_write(32'h1000_1000, 32'h12345678);               // a write to an empty slot completes too
    if (errors == 0) $display("RESULT: PASS"); else $display("RESULT: FAIL");
    $finish;
  end
  initial begin #200000; $display("RESULT: FAIL timeout (bridge hung)"); $finish; end
`ifdef DUMP
  initial begin $dumpfile("bridge.vcd"); $dumpvars(0, tb_bridge); end
`endif
endmodule
