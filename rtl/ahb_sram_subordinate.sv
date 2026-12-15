// AHB-Lite subordinate wrapper around the data SRAM.
//
// The SRAM wants address, write data and byte enables in the same cycle. AHB
// delivers them one phase apart: the address and control arrive in the address
// phase, the write data in the data phase after it. So the address, direction
// and size are latched in the address phase, and the SRAM is driven one cycle
// later, when the write data is valid.
//
// The byte enables come from the transfer size (HSIZE) and the low address bits,
// so a byte or halfword write changes only the bytes it names.

module ahb_sram_subordinate #(
    parameter int DEPTH = 1024
) (
    input  logic        HCLK,
    input  logic        HRESETn,

    input  logic        HSEL,
    input  logic [31:0] HADDR,
    input  logic [1:0]  HTRANS,
    input  logic        HWRITE,
    input  logic [2:0]  HSIZE,
    input  logic [31:0] HWDATA,
    input  logic        HREADY,      // the merged HREADY from the interconnect
    output logic [31:0] HRDATA,
    output logic        HREADYOUT,
    output logic        HRESP
);

    // A transfer starts in this cycle's address phase when we are selected, the
    // manager says NONSEQ, and the previous transfer has finished.
    logic ahb_active;
    assign ahb_active = HSEL && HTRANS[1] && HREADY;

    logic        data_phase, lat_write;
    logic [31:0] lat_addr;
    logic [2:0]  lat_size;

    always_ff @(posedge HCLK or negedge HRESETn) begin
        if (!HRESETn) begin
            data_phase <= 1'b0;
            lat_addr   <= 32'h0;
            lat_write  <= 1'b0;
            lat_size   <= 3'b010;
        end else begin
            data_phase <= ahb_active;
            if (ahb_active) begin
                lat_addr  <= HADDR;
                lat_write <= HWRITE;
                lat_size  <= HSIZE;
            end
        end
    end

    logic [3:0] byte_en;
    always_comb begin
        case (lat_size)
            3'b000:  byte_en = 4'b0001 << lat_addr[1:0];   // byte
            3'b001:  byte_en = 4'b0011 << lat_addr[1:0];   // halfword
            default: byte_en = 4'b1111;                    // word
        endcase
    end

    data_sram #(.DEPTH(DEPTH)) u_mem (
        .clk     (HCLK),
        .addr    (lat_addr),
        .wr_data (HWDATA),
        .wr_en   (data_phase && lat_write ? byte_en : 4'h0),
        .rd_en   (data_phase && !lat_write),
        .rd_data (HRDATA)
    );

    // The SRAM never needs to make the manager wait, and never reports an error.
    assign HREADYOUT = 1'b1;
    assign HRESP     = 1'b0;

endmodule
