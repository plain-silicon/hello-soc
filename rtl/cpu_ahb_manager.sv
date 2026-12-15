// CPU AHB-Lite Manager Adapter
// Turns the core's simple data-memory interface into AHB-Lite transfers.
//
// One transfer, in two phases:
//   Address phase (state IDLE, request present): drive HADDR/HTRANS/HWRITE/HSIZE
//                 and raise mem_stall so the pipeline freezes.
//   Data phase    (state DATA): drive HWDATA (writes) or collect HRDATA (reads)
//                 and keep mem_stall high until the subordinate answers HREADY = 1.
// When HREADY = 1 in the data phase, mem_stall drops, the pipeline advances, and
// the MEM/WB register captures HRDATA.
//
// Every access therefore costs at least one stall cycle. A peripheral behind the
// APB bridge costs more, because it makes the data phase wait.

module cpu_ahb_manager (
    input  logic        HCLK,
    input  logic        HRESETn,

    // Core data-memory interface
    input  logic [31:0] dmem_addr,
    input  logic [31:0] dmem_wr_data,
    input  logic [3:0]  dmem_wr_en,     // byte enables from the MEM stage
    input  logic        dmem_rd_en,
    output logic [31:0] dmem_rd_data,
    output logic        mem_stall,      // 1 = freeze the whole core pipeline

    // AHB-Lite manager port
    output logic [31:0] HADDR,
    output logic [1:0]  HTRANS,         // 00 = IDLE, 10 = NONSEQ
    output logic        HWRITE,
    output logic [2:0]  HSIZE,
    output logic [2:0]  HBURST,         // always 000 (SINGLE)
    output logic [31:0] HWDATA,
    input  logic [31:0] HRDATA,
    input  logic        HREADY,
    input  logic        HRESP           // not used: the bus never reports an error
);

    typedef enum logic { IDLE, DATA } state_t;
    state_t state;

    // The write data is only needed in the data phase, one phase after the address.
    logic [31:0] lat_wr_data;

    logic req;
    assign req = dmem_rd_en || |dmem_wr_en;

    always_ff @(posedge HCLK or negedge HRESETn) begin
        if (!HRESETn) begin
            state       <= IDLE;
            lat_wr_data <= 32'h0;
        end else begin
            case (state)
                IDLE: begin
                    // Leave the address phase only when HREADY confirms the bus
                    // took the address this cycle.
                    if (req && HREADY) begin
                        lat_wr_data <= dmem_wr_data;
                        state       <= DATA;
                    end
                end
                DATA: begin
                    if (HREADY)
                        state <= IDLE;
                end
            endcase
        end
    end

    // Transfer size from the byte enables of a write; reads are always a whole word
    // (the MEM stage picks the byte or halfword out of it).
    function automatic [2:0] hsize_from_wr_en(input [3:0] wr_en);
        case (wr_en)
            4'b1111:          return 3'b010;  // word
            4'b0011, 4'b1100: return 3'b001;  // halfword
            default:          return 3'b000;  // byte
        endcase
    endfunction

    always_comb begin
        HBURST = 3'b000;

        case (state)
            IDLE: begin
                if (req) begin
                    // AHB wants the address aligned to the transfer size, so a
                    // read (always word-sized) uses the word-aligned address.
                    HADDR     = |dmem_wr_en ? dmem_addr : {dmem_addr[31:2], 2'b00};
                    HTRANS    = 2'b10;
                    HWRITE    = |dmem_wr_en;
                    HSIZE     = |dmem_wr_en ? hsize_from_wr_en(dmem_wr_en) : 3'b010;
                    HWDATA    = 32'h0;     // write data is not valid until the data phase
                    mem_stall = 1'b1;
                end else begin
                    HADDR     = 32'h0;
                    HTRANS    = 2'b00;
                    HWRITE    = 1'b0;
                    HSIZE     = 3'b010;
                    HWDATA    = 32'h0;
                    mem_stall = 1'b0;
                end
            end

            DATA: begin
                HADDR     = 32'h0;
                HTRANS    = 2'b00;         // no new address during the data phase
                HWRITE    = 1'b0;
                HSIZE     = 3'b010;
                HWDATA    = lat_wr_data;
                mem_stall = !HREADY;       // hold until the subordinate is ready
            end
        endcase
    end

    assign dmem_rd_data = HRDATA;

endmodule
