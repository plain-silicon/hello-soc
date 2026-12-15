// RV32I Forwarding Unit
// Detects when a register written by EX/MEM or MEM/WB stage matches a source
// register needed by the instruction currently in EX stage.
// Outputs forward_a/b select signals consumed by the execute stage mux.
//
// forward select encoding:
//   2'b00 = no hazard: use value from register file (id_ex_rs1/rs2_data)
//   2'b01 = MEM/WB hazard: forward from writeback result (wb_rd_data)
//   2'b10 = EX/MEM hazard: forward from ALU result (ex_mem_alu_result)
//
// EX/MEM takes priority over MEM/WB when both match (EX/MEM is newer).

module rv32i_forwarding_unit (
    // Source register addresses of instruction in EX stage
    input  logic [4:0]  id_ex_rs1_addr,
    input  logic [4:0]  id_ex_rs2_addr,

    // Destination of instruction in EX/MEM stage
    input  logic [4:0]  ex_mem_rd_addr,
    input  logic        ex_mem_reg_wr,

    // Destination of instruction in MEM/WB stage
    input  logic [4:0]  mem_wb_rd_addr,
    input  logic        mem_wb_reg_wr,

    // Forward select signals (to execute stage)
    output logic [1:0]  forward_a,   // for rs1
    output logic [1:0]  forward_b    // for rs2
);

    // --- rs1 forward select ---
    always_comb begin
        if (ex_mem_reg_wr && ex_mem_rd_addr != 5'd0 &&
            ex_mem_rd_addr == id_ex_rs1_addr)
            forward_a = 2'b10;  // EX/MEM hazard
        else if (mem_wb_reg_wr && mem_wb_rd_addr != 5'd0 &&
                 mem_wb_rd_addr == id_ex_rs1_addr)
            forward_a = 2'b01;  // MEM/WB hazard
        else
            forward_a = 2'b00;  // no hazard
    end

    // --- rs2 forward select ---
    always_comb begin
        if (ex_mem_reg_wr && ex_mem_rd_addr != 5'd0 &&
            ex_mem_rd_addr == id_ex_rs2_addr)
            forward_b = 2'b10;
        else if (mem_wb_reg_wr && mem_wb_rd_addr != 5'd0 &&
                 mem_wb_rd_addr == id_ex_rs2_addr)
            forward_b = 2'b01;
        else
            forward_b = 2'b00;
    end

endmodule
