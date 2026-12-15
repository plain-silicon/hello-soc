`timescale 1ns/1ps
// Whole-SoC testbench. Runs a program on the full system and watches the pins.
//   +hex=<file>             program for the instruction SRAM
//   +expect_uart=<string>   text the program must send out of the UART (optional)
//   +loopback               wire uart_tx back to uart_rx
//   +gpio_ext=<hex>         value the outside world drives onto the gpio pads
//   +dhex=<file>            image for the data SRAM (constants and initialised variables), optional
//   +dmem_fill=<hex>        fill the data SRAM with this word before loading (default 0): real SRAM is not zero
//   +inject=<hex>           the outside world sends this byte to the UART receiver (115200 baud)
//   +expect_gpio=<hex>      the value gpio_out must hold, on the pins whose gpio_oe is set, at the end
//   +timeout_ns=<n>         give up after n nanoseconds of simulated time (default 50000000, which is 2.5 million cycles)
// The program reports through the last word of the data SRAM (0x0001_0FFC):
//   1 = pass, >= 2 = failed check number.
module tb_soc;
  localparam int CLK_FREQ = 50_000_000, BAUD = 115_200;
  localparam int BIT_CYC  = CLK_FREQ / BAUD;             // 434 clock cycles per UART bit

  logic clk = 0, rst_n = 0;
  always #10 clk = ~clk;                                  // 50 MHz

  string hex, dhex, expect_uart = "";
  logic [31:0] dmem_fill = 32'h0;
  logic uart_tx, uart_rx = 1'b1;
  logic [7:0] gpio_out, gpio_oe, gpio_in, gpio_ext = 8'h00;
  bit loopback = 0;
  int unsigned timeout_ns = 50_000_000;
  logic [7:0] inject_byte; bit inject = 0; logic [7:0] expect_gpio; bit check_gpio = 0;

  // The pad: an enabled output drives the pin, otherwise the outside world does.
  assign gpio_in = (gpio_oe & gpio_out) | (~gpio_oe & gpio_ext);
  wire uart_rx_w = loopback ? uart_tx : uart_rx;

  soc_top #(.CLK_FREQ(CLK_FREQ), .BAUD_RATE(BAUD)) u_soc (
    .clk(clk), .rst_n(rst_n),
    .uart_tx(uart_tx), .uart_rx(uart_rx_w),
    .gpio_out(gpio_out), .gpio_oe(gpio_oe), .gpio_in(gpio_in));

  initial begin
    if (!$value$plusargs("hex=%s", hex)) begin $display("no +hex"); $display("RESULT: FAIL"); $finish; end
    void'($value$plusargs("expect_uart=%s", expect_uart));
    void'($value$plusargs("gpio_ext=%h", gpio_ext));
    void'($value$plusargs("timeout_ns=%d", timeout_ns));
    loopback = $test$plusargs("loopback");
    if ($value$plusargs("inject=%h", inject_byte)) inject = 1;
    if ($value$plusargs("expect_gpio=%h", expect_gpio)) check_gpio = 1;
    void'($value$plusargs("dmem_fill=%h", dmem_fill));
    for (int i = 0; i < 1024; i++) u_soc.u_imem.mem[i] = 32'h0000_0013;
    for (int i = 0; i < 1023; i++) u_soc.u_dmem.u_mem.mem[i] = dmem_fill;
    u_soc.u_dmem.u_mem.mem[1023] = 32'h0;                     // the verdict word starts empty
    $readmemh(hex, u_soc.u_imem.mem);
    if ($value$plusargs("dhex=%s", dhex)) begin
      $readmemh(dhex, u_soc.u_dmem.u_mem.mem);
      u_soc.u_dmem.u_mem.mem[1023] = 32'h0;
    end
  end

  // The outside world sends one byte into the UART receiver: start bit, 8 data bits
  // least significant first, stop bit.
  initial begin
    uart_rx = 1'b1;
    wait (rst_n);
    if (inject) begin
      repeat (2000) @(posedge clk);
      uart_rx = 1'b0; repeat (BIT_CYC) @(posedge clk);
      for (int i = 0; i < 8; i++) begin uart_rx = inject_byte[i]; repeat (BIT_CYC) @(posedge clk); end
      uart_rx = 1'b1; repeat (BIT_CYC) @(posedge clk);
    end
  end

  // UART monitor: find each start bit, sample the middle of every bit.
  string uart_text = "";
  initial begin
    forever begin
      @(negedge uart_tx);
      repeat (BIT_CYC / 2) @(posedge clk);
      if (uart_tx === 1'b0) begin
        logic [7:0] b;
        for (int i = 0; i < 8; i++) begin
          repeat (BIT_CYC) @(posedge clk);
          b[i] = uart_tx;
        end
        repeat (BIT_CYC) @(posedge clk);                  // stop bit
        uart_text = {uart_text, string'(b)};
      end
    end
  end


  // Every low run on uart_tx (a start bit, or zero data bits, followed by 1) must be a whole
  // number of bit times. A UART whose bit time is one cycle short produces runs that are not.
  // (High runs are not checked: they include any idle gap. Skipped in loopback runs, where the
  // program may change the baud rate.)
  int unsigned last_edge_cyc = 0, uart_cycles = 0, uart_timing_errors = 0;
  logic uart_prev = 1'b1;
  always @(posedge clk) if (rst_n) begin
    uart_cycles <= uart_cycles + 1;
    if (uart_tx !== uart_prev) begin
      if (!loopback && uart_prev === 1'b0 && last_edge_cyc != 0 && ((uart_cycles - last_edge_cyc) % BIT_CYC) != 0) begin
        uart_timing_errors++;
        $display("FAIL: uart_tx low for %0d cycles, not a multiple of %0d", uart_cycles - last_edge_cyc, BIT_CYC);
      end
      last_edge_cyc <= uart_cycles; uart_prev <= uart_tx;
    end
  end

  // Protocol checks on the AHB-Lite bus, every cycle.
  int bus_errors = 0, hready_low = 0;
  always @(posedge clk) if (rst_n) begin
    if (u_soc.htrans[1]) begin                            // an address phase
      if ((u_soc.hsize == 3'd1 && u_soc.haddr[0]) ||
          (u_soc.hsize == 3'd2 && u_soc.haddr[1:0] != 2'b00)) begin
        bus_errors++; $display("FAIL: HADDR %08h not aligned to HSIZE %0d", u_soc.haddr, u_soc.hsize);
      end
    end
    hready_low <= (u_soc.hready === 1'b0) ? hready_low + 1 : 0;
    if (hready_low == 64) begin bus_errors++; $display("FAIL: HREADY low for 64 cycles, bus hung"); end
    if (u_soc.hresp)      begin bus_errors++; $display("FAIL: unexpected HRESP error response"); end
  end

  // Finish when the program writes its verdict.
  int cycles = 0;
  always @(posedge clk) begin
    if (rst_n) cycles <= cycles + 1;
    if (u_soc.u_dmem.u_mem.mem[1023] != 32'h0) begin
      automatic int errors = bus_errors + uart_timing_errors;
      if (u_soc.u_dmem.u_mem.mem[1023] != 32'd1) begin
        errors++; $display("FAIL: program reported check %0d", u_soc.u_dmem.u_mem.mem[1023]);
      end
      if (check_gpio && ((gpio_out & gpio_oe) !== (expect_gpio & gpio_oe) || gpio_oe === 8'h00)) begin
        errors++; $display("FAIL: gpio_out=%02h gpio_oe=%02h, expected out=%02h", gpio_out, gpio_oe, expect_gpio);
      end
      if (expect_uart != "") begin
        // allow the last character a moment to finish leaving the pin
        repeat (12 * BIT_CYC) @(posedge clk);
        if (uart_text != expect_uart) begin
          errors++; $display("FAIL: uart sent \"%s\", expected \"%s\"", uart_text, expect_uart);
        end
      end
      if (errors == 0) $display("RESULT: PASS  (%0d cycles, uart=\"%s\")", cycles, uart_text);
      else             $display("RESULT: FAIL");
      $finish;
    end
  end

  initial begin
    repeat (4) @(posedge clk); #1 rst_n = 1;
    #(timeout_ns); $display("RESULT: FAIL  timeout (uart so far: \"%s\")", uart_text); $finish;
  end
`ifdef DUMP
  initial begin $dumpfile("soc.vcd"); $dumpvars(0, tb_soc); end
`endif
endmodule
