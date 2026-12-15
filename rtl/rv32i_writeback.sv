// RV32I Writeback Stage (WB)
// Selects between ALU result and memory data, writes to register file.
// This is the last stage -- result goes back to the decode stage's regfile.

module rv32i_writeback (
    // From MEM/WB pipeline register
    input  logic [31:0] mem_wb_alu_result,
    input  logic [31:0] mem_wb_mem_data,
    input  logic [4:0]  mem_wb_rd_addr,
    input  logic        mem_wb_reg_wr,
    input  logic        mem_wb_mem_to_reg,  // 1=load result, 0=ALU result

    // To register file write port (in decode stage)
    output logic [4:0]  wb_rd_addr,
    output logic [31:0] wb_rd_data,
    output logic        wb_reg_wr
);

    // Select what to write: memory data (for loads) or ALU result (everything else)
    assign wb_rd_data = mem_wb_mem_to_reg ? mem_wb_mem_data : mem_wb_alu_result;
    assign wb_rd_addr = mem_wb_rd_addr;
    assign wb_reg_wr  = mem_wb_reg_wr;

endmodule
