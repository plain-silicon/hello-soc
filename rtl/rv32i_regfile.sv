// RV32I Register File
// 32 registers x 32 bits
// 2 read ports (rs1, rs2) -- combinational
// 1 write port            -- clocked
// x0 is hardwired to 0   -- writes to x0 are ignored

module rv32i_regfile (
    input  logic        clk,

    // Read port 1 (rs1)
    input  logic [4:0]  rs1_addr,
    output logic [31:0] rs1_data,

    // Read port 2 (rs2)
    input  logic [4:0]  rs2_addr,
    output logic [31:0] rs2_data,

    // Write port
    input  logic [4:0]  wr_addr,
    input  logic [31:0] wr_data,
    input  logic        wr_en
);

    logic [31:0] regs [0:31];

    // Write -- registered, x0 write ignored
    always_ff @(posedge clk) begin
        if (wr_en && wr_addr != 5'd0)
            regs[wr_addr] <= wr_data;
    end

    // Read -- combinational, x0 always returns 0.
    // Write-through: if WB is writing to the same register being read in the
    // same cycle, return the write data directly instead of the stale array
    // value (which is only updated after the clock edge via NBA).
    assign rs1_data = (rs1_addr == 5'd0)              ? 32'd0    :
                      (wr_en && wr_addr == rs1_addr)    ? wr_data  :
                      regs[rs1_addr];

    assign rs2_data = (rs2_addr == 5'd0)              ? 32'd0    :
                      (wr_en && wr_addr == rs2_addr)    ? wr_data  :
                      regs[rs2_addr];

endmodule
