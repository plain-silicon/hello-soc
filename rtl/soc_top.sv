// SoC top level: the complete system of this book.
//
//   core --(direct)-- instruction SRAM
//     |
//   AHB manager --- AHB-Lite interconnect --+-- data SRAM (subordinate 0)
//                                           +-- APB bridge (subordinate 1) -- UART, GPIO
//
// Memory map:
//   0x0000_0000  instruction SRAM, 4 KB (read by the core directly, not through the bus)
//   0x0001_0000  data SRAM, 4 KB
//   0x1000_0000  UART      0x1000_2000  GPIO       (4 KB window each)
//
// The only pins are the UART pair and the eight GPIO pads.

module soc_top #(
    parameter int    CLK_FREQ  = 50_000_000,
    parameter int    BAUD_RATE = 115_200,
    parameter string IMEM_INIT = ""          // program file for the instruction SRAM
) (
    input  logic       clk,
    input  logic       rst_n,

    output logic       uart_tx,
    input  logic       uart_rx,

    output logic [7:0] gpio_out,
    output logic [7:0] gpio_oe,
    input  logic [7:0] gpio_in
);

    // ---------------------------------------------------------------- core
    logic [31:0] imem_addr, imem_data;
    logic [31:0] dmem_addr, dmem_wr_data, dmem_rd_data;
    logic [3:0]  dmem_wr_en;
    logic        dmem_rd_en, mem_stall;

    rv32i_core u_core (
        .clk          (clk),
        .rst_n        (rst_n),
        .mem_stall    (mem_stall),
        .imem_addr    (imem_addr),
        .imem_data    (imem_data),
        .dmem_addr    (dmem_addr),
        .dmem_wr_data (dmem_wr_data),
        .dmem_wr_en   (dmem_wr_en),
        .dmem_rd_en   (dmem_rd_en),
        .dmem_rd_data (dmem_rd_data)
    );

    instr_sram #(.INIT_FILE(IMEM_INIT)) u_imem (
        .addr (imem_addr),
        .data (imem_data)
    );

    // ---------------------------------------------------------------- bus
    logic [31:0] haddr, hwdata, hrdata;
    logic [1:0]  htrans;
    logic [2:0]  hsize, hburst;
    logic        hwrite, hready, hresp;

    cpu_ahb_manager u_manager (
        .HCLK         (clk),
        .HRESETn      (rst_n),
        .dmem_addr    (dmem_addr),
        .dmem_wr_data (dmem_wr_data),
        .dmem_wr_en   (dmem_wr_en),
        .dmem_rd_en   (dmem_rd_en),
        .dmem_rd_data (dmem_rd_data),
        .mem_stall    (mem_stall),
        .HADDR        (haddr),
        .HTRANS       (htrans),
        .HWRITE       (hwrite),
        .HSIZE        (hsize),
        .HBURST       (hburst),
        .HWDATA       (hwdata),
        .HRDATA       (hrdata),
        .HREADY       (hready),
        .HRESP        (hresp)
    );

    logic        hsel_s0, hready_s0, hreadyout_s0, hresp_s0, hwrite_s0;
    logic [31:0] haddr_s0, hwdata_s0, hrdata_s0;
    logic [1:0]  htrans_s0;
    logic [2:0]  hsize_s0;
    logic        hsel_s1, hready_s1, hreadyout_s1, hresp_s1, hwrite_s1;
    logic [31:0] haddr_s1, hwdata_s1, hrdata_s1;
    logic [1:0]  htrans_s1;
    logic [2:0]  hsize_s1;

    ahb_interconnect u_interconnect (
        .HCLK         (clk),
        .HRESETn      (rst_n),
        .HADDR        (haddr),
        .HTRANS       (htrans),
        .HWRITE       (hwrite),
        .HSIZE        (hsize),
        .HBURST       (hburst),
        .HWDATA       (hwdata),
        .HRDATA       (hrdata),
        .HREADY       (hready),
        .HRESP        (hresp),
        .HSEL_S0      (hsel_s0),
        .HADDR_S0     (haddr_s0),
        .HTRANS_S0    (htrans_s0),
        .HWRITE_S0    (hwrite_s0),
        .HSIZE_S0     (hsize_s0),
        .HWDATA_S0    (hwdata_s0),
        .HREADY_S0    (hready_s0),
        .HRDATA_S0    (hrdata_s0),
        .HREADYOUT_S0 (hreadyout_s0),
        .HRESP_S0     (hresp_s0),
        .HSEL_S1      (hsel_s1),
        .HADDR_S1     (haddr_s1),
        .HTRANS_S1    (htrans_s1),
        .HWRITE_S1    (hwrite_s1),
        .HSIZE_S1     (hsize_s1),
        .HWDATA_S1    (hwdata_s1),
        .HREADY_S1    (hready_s1),
        .HRDATA_S1    (hrdata_s1),
        .HREADYOUT_S1 (hreadyout_s1),
        .HRESP_S1     (hresp_s1)
    );

    // -------------------------------------------------- subordinate 0: data SRAM
    ahb_sram_subordinate u_dmem (
        .HCLK      (clk),
        .HRESETn   (rst_n),
        .HSEL      (hsel_s0),
        .HADDR     (haddr_s0),
        .HTRANS    (htrans_s0),
        .HWRITE    (hwrite_s0),
        .HSIZE     (hsize_s0),
        .HWDATA    (hwdata_s0),
        .HREADY    (hready_s0),
        .HRDATA    (hrdata_s0),
        .HREADYOUT (hreadyout_s0),
        .HRESP     (hresp_s0)
    );

    // ---------------------------------------- subordinate 1: APB bridge + peripherals
    logic [31:0] paddr, pwdata;
    logic        pwrite, penable;
    logic        psel_uart, pready_uart, psel_gpio, pready_gpio;
    logic [31:0] prdata_uart, prdata_gpio;

    ahb_to_apb_bridge u_bridge (
        .HCLK        (clk),
        .HRESETn     (rst_n),
        .HSEL        (hsel_s1),
        .HADDR       (haddr_s1),
        .HTRANS      (htrans_s1),
        .HWRITE      (hwrite_s1),
        .HSIZE       (hsize_s1),
        .HWDATA      (hwdata_s1),
        .HREADYMUX   (hready_s1),
        .HRDATA      (hrdata_s1),
        .HREADYOUT   (hreadyout_s1),
        .HRESP       (hresp_s1),
        .PADDR       (paddr),
        .PWRITE      (pwrite),
        .PWDATA      (pwdata),
        .PENABLE     (penable),
        .PSEL_UART   (psel_uart),
        .PRDATA_UART (prdata_uart),
        .PREADY_UART (pready_uart),
        .PSEL_GPIO   (psel_gpio),
        .PRDATA_GPIO (prdata_gpio),
        .PREADY_GPIO (pready_gpio)
    );

    uart #(.CLK_FREQ(CLK_FREQ), .BAUD_RATE(BAUD_RATE)) u_uart (
        .PCLK    (clk),
        .PRESETn (rst_n),
        .PSEL    (psel_uart),
        .PENABLE (penable),
        .PWRITE  (pwrite),
        .PADDR   (paddr),
        .PWDATA  (pwdata),
        .PRDATA  (prdata_uart),
        .PREADY  (pready_uart),
        .uart_tx (uart_tx),
        .uart_rx (uart_rx)
    );

    gpio u_gpio (
        .PCLK     (clk),
        .PRESETn  (rst_n),
        .PSEL     (psel_gpio),
        .PENABLE  (penable),
        .PWRITE   (pwrite),
        .PADDR    (paddr),
        .PWDATA   (pwdata),
        .PRDATA   (prdata_gpio),
        .PREADY   (pready_gpio),
        .gpio_out (gpio_out),
        .gpio_oe  (gpio_oe),
        .gpio_in  (gpio_in)
    );

endmodule
