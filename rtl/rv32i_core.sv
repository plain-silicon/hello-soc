// =============================================================================
// rv32i_core.sv -- RV32I 5-Stage Pipeline CPU Core
// =============================================================================
//
// Wires all five pipeline stages together.
//
// Pipeline:
//   FETCH -> IF/ID -> DECODE -> ID/EX -> EXECUTE -> EX/MEM -> MEM -> MEM/WB -> WB
//
// Stall:
//   mem_stall (from the bus adapter) freezes every pipeline register at once, so an
//   instruction waiting on the bus keeps its place and nothing behind it moves.
//
// External memory interfaces:
//   - Instruction SRAM: read-only, word-addressed, combinational read
//   - Data SRAM: read/write, byte-enable, combinational read
//
// Branch/jump handling:
//   When execute stage detects a taken branch or jump (pc_load=1):
//   - Fetch stage redirects PC to pc_target
//   - Fetch stage flushes IF/ID register (inserts NOP)
//   - Decode stage flushes ID/EX register (inserts NOP)
//   This clears the two incorrectly fetched instructions behind the jump.
// =============================================================================

module rv32i_core (
    input  logic        clk,
    input  logic        rst_n,

    // Bus stall from AHB manager adapter (freeze entire pipeline)
    input  logic        mem_stall,

    // Instruction memory interface (read-only)
    output logic [31:0] imem_addr,
    input  logic [31:0] imem_data,

    // Data memory interface
    output logic [31:0] dmem_addr,
    output logic [31:0] dmem_wr_data,
    output logic [3:0]  dmem_wr_en,
    output logic        dmem_rd_en,
    input  logic [31:0] dmem_rd_data
);

    // =========================================================================
    // Internal wires between stages
    // =========================================================================

    // IF/ID pipeline register
    logic [31:0] if_id_pc;
    logic [31:0] if_id_instr;

    // RS1/RS2 addresses extracted from IF/ID instruction (for hazard unit)
    logic [4:0]  if_id_rs1_addr;
    logic [4:0]  if_id_rs2_addr;
    assign if_id_rs1_addr = if_id_instr[19:15];
    assign if_id_rs2_addr = if_id_instr[24:20];

    // ID/EX pipeline register
    logic [31:0] id_ex_pc;
    logic [4:0]  id_ex_rs1_addr;
    logic [4:0]  id_ex_rs2_addr;
    logic [31:0] id_ex_rs1_data;
    logic [31:0] id_ex_rs2_data;
    logic [31:0] id_ex_imm;
    logic [4:0]  id_ex_rd_addr;
    logic [3:0]  id_ex_alu_op;
    logic        id_ex_alu_src_b;
    logic        id_ex_mem_wr;
    logic        id_ex_mem_rd;
    logic        id_ex_reg_wr;
    logic        id_ex_branch;
    logic        id_ex_jal;
    logic        id_ex_jalr;
    logic        id_ex_auipc;
    logic [2:0]  id_ex_funct3;

    // EX/MEM pipeline register
    logic [31:0] ex_mem_alu_result;
    logic [31:0] ex_mem_rs2_data;
    logic [4:0]  ex_mem_rd_addr;
    logic        ex_mem_reg_wr;
    logic        ex_mem_mem_wr;
    logic        ex_mem_mem_rd;
    logic [2:0]  ex_mem_funct3;

    // MEM/WB pipeline register
    logic [31:0] mem_wb_alu_result;
    logic [31:0] mem_wb_mem_data;
    logic [4:0]  mem_wb_rd_addr;
    logic        mem_wb_reg_wr;
    logic        mem_wb_mem_to_reg;

    // Writeback to decode stage
    logic [4:0]  wb_rd_addr;
    logic [31:0] wb_rd_data;
    logic        wb_reg_wr;

    // Execute to fetch: branch/jump redirect
    logic        pc_load;
    logic [31:0] pc_target;

    // pc_load also flushes IF/ID and ID/EX (clears wrong instructions)
    logic        flush;
    assign flush = pc_load;

    // Hazard stall (from hazard unit -- holds front end, inserts NOP into ID/EX)
    logic haz_stall;

    // Combined stall for fetch stage (either hazard or bus)
    logic fetch_stall;
    assign fetch_stall = haz_stall || mem_stall;

    // Forwarding selects (from forwarding unit)
    logic [1:0] forward_a, forward_b;

    // =========================================================================
    // Stage instantiations
    // =========================================================================

    // --- Hazard Unit ---
    rv32i_hazard_unit u_hazard (
        .id_ex_mem_rd    (id_ex_mem_rd),
        .id_ex_rd_addr   (id_ex_rd_addr),
        .if_id_rs1_addr  (if_id_rs1_addr),
        .if_id_rs2_addr  (if_id_rs2_addr),
        .stall           (haz_stall)
    );

    // --- Forwarding Unit ---
    rv32i_forwarding_unit u_forward (
        .id_ex_rs1_addr  (id_ex_rs1_addr),
        .id_ex_rs2_addr  (id_ex_rs2_addr),
        .ex_mem_rd_addr  (ex_mem_rd_addr),
        .ex_mem_reg_wr   (ex_mem_reg_wr),
        .mem_wb_rd_addr  (mem_wb_rd_addr),
        .mem_wb_reg_wr   (mem_wb_reg_wr),
        .forward_a       (forward_a),
        .forward_b       (forward_b)
    );

    // --- IF: Fetch ---
    rv32i_fetch u_fetch (
        .clk             (clk),
        .rst_n           (rst_n),
        .pc_load         (pc_load),
        .pc_target       (pc_target),
        .stall           (fetch_stall),
        .pc              (imem_addr),
        .instr           (imem_data),
        .if_id_pc        (if_id_pc),
        .if_id_instr     (if_id_instr)
    );

    // --- ID: Decode + Register File ---
    rv32i_decode_stage u_decode (
        .clk             (clk),
        .rst_n           (rst_n),
        .if_id_pc        (if_id_pc),
        .if_id_instr     (if_id_instr),
        .wb_rd_addr      (wb_rd_addr),
        .wb_rd_data      (wb_rd_data),
        .wb_reg_wr       (wb_reg_wr),
        .flush           (flush),
        .haz_stall       (haz_stall),
        .mem_stall       (mem_stall),
        .id_ex_pc        (id_ex_pc),
        .id_ex_rs1_addr  (id_ex_rs1_addr),
        .id_ex_rs2_addr  (id_ex_rs2_addr),
        .id_ex_rs1_data  (id_ex_rs1_data),
        .id_ex_rs2_data  (id_ex_rs2_data),
        .id_ex_imm       (id_ex_imm),
        .id_ex_rd_addr   (id_ex_rd_addr),
        .id_ex_alu_op    (id_ex_alu_op),
        .id_ex_alu_src_b (id_ex_alu_src_b),
        .id_ex_mem_wr    (id_ex_mem_wr),
        .id_ex_mem_rd    (id_ex_mem_rd),
        .id_ex_reg_wr    (id_ex_reg_wr),
        .id_ex_branch    (id_ex_branch),
        .id_ex_jal       (id_ex_jal),
        .id_ex_jalr      (id_ex_jalr),
        .id_ex_auipc     (id_ex_auipc),
        .id_ex_funct3    (id_ex_funct3)
    );

    // --- EX: Execute ---
    rv32i_execute u_execute (
        .clk              (clk),
        .rst_n            (rst_n),
        .id_ex_pc         (id_ex_pc),
        .id_ex_rs1_data   (id_ex_rs1_data),
        .id_ex_rs2_data   (id_ex_rs2_data),
        .forward_a        (forward_a),
        .forward_b        (forward_b),
        .fwd_ex_data      (ex_mem_alu_result),
        .fwd_wb_data      (wb_rd_data),
        .id_ex_imm        (id_ex_imm),
        .id_ex_rd_addr    (id_ex_rd_addr),
        .id_ex_alu_op     (id_ex_alu_op),
        .id_ex_alu_src_b  (id_ex_alu_src_b),
        .id_ex_mem_wr     (id_ex_mem_wr),
        .id_ex_mem_rd     (id_ex_mem_rd),
        .id_ex_reg_wr     (id_ex_reg_wr),
        .id_ex_branch     (id_ex_branch),
        .id_ex_jal        (id_ex_jal),
        .id_ex_jalr       (id_ex_jalr),
        .id_ex_auipc      (id_ex_auipc),
        .id_ex_funct3     (id_ex_funct3),
        .mem_stall        (mem_stall),
        .pc_load          (pc_load),
        .pc_target        (pc_target),
        .ex_mem_alu_result(ex_mem_alu_result),
        .ex_mem_rs2_data  (ex_mem_rs2_data),
        .ex_mem_rd_addr   (ex_mem_rd_addr),
        .ex_mem_reg_wr    (ex_mem_reg_wr),
        .ex_mem_mem_wr    (ex_mem_mem_wr),
        .ex_mem_mem_rd    (ex_mem_mem_rd),
        .ex_mem_funct3    (ex_mem_funct3)
    );

    // --- MEM: Memory Access ---

    rv32i_mem u_mem (
        .clk              (clk),
        .rst_n            (rst_n),
        .ex_mem_alu_result(ex_mem_alu_result),
        .ex_mem_rs2_data  (ex_mem_rs2_data),
        .ex_mem_rd_addr   (ex_mem_rd_addr),
        .ex_mem_reg_wr    (ex_mem_reg_wr),
        .ex_mem_mem_wr    (ex_mem_mem_wr),
        .ex_mem_mem_rd    (ex_mem_mem_rd),
        .ex_mem_funct3    (ex_mem_funct3),
        .mem_stall        (mem_stall),
        .dmem_addr        (dmem_addr),
        .dmem_wr_data     (dmem_wr_data),
        .dmem_wr_en       (dmem_wr_en),
        .dmem_rd_en       (dmem_rd_en),
        .dmem_rd_data     (dmem_rd_data),
        .mem_wb_alu_result(mem_wb_alu_result),
        .mem_wb_mem_data  (mem_wb_mem_data),
        .mem_wb_rd_addr   (mem_wb_rd_addr),
        .mem_wb_reg_wr    (mem_wb_reg_wr),
        .mem_wb_mem_to_reg(mem_wb_mem_to_reg)
    );

    // --- WB: Writeback ---
    rv32i_writeback u_wb (
        .mem_wb_alu_result(mem_wb_alu_result),
        .mem_wb_mem_data  (mem_wb_mem_data),
        .mem_wb_rd_addr   (mem_wb_rd_addr),
        .mem_wb_reg_wr    (mem_wb_reg_wr),
        .mem_wb_mem_to_reg(mem_wb_mem_to_reg),
        .wb_rd_addr       (wb_rd_addr),
        .wb_rd_data       (wb_rd_data),
        .wb_reg_wr        (wb_reg_wr)
    );

endmodule
