// AHB-Lite Interconnect: one manager, two subordinates
//
// Memory map:
//   0x0001_0000 - 0x0001_0FFF  Data SRAM   (subordinate 0)
//   0x1000_0000 - 0x1000_FFFF  APB bridge  (subordinate 1: the peripherals)
//
// AHB is pipelined: the address phase picks a subordinate, the data phase follows in
// the next cycle. `sel_r` remembers which subordinate was picked, so the data phase
// knows whose HRDATA, HREADY and HRESP to pass back.
//
// Default subordinate: an address that matches no subordinate is answered with HREADY = 1,
// HRDATA = 0 and an OKAY response, so a stray access never hangs the bus.

module ahb_interconnect (
    input  logic        HCLK,
    input  logic        HRESETn,

    // Manager port (from cpu_ahb_manager)
    input  logic [31:0] HADDR,
    input  logic [1:0]  HTRANS,
    input  logic        HWRITE,
    input  logic [2:0]  HSIZE,
    input  logic [2:0]  HBURST,
    input  logic [31:0] HWDATA,
    output logic [31:0] HRDATA,
    output logic        HREADY,
    output logic        HRESP,

    // Subordinate 0: Data SRAM
    output logic        HSEL_S0,
    output logic [31:0] HADDR_S0,
    output logic [1:0]  HTRANS_S0,
    output logic        HWRITE_S0,
    output logic [2:0]  HSIZE_S0,
    output logic [31:0] HWDATA_S0,
    output logic        HREADY_S0,
    input  logic [31:0] HRDATA_S0,
    input  logic        HREADYOUT_S0,
    input  logic        HRESP_S0,

    // Subordinate 1: APB bridge
    output logic        HSEL_S1,
    output logic [31:0] HADDR_S1,
    output logic [1:0]  HTRANS_S1,
    output logic        HWRITE_S1,
    output logic [2:0]  HSIZE_S1,
    output logic [31:0] HWDATA_S1,
    output logic        HREADY_S1,
    input  logic [31:0] HRDATA_S1,
    input  logic        HREADYOUT_S1,
    input  logic        HRESP_S1
);

    // Address decode (address phase). One-hot: bit 0 = subordinate 0, bit 1 = subordinate 1.
    logic [1:0] sel;

    always_comb begin
        sel = 2'b00;
        if      (HADDR[31:12] == 20'h00010) sel = 2'b01;  // Data SRAM, 4 KB
        else if (HADDR[31:16] == 16'h1000)  sel = 2'b10;  // APB bridge, 64 KB
    end

    // Which subordinate owns the data phase. Updated whenever a transfer completes.
    logic [1:0] sel_r;

    always_ff @(posedge HCLK or negedge HRESETn) begin
        if (!HRESETn)    sel_r <= 2'b00;
        else if (HREADY) sel_r <= sel;
    end

    // Every subordinate sees the manager's signals; HSEL says which one is addressed.
    assign HSEL_S0 = sel[0];   assign HSEL_S1 = sel[1];

    assign HADDR_S0  = HADDR;  assign HADDR_S1  = HADDR;
    assign HTRANS_S0 = HTRANS; assign HTRANS_S1 = HTRANS;
    assign HWRITE_S0 = HWRITE; assign HWRITE_S1 = HWRITE;
    assign HSIZE_S0  = HSIZE;  assign HSIZE_S1  = HSIZE;
    assign HWDATA_S0 = HWDATA; assign HWDATA_S1 = HWDATA;

    // The merged HREADY is fed back to every subordinate.
    assign HREADY_S0 = HREADY;
    assign HREADY_S1 = HREADY;

    // Response from the subordinate that owns the data phase.
    always_comb begin
        case (sel_r)
            2'b01:   begin HRDATA = HRDATA_S0; HREADY = HREADYOUT_S0; HRESP = HRESP_S0; end
            2'b10:   begin HRDATA = HRDATA_S1; HREADY = HREADYOUT_S1; HRESP = HRESP_S1; end
            default: begin HRDATA = 32'h0;     HREADY = 1'b1;         HRESP = 1'b0;     end
        endcase
    end

endmodule
