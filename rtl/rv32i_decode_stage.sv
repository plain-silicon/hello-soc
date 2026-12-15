// RV32I Decode Stage (ID)
// Reads the instruction from the IF/ID pipeline register,
// runs it through the decoder and register file,
// then stores results in the ID/EX pipeline register.

module rv32i_decode_stage (
    input  logic        clk,
    input  logic        rst_n,

    // From IF/ID pipeline register
    input  logic [31:0] if_id_pc,
    input  logic [31:0] if_id_instr,

    // Register file write port (from writeback stage)
    input  logic [4:0]  wb_rd_addr,
    input  logic [31:0] wb_rd_data,
    input  logic        wb_reg_wr,

    // Flush signal (branch/jump taken -- turn this instruction into NOP)
    input  logic        flush,

    // Hazard stall: insert NOP into ID/EX (front end holds, EX/MEM/WB drain)
    input  logic        haz_stall,
    // Bus stall: hold ID/EX as-is (entire pipeline frozen)
    input  logic        mem_stall,

    // ID/EX pipeline register outputs (to execute stage)
    output logic [31:0] id_ex_pc,
    output logic [4:0]  id_ex_rs1_addr,  // source reg addresses (for forwarding unit)
    output logic [4:0]  id_ex_rs2_addr,
    output logic [31:0] id_ex_rs1_data,
    output logic [31:0] id_ex_rs2_data,
    output logic [31:0] id_ex_imm,
    output logic [4:0]  id_ex_rd_addr,
    output logic [3:0]  id_ex_alu_op,
    output logic        id_ex_alu_src_b,
    output logic        id_ex_mem_wr,
    output logic        id_ex_mem_rd,
    output logic        id_ex_reg_wr,
    output logic        id_ex_branch,
    output logic        id_ex_jal,
    output logic        id_ex_jalr,
    output logic        id_ex_auipc,
    output logic [2:0]  id_ex_funct3
);

    // -------------------------------------------------------------------------
    // Decoder -- pure combinational
    // -------------------------------------------------------------------------
    logic [4:0]  rs1_addr, rs2_addr, rd_addr;
    logic [31:0] imm;
    logic [3:0]  alu_op;
    logic        alu_src_b, mem_wr, mem_rd, reg_wr, branch, jal, jalr, auipc;

    rv32i_decode u_decode (
        .instr      (if_id_instr),
        .rs1_addr   (rs1_addr),
        .rs2_addr   (rs2_addr),
        .rd_addr    (rd_addr),
        .imm        (imm),
        .alu_op     (alu_op),
        .alu_src_b  (alu_src_b),
        .mem_wr     (mem_wr),
        .mem_rd     (mem_rd),
        .reg_wr     (reg_wr),
        .branch     (branch),
        .jal        (jal),
        .jalr       (jalr),
        .auipc      (auipc)
    );

    // funct3 passed directly for branch condition and load/store width
    logic [2:0] funct3;
    assign funct3 = if_id_instr[14:12];

    // -------------------------------------------------------------------------
    // Register file -- reads are combinational
    // -------------------------------------------------------------------------
    logic [31:0] rs1_data, rs2_data;

    rv32i_regfile u_regfile (
        .clk      (clk),
        .rs1_addr (rs1_addr),
        .rs1_data (rs1_data),
        .rs2_addr (rs2_addr),
        .rs2_data (rs2_data),
        .wr_addr  (wb_rd_addr),
        .wr_data  (wb_rd_data),
        .wr_en    (wb_reg_wr)
    );

    // -------------------------------------------------------------------------
    // ID/EX pipeline register
    // Priority, strongest first:
    //   reset      -> clear
    //   mem_stall  -> hold (the whole pipeline is frozen, EX/MEM cannot take the
    //                 instruction now in ID/EX, so it must not be destroyed)
    //   flush or load-use stall -> insert a bubble (all controls cleared)
    //   otherwise  -> load the decoded instruction
    // -------------------------------------------------------------------------
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            id_ex_pc          <= 32'h0;
            id_ex_rs1_addr    <= 5'h0;
            id_ex_rs2_addr    <= 5'h0;
            id_ex_rs1_data    <= 32'h0;
            id_ex_rs2_data    <= 32'h0;
            id_ex_imm         <= 32'h0;
            id_ex_rd_addr     <= 5'h0;
            id_ex_alu_op      <= 4'h0;
            id_ex_alu_src_b   <= 1'b0;
            id_ex_mem_wr      <= 1'b0;
            id_ex_mem_rd      <= 1'b0;
            id_ex_reg_wr      <= 1'b0;
            id_ex_branch      <= 1'b0;
            id_ex_jal         <= 1'b0;
            id_ex_jalr        <= 1'b0;
            id_ex_auipc       <= 1'b0;
            id_ex_funct3      <= 3'h0;
        end else if (!mem_stall) begin
            // mem_stall clear -- EX/MEM is free to advance this edge, so it's
            // now safe to decide bubble-vs-advance for THIS id_ex_* slot.
            if (flush || haz_stall) begin
                id_ex_pc          <= 32'h0;
                id_ex_rs1_addr    <= 5'h0;
                id_ex_rs2_addr    <= 5'h0;
                id_ex_rs1_data    <= 32'h0;
                id_ex_rs2_data    <= 32'h0;
                id_ex_imm         <= 32'h0;
                id_ex_rd_addr     <= 5'h0;
                id_ex_alu_op      <= 4'h0;
                id_ex_alu_src_b   <= 1'b0;
                id_ex_mem_wr      <= 1'b0;
                id_ex_mem_rd      <= 1'b0;
                id_ex_reg_wr      <= 1'b0;
                id_ex_branch      <= 1'b0;
                id_ex_jal         <= 1'b0;
                id_ex_jalr        <= 1'b0;
                id_ex_auipc       <= 1'b0;
                id_ex_funct3      <= 3'h0;
            end else begin
                id_ex_pc          <= if_id_pc;
                id_ex_rs1_addr    <= rs1_addr;
                id_ex_rs2_addr    <= rs2_addr;
                id_ex_rs1_data    <= rs1_data;
                id_ex_rs2_data    <= rs2_data;
                id_ex_imm         <= imm;
                id_ex_rd_addr     <= rd_addr;
                id_ex_alu_op      <= alu_op;
                id_ex_alu_src_b   <= alu_src_b;
                id_ex_mem_wr      <= mem_wr;
                id_ex_mem_rd      <= mem_rd;
                id_ex_reg_wr      <= reg_wr;
                id_ex_branch      <= branch;
                id_ex_jal         <= jal;
                id_ex_jalr        <= jalr;
                id_ex_auipc       <= auipc;
                id_ex_funct3      <= funct3;
            end
        end
    end

endmodule
