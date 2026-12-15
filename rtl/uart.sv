// UART -- TX and RX engines
// Register file is in uart_apb_regs.sv (instantiated here).
//
// TX: loads {stop=1, data[7:0], start=0} into 10-bit shift reg, shifts LSB first.
// RX: 2-FF synchronizer on uart_rx, detects start bit falling edge,
//     samples 8 data bits at mid-period intervals.

module uart #(
    parameter int CLK_FREQ  = 50_000_000,
    parameter int BAUD_RATE = 115_200
) (
    input  logic        PCLK,
    input  logic        PRESETn,

    // APB port (passed through to register file)
    input  logic        PSEL,
    input  logic        PENABLE,
    input  logic        PWRITE,
    input  logic [31:0] PADDR,
    input  logic [31:0] PWDATA,
    output logic [31:0] PRDATA,
    output logic        PREADY,

    // UART pins
    output logic        uart_tx,
    input  logic        uart_rx
);

    // -------------------------------------------------------------------------
    // Register file
    // -------------------------------------------------------------------------
    logic        tx_load, rx_rd;
    logic [7:0]  tx_data_reg, rx_data_reg;
    logic [15:0] baud_div;
    logic        tx_busy, rx_valid;

    uart_apb_regs #(
        .CLK_FREQ  (CLK_FREQ),
        .BAUD_RATE (BAUD_RATE)
    ) u_regs (
        .PCLK     (PCLK),
        .PRESETn  (PRESETn),
        .PSEL     (PSEL),
        .PENABLE  (PENABLE),
        .PWRITE   (PWRITE),
        .PADDR    (PADDR),
        .PWDATA   (PWDATA),
        .PRDATA   (PRDATA),
        .PREADY   (PREADY),
        .tx_load  (tx_load),
        .tx_data  (tx_data_reg),
        .baud_div (baud_div),
        .tx_busy  (tx_busy),
        .rx_valid (rx_valid),
        .rx_data  (rx_data_reg),
        .rx_rd    (rx_rd)
    );

    // -------------------------------------------------------------------------
    // TX engine
    // -------------------------------------------------------------------------
    logic [9:0]  tx_shift;
    logic [3:0]  tx_bit_cnt;
    logic [15:0] tx_baud_cnt;

    always_ff @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn) begin
            uart_tx     <= 1'b1;
            tx_busy     <= 1'b0;
            tx_shift    <= 10'h0;
            tx_bit_cnt  <= 4'h0;
            tx_baud_cnt <= 16'h0;
        end else begin
            if (!tx_busy) begin
                uart_tx <= 1'b1;
                if (tx_load) begin
                    tx_shift    <= {1'b1, tx_data_reg, 1'b0};
                    tx_bit_cnt  <= 4'd0;
                    tx_baud_cnt <= 16'd0;
                    tx_busy     <= 1'b1;
                end
            end else begin
                if (tx_baud_cnt == baud_div - 1) begin
                    tx_baud_cnt <= 16'd0;
                    uart_tx     <= tx_shift[0];
                    tx_shift    <= {1'b1, tx_shift[9:1]};
                    if (tx_bit_cnt == 4'd9)
                        tx_busy <= 1'b0;
                    else
                        tx_bit_cnt <= tx_bit_cnt + 1'b1;
                end else begin
                    tx_baud_cnt <= tx_baud_cnt + 1'b1;
                end
            end
        end
    end

    // -------------------------------------------------------------------------
    // RX engine -- 2-FF synchronizer + start-bit detect + sampling
    // -------------------------------------------------------------------------
    logic        rx_sync, rx_sync2;
    logic        rx_active;
    logic        rx_mid;       // start bit confirmed at its middle
    logic [9:0]  rx_shift;
    logic [3:0]  rx_bit_cnt;
    logic [15:0] rx_baud_cnt;

    always_ff @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn) begin
            rx_sync  <= 1'b1;
            rx_sync2 <= 1'b1;
        end else begin
            rx_sync  <= uart_rx;
            rx_sync2 <= rx_sync;
        end
    end

    always_ff @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn) begin
            rx_active   <= 1'b0;
            rx_mid      <= 1'b0;
            rx_valid    <= 1'b0;
            rx_data_reg <= 8'h0;
            rx_shift    <= 10'h0;
            rx_bit_cnt  <= 4'h0;
            rx_baud_cnt <= 16'h0;
        end else begin
            if (rx_rd) rx_valid <= 1'b0;

            if (!rx_active) begin
                if (!rx_sync2) begin
                    rx_active   <= 1'b1;
                    rx_mid      <= 1'b0;
                    rx_baud_cnt <= 16'd0;
                    rx_bit_cnt  <= 4'd0;
                end
            end else begin
                if (!rx_mid && rx_baud_cnt == (baud_div >> 1) - 1) begin
                    // middle of the start bit: still low means a real start;
                    // restart the count so every later sample is mid-bit
                    if (rx_sync2) rx_active <= 1'b0;  // false start
                    rx_mid      <= 1'b1;
                    rx_baud_cnt <= 16'd0;
                end else if (rx_baud_cnt == baud_div - 1) begin
                    rx_baud_cnt <= 16'd0;
                    rx_bit_cnt  <= rx_bit_cnt + 1'b1;
                    rx_shift    <= {rx_sync2, rx_shift[9:1]};
                    if (rx_bit_cnt == 4'd8) begin
                        rx_data_reg <= rx_shift[9:2];
                        rx_valid    <= 1'b1;
                        rx_active   <= 1'b0;
                    end
                end else begin
                    rx_baud_cnt <= rx_baud_cnt + 1'b1;
                end
            end
        end
    end

endmodule
