// 8-pin GPIO
// The register file is in gpio_apb_regs.sv.
//
// gpio_out and gpio_oe go to the pad: gpio_oe = 1 means "drive the pin with
// gpio_out". The pad itself (tri-state driver, pull, drive strength, protection)
// is outside this design.
//
// gpio_in comes from outside the chip and has no relationship to the clock, so it
// passes through a two-flop synchronizer before the core can read it.

module gpio (
    input  logic        PCLK,
    input  logic        PRESETn,

    // APB port (passed through to the register file)
    input  logic        PSEL,
    input  logic        PENABLE,
    input  logic        PWRITE,
    input  logic [31:0] PADDR,
    input  logic [31:0] PWDATA,
    output logic [31:0] PRDATA,
    output logic        PREADY,

    // Pad interface
    output logic [7:0]  gpio_out,
    output logic [7:0]  gpio_oe,
    input  logic [7:0]  gpio_in
);

    logic [7:0] dir_reg, data_reg;

    // Two-flop synchronizer for the asynchronous input pins
    logic [7:0] in_sync1, in_sync2;
    always_ff @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn) begin
            in_sync1 <= 8'h0;
            in_sync2 <= 8'h0;
        end else begin
            in_sync1 <= gpio_in;
            in_sync2 <= in_sync1;
        end
    end

    // pin_state: an output pin reads back what was written; an input pin reads
    // the (synchronized) pad value.
    wire [7:0] pin_state = (dir_reg & data_reg) | (~dir_reg & in_sync2);

    gpio_apb_regs u_regs (
        .PCLK      (PCLK),
        .PRESETn   (PRESETn),
        .PSEL      (PSEL),
        .PENABLE   (PENABLE),
        .PWRITE    (PWRITE),
        .PADDR     (PADDR),
        .PWDATA    (PWDATA),
        .PRDATA    (PRDATA),
        .PREADY    (PREADY),
        .dir_reg   (dir_reg),
        .data_reg  (data_reg),
        .pin_state (pin_state)
    );

    assign gpio_out = data_reg;
    assign gpio_oe  = dir_reg;

endmodule
