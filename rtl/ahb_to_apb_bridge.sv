// AHB-Lite to APB Bridge
//
// One AHB-Lite subordinate port in, two APB peripheral ports out. The peripheral is
// chosen from PADDR[15:12] (each peripheral has a 4 KB window):
//   PSEL_UART : slot 0, base 0x1000_0000
//   PSEL_GPIO : slot 2, base 0x1000_2000
// An address in any other slot selects nothing; the bridge still completes the
// transfer (reads return zero), so a stray access never hangs the bus.
//
// APB transfer, two cycles at least:
//   SETUP : PSEL = 1, PENABLE = 0   address, direction, write data presented
//   ACCESS: PSEL = 1, PENABLE = 1   the peripheral completes by driving PREADY = 1
//
// On the AHB side HREADYOUT = 0 during SETUP and ACCESS and 1 when the transfer is
// done. That holds the AHB manager, and through it the core, until the peripheral
// has answered.

module ahb_to_apb_bridge (
    input  logic        HCLK,
    input  logic        HRESETn,

    // AHB-Lite subordinate port (from the interconnect)
    input  logic        HSEL,
    input  logic [31:0] HADDR,
    input  logic [1:0]  HTRANS,
    input  logic        HWRITE,
    input  logic [2:0]  HSIZE,
    input  logic [31:0] HWDATA,
    input  logic        HREADYMUX,   // the merged HREADY from the interconnect
    output logic [31:0] HRDATA,
    output logic        HREADYOUT,
    output logic        HRESP,

    // APB manager port, shared by all peripherals
    output logic [31:0] PADDR,
    output logic        PWRITE,
    output logic [31:0] PWDATA,
    output logic        PENABLE,

    // Per-peripheral select, read data and ready
    output logic        PSEL_UART,
    input  logic [31:0] PRDATA_UART,
    input  logic        PREADY_UART,
    output logic        PSEL_GPIO,
    input  logic [31:0] PRDATA_GPIO,
    input  logic        PREADY_GPIO
);

    typedef enum logic [1:0] { IDLE, SETUP, ACCESS } state_t;
    state_t state;

    // The address and direction arrive in the AHB address phase and are held for
    // the whole APB transfer.
    logic [31:0] lat_addr;
    logic        lat_write;
    logic [31:0] lat_wdata;

    logic pready_sel;

    logic ahb_active;
    assign ahb_active = HSEL && HTRANS[1] && HREADYMUX;

    always_ff @(posedge HCLK or negedge HRESETn) begin
        if (!HRESETn) begin
            state     <= IDLE;
            lat_addr  <= 32'h0;
            lat_write <= 1'b0;
            lat_wdata <= 32'h0;
        end else begin
            case (state)
                IDLE: begin
                    if (ahb_active) begin
                        lat_addr  <= HADDR;
                        lat_write <= HWRITE;
                        state     <= SETUP;
                    end
                end

                SETUP: begin
                    // The AHB data phase is this cycle: HWDATA is valid now.
                    lat_wdata <= HWDATA;
                    state     <= ACCESS;
                end

                ACCESS: begin
                    if (pready_sel) begin
                        if (ahb_active) begin     // back-to-back transfer
                            lat_addr  <= HADDR;
                            lat_write <= HWRITE;
                            state     <= SETUP;
                        end else
                            state <= IDLE;
                    end
                    // PREADY low: stay in ACCESS (slow peripheral)
                end

                default: state <= IDLE;
            endcase
        end
    end

    // Peripheral select from the latched address
    logic sel_uart, sel_gpio, active;
    assign active   = (state == SETUP || state == ACCESS);
    assign sel_uart = (lat_addr[15:12] == 4'h0);
    assign sel_gpio = (lat_addr[15:12] == 4'h2);

    assign PSEL_UART = sel_uart && active;
    assign PSEL_GPIO = sel_gpio && active;

    assign PADDR   = lat_addr;
    assign PWRITE  = lat_write;
    assign PENABLE = (state == ACCESS);
    // The write data is valid from the SETUP cycle: pass it straight through then,
    // and use the latched copy during ACCESS.
    assign PWDATA  = (state == SETUP) ? HWDATA : lat_wdata;

    // Ready and read data from the selected peripheral. An empty slot answers
    // immediately with zero.
    always_comb begin
        pready_sel = 1'b1;
        HRDATA     = 32'h0;
        if (sel_uart)      begin pready_sel = PREADY_UART; HRDATA = PRDATA_UART; end
        else if (sel_gpio) begin pready_sel = PREADY_GPIO; HRDATA = PRDATA_GPIO; end
    end

    assign HREADYOUT = (state == IDLE) || (state == ACCESS && pready_sel);
    assign HRESP     = 1'b0;

endmodule
