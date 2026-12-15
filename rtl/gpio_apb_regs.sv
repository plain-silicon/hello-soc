// GPIO APB register file
//
// Offset  Register   Access  Description
// 0x00    DIR        R/W     per-pin direction: 1=output, 0=input
// 0x04    DATA       R/W     write: output value; read: pin state

module gpio_apb_regs (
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

    // Outputs to gpio.sv
    output logic [7:0]  dir_reg,
    output logic [7:0]  data_reg,

    // Input from gpio.sv for read-back
    input  logic [7:0]  pin_state
);

    always_ff @(posedge PCLK or negedge PRESETn) begin
        if (!PRESETn) begin
            dir_reg  <= 8'h0;
            data_reg <= 8'h0;
        end else if (PSEL && PENABLE && PWRITE) begin
            case (PADDR[3:2])
                2'b00: dir_reg  <= PWDATA[7:0];
                2'b01: data_reg <= PWDATA[7:0];
                default: ;
            endcase
        end
    end

    always_comb begin
        PRDATA = 32'h0;
        case (PADDR[3:2])
            2'b00: PRDATA = {24'h0, dir_reg};
            2'b01: PRDATA = {24'h0, pin_state};
            default: ;
        endcase
    end

    assign PREADY = 1'b1;

endmodule
