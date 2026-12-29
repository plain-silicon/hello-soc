// RV32I Execute Stage (EX)
// Selects ALU operands, runs the ALU, decides branch/jump target.
//
// Operand A: rs1 value, or PC for AUIPC/JAL
// Operand B: rs2 value, or immediate when alu_src_b=1
//
// For JAL/JALR: rd gets PC+4 (return address), not the ALU result.
// For branches: ALU subtracts rs1-rs2, zero/sign flags decide taken/not-taken.

module rv32i_execute (
    input  logic        clk,
    input  logic        rst_n,

    // From ID/EX pipeline register (decode stage outputs)
    input  logic [31:0] id_ex_pc,
    input  logic [31:0] id_ex_rs1_data,  // raw register file reads (before forwarding)
    input  logic [31:0] id_ex_rs2_data,

    // Forwarding controls (from forwarding unit)
    input  logic [1:0]  forward_a,       // 00=regfile, 01=MEM/WB, 10=EX/MEM
    input  logic [1:0]  forward_b,
    input  logic [31:0] fwd_ex_data,     // EX/MEM forwarding value (ex_mem_alu_result)
    input  logic [31:0] fwd_wb_data,     // MEM/WB forwarding value (wb_rd_data)
    input  logic [31:0] id_ex_imm,
    input  logic [4:0]  id_ex_rd_addr,
    input  logic [3:0]  id_ex_alu_op,
    input  logic        id_ex_alu_src_b, // 0=rs2, 1=imm
    input  logic        id_ex_mem_wr,
    input  logic        id_ex_mem_rd,
    input  logic        id_ex_reg_wr,
    input  logic        id_ex_branch,
    input  logic        id_ex_jal,
    input  logic        id_ex_jalr,
    input  logic        id_ex_auipc,
    input  logic [2:0]  id_ex_funct3,    // needed for branch condition
    input  logic        mem_stall,       // hold EX/MEM register when bus busy

    // To fetch stage: redirect PC on branch/jump
    output logic        pc_load,
    output logic [31:0] pc_target,

    // EX/MEM pipeline register outputs
    output logic [31:0] ex_mem_alu_result,
    output logic [31:0] ex_mem_rs2_data,  // for stores
    output logic [4:0]  ex_mem_rd_addr,
    output logic        ex_mem_reg_wr,
    output logic        ex_mem_mem_wr,
    output logic        ex_mem_mem_rd,
    output logic [2:0]  ex_mem_funct3     // for byte/halfword load/store
);

    // -------------------------------------------------------------------------
    // Forwarding muxes -- select actual rs1/rs2 values after hazard resolution
    // -------------------------------------------------------------------------
    logic [31:0] rs1_fwd, rs2_fwd;

    assign rs1_fwd = (forward_a == 2'b10) ? fwd_ex_data :
                     (forward_a == 2'b01) ? fwd_wb_data : id_ex_rs1_data;

    assign rs2_fwd = (forward_b == 2'b10) ? fwd_ex_data :
                     (forward_b == 2'b01) ? fwd_wb_data : id_ex_rs2_data;

    // -------------------------------------------------------------------------
    // ALU instance
    // -------------------------------------------------------------------------
    logic [31:0] alu_result;
    logic        alu_zero;

    logic [31:0] operand_a;
    logic [31:0] operand_b;

    // Operand A: PC for JAL/AUIPC (target = PC + imm), else forwarded rs1
    assign operand_a = (id_ex_jal || id_ex_auipc) ? id_ex_pc : rs1_fwd;

    // Operand B: immediate or forwarded rs2
    assign operand_b = id_ex_alu_src_b ? id_ex_imm : rs2_fwd;

    rv32i_alu u_alu (
        .operand_a (operand_a),
        .operand_b (operand_b),
        .operation (id_ex_alu_op),
        .result    (alu_result),
        .zero      (alu_zero)
    );

    // -------------------------------------------------------------------------
    // Branch condition evaluation (based on funct3)
    // ALU already computed rs1 - rs2 for branches
    // -------------------------------------------------------------------------
    logic branch_taken;

    always_comb begin
        branch_taken = 1'b0;
        if (id_ex_branch) begin
            case (id_ex_funct3)
                3'b000: branch_taken = alu_zero;                                  // BEQ
                3'b001: branch_taken = !alu_zero;                                 // BNE
                // Signed compare must look at the operands, not at the sign of the
                // subtraction: rs1-rs2 can overflow, which flips the sign bit.
                3'b100: branch_taken = ($signed(rs1_fwd) <  $signed(rs2_fwd)); // BLT
                3'b101: branch_taken = ($signed(rs1_fwd) >= $signed(rs2_fwd)); // BGE
                3'b110: branch_taken = (rs1_fwd <  rs2_fwd);                    // BLTU
                3'b111: branch_taken = (rs1_fwd >= rs2_fwd);                    // BGEU
                default: branch_taken = 1'b0;
            endcase
        end
    end

    // -------------------------------------------------------------------------
    // PC target selection
    // Branch: PC + imm_b     JAL: PC + imm_j     JALR: rs1 + imm_i, bit 0 cleared
    // -------------------------------------------------------------------------
    logic [31:0] branch_target;
    assign branch_target = id_ex_pc + id_ex_imm;  // for branches

    assign pc_load   = branch_taken || id_ex_jal || id_ex_jalr;
    assign pc_target = id_ex_jalr   ? ((rs1_fwd + id_ex_imm) & ~32'd1) :  // bit 0 = 0
                       id_ex_jal    ? (id_ex_pc + id_ex_imm)  :
                       branch_target;

    // -------------------------------------------------------------------------
    // EX/MEM pipeline register
    // For JAL/JALR: pass PC+4 as result (return address), not ALU result
    // -------------------------------------------------------------------------
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            ex_mem_alu_result <= 32'h0;
            ex_mem_rs2_data   <= 32'h0;
            ex_mem_rd_addr    <= 5'h0;
            ex_mem_reg_wr     <= 1'b0;
            ex_mem_mem_wr     <= 1'b0;
            ex_mem_mem_rd     <= 1'b0;
            ex_mem_funct3     <= 3'h0;
        end else if (!mem_stall) begin
            // JAL/JALR: rd = PC+4 (the return address); everything else: ALU result
            ex_mem_alu_result <= (id_ex_jal || id_ex_jalr) ? id_ex_pc + 32'd4
                                                           : alu_result;
            ex_mem_rs2_data   <= rs2_fwd;  // forwarded rs2 used for store data
            ex_mem_rd_addr    <= id_ex_rd_addr;
            ex_mem_reg_wr     <= id_ex_reg_wr;
            ex_mem_mem_wr     <= id_ex_mem_wr;
            ex_mem_mem_rd     <= id_ex_mem_rd;
            ex_mem_funct3     <= id_ex_funct3;
        end
    end

endmodule
