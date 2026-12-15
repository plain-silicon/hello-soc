// UART APB register file
//
// Offset  Register  Access  Description
// 0x00    TX_DATA   W       byte to transmit; write triggers tx_load pulse
// 0x04    STATUS    R       bit0=tx_busy, bit1=rx_valid
// 0x08    RX_DATA   R       received byte; read pulses rx_rd to clear rx_valid
// 0x0C    BAUD_DIV  R/W     cycles_per_bit (default 434 = 50MHz/115200)

module uart_apb_regs #(
    parameter int CLK_FREQ  = 50_000_000,
    parameter int BAUD_RATE = 115_200
) (
    input  logic        PCLK,
    input  logic        PRESETn,

    // APB subordinate port
    input  logic        PSEL,
    input  logic        PENABLE,
    input  logic        PWRITE,
    input  logic [31:0] PADDR,
    input  logic [31:0] PWDATA,
    output logic [31:0] PRDATA,
    output logic        PREADY,

    // Outputs to uart.sv
    output logic        tx_load,       // pulse: CPU wrote TX_DATA
    output logic [7:0]  tx_data,
    output logic [15:0] baud_div,

    // Inputs from uart.sv
    input  logic        tx_busy,
    input  logic        rx_valid,
    input  logic [7:0]  rx_data,

    // Pulse to uart.sv: CPU read RX_DATA, clear rx_valid
    output logic        rx_rd
);

    always_ff @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn) begin
            tx_data  <= 8'h0;
            baud_div <= 16'(CLK_FREQ / BAUD_RATE);
            tx_load  <= 1'b0;
        end else begin
            tx_load <= 1'b0;
            if (PSEL && PENABLE && PWRITE) begin
                case (PADDR[3:2])
                    2'b00: begin tx_data <= PWDATA[7:0]; tx_load <= 1'b1; end
                    2'b11: baud_div <= PWDATA[15:0];
                    default: ;
                endcase
            end
        end
    end

    assign rx_rd = PSEL && PENABLE && !PWRITE && (PADDR[3:2] == 2'b10);

    always_comb begin
        PRDATA = 32'h0;
        case (PADDR[3:2])
            2'b00: PRDATA = {24'h0, tx_data};
            2'b01: PRDATA = {30'h0, rx_valid, tx_busy};
            2'b10: PRDATA = {24'h0, rx_data};
            2'b11: PRDATA = {16'h0, baud_div};
        endcase
    end

    assign PREADY = 1'b1;

endmodule
