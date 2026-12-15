// Data SRAM
//
// Read/write memory for loads and stores. The read is combinational. The write
// is clocked and uses a byte enable, so one, two or four bytes of a word can be
// written (SB, SH, SW).

module data_sram #(
    parameter int DEPTH = 1024   // number of 32-bit words (4 KB)
) (
    input  logic        clk,
    input  logic [31:0] addr,       // byte address
    input  logic [31:0] wr_data,    // data to write
    input  logic [3:0]  wr_en,      // byte enable: bit N enables byte N
    input  logic        rd_en,      // 1 = read this cycle
    output logic [31:0] rd_data     // data read out (combinational)
);

    logic [31:0] mem [0:DEPTH-1];

    // The address is the full system address; only the bits that index this
    // array are used. For 1024 words that is addr[11:2].
    localparam int WORD_BITS = $clog2(DEPTH);

    assign rd_data = rd_en ? mem[addr[WORD_BITS+1:2]] : 32'h0;

    // Plain `always`, not `always_ff`: the testbench also writes mem[] directly
    // to preload it, and always_ff forbids a second writer of the same variable.
    always @(posedge clk) begin
        if (wr_en[0]) mem[addr[WORD_BITS+1:2]][7:0]   <= wr_data[7:0];
        if (wr_en[1]) mem[addr[WORD_BITS+1:2]][15:8]  <= wr_data[15:8];
        if (wr_en[2]) mem[addr[WORD_BITS+1:2]][23:16] <= wr_data[23:16];
        if (wr_en[3]) mem[addr[WORD_BITS+1:2]][31:24] <= wr_data[31:24];
    end

endmodule
