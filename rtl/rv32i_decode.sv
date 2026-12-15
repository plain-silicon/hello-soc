// RV32I Instruction Decoder
// Pure combinational -- reads 32-bit instruction, outputs control signals.
// No computation happens here. Just field extraction and control signal generation.

module rv32i_decode (
    input  logic [31:0] instr,       // raw 32-bit instruction from fetch stage

    // Register addresses (extracted directly from fixed bit positions)
    output logic [4:0]  rs1_addr,    // bits [19:15]
    output logic [4:0]  rs2_addr,    // bits [24:20]
    output logic [4:0]  rd_addr,     // bits [11:7]

    // Immediate value (assembled from scattered bits depending on instr type)
    output logic [31:0] imm,

    // ALU control
    output logic [3:0]  alu_op,      // which ALU operation to perform
    output logic        alu_src_b,   // 0=use rs2, 1=use immediate as operand B

    // Memory control
    output logic        mem_wr,      // 1=write to data memory (store)
    output logic        mem_rd,      // 1=read from data memory (load)

    // Register file write
    output logic        reg_wr,      // 1=write result back to rd

    // PC control
    output logic        branch,      // 1=this is a branch instruction
    output logic        jal,         // 1=unconditional jump (JAL)
    output logic        jalr,        // 1=jump to register (JALR)
    output logic        auipc        // 1=ALU operand A is the PC (AUIPC)
);

    // -------------------------------------------------------------------------
    // Extract fixed fields -- same bit positions in ALL instruction types
    // -------------------------------------------------------------------------
    logic [6:0] opcode;
    logic [2:0] funct3;
    logic [6:0] funct7;

    assign opcode   = instr[6:0];
    assign funct3   = instr[14:12];
    assign funct7   = instr[31:25];
    assign rs1_addr = instr[19:15];
    assign rs2_addr = instr[24:20];
    assign rd_addr  = instr[11:7];

    // -------------------------------------------------------------------------
    // Immediate extraction -- bits are scattered differently per format.
    // All immediates are sign-extended to 32 bits (bit 31 of instr = sign).
    // -------------------------------------------------------------------------
    logic [31:0] imm_i, imm_s, imm_b, imm_u, imm_j;

    // I-type: loads, ADDI, JALR  [imm 11:0 = instr 31:20]
    assign imm_i = {{20{instr[31]}}, instr[31:20]};

    // S-type: stores  [imm 11:5 = instr 31:25, imm 4:0 = instr 11:7]
    assign imm_s = {{20{instr[31]}}, instr[31:25], instr[11:7]};

    // B-type: branches  [imm 12,10:5,4:1,11 scattered across instruction]
    assign imm_b = {{19{instr[31]}}, instr[31], instr[7],
                    instr[30:25], instr[11:8], 1'b0};

    // U-type: LUI, AUIPC  [imm 31:12 = instr 31:12, lower 12 bits = 0]
    assign imm_u = {instr[31:12], 12'b0};

    // J-type: JAL  [imm 20,10:1,11,19:12 scattered]
    assign imm_j = {{11{instr[31]}}, instr[31], instr[19:12],
                    instr[20], instr[30:21], 1'b0};

    // -------------------------------------------------------------------------
    // Opcode constants (RISC-V standard)
    // -------------------------------------------------------------------------
    localparam OP_R      = 7'b0110011; // R-type: ADD, SUB, AND, OR, XOR...
    localparam OP_I_ALU  = 7'b0010011; // I-type ALU: ADDI, ANDI, ORI...
    localparam OP_LOAD   = 7'b0000011; // load: LW, LH, LB
    localparam OP_STORE  = 7'b0100011; // store: SW, SH, SB
    localparam OP_BRANCH = 7'b1100011; // branch: BEQ, BNE, BLT, BGE
    localparam OP_JAL    = 7'b1101111; // JAL
    localparam OP_JALR   = 7'b1100111; // JALR
    localparam OP_LUI    = 7'b0110111; // LUI
    localparam OP_AUIPC  = 7'b0010111; // AUIPC

    // ALU operation codes (must match rv32i_alu.sv)
    localparam ALU_ADD  = 4'd0;
    localparam ALU_SUB  = 4'd1;
    localparam ALU_AND  = 4'd2;
    localparam ALU_OR   = 4'd3;
    localparam ALU_XOR  = 4'd4;
    localparam ALU_SLL  = 4'd5;
    localparam ALU_SRL  = 4'd6;
    localparam ALU_SRA  = 4'd7;
    localparam ALU_SLT  = 4'd8;
    localparam ALU_SLTU = 4'd9;
    localparam ALU_LUI  = 4'd10;

    // -------------------------------------------------------------------------
    // Control signal generation
    // -------------------------------------------------------------------------
    always_comb begin
        // Safe defaults
        imm       = imm_i;
        alu_op    = ALU_ADD;
        alu_src_b = 1'b0;
        mem_wr    = 1'b0;
        mem_rd    = 1'b0;
        reg_wr    = 1'b0;
        branch    = 1'b0;
        jal       = 1'b0;
        jalr      = 1'b0;
        auipc     = 1'b0;

        unique case (opcode)

            OP_R: begin  // ADD, SUB, AND, OR, XOR, SLL, SRL, SRA, SLT, SLTU
                reg_wr    = 1'b1;
                alu_src_b = 1'b0;  // operand B = rs2
                unique case ({funct7[5], funct3})
                    4'b0_000: alu_op = ALU_ADD;
                    4'b1_000: alu_op = ALU_SUB;
                    4'b0_111: alu_op = ALU_AND;
                    4'b0_110: alu_op = ALU_OR;
                    4'b0_100: alu_op = ALU_XOR;
                    4'b0_001: alu_op = ALU_SLL;
                    4'b0_101: alu_op = ALU_SRL;
                    4'b1_101: alu_op = ALU_SRA;
                    4'b0_010: alu_op = ALU_SLT;
                    4'b0_011: alu_op = ALU_SLTU;
                    default:  alu_op = ALU_ADD;
                endcase
            end

            OP_I_ALU: begin  // ADDI, ANDI, ORI, XORI, SLTI, SLTIU, SLLI, SRLI, SRAI
                reg_wr    = 1'b1;
                alu_src_b = 1'b1;  // operand B = immediate
                imm       = imm_i;
                // instr[30] is part of the immediate here; only the right
                // shifts use it (SRL vs SRA), so funct7[5] is read for 101 only.
                unique case (funct3)
                    3'b000: alu_op = ALU_ADD;
                    3'b111: alu_op = ALU_AND;
                    3'b110: alu_op = ALU_OR;
                    3'b100: alu_op = ALU_XOR;
                    3'b010: alu_op = ALU_SLT;
                    3'b011: alu_op = ALU_SLTU;
                    3'b001: alu_op = ALU_SLL;
                    3'b101: alu_op = funct7[5] ? ALU_SRA : ALU_SRL;
                    default: alu_op = ALU_ADD;
                endcase
            end

            OP_LOAD: begin  // LW, LH, LB, LHU, LBU
                reg_wr    = 1'b1;
                alu_src_b = 1'b1;  // ALU computes address = rs1 + imm
                mem_rd    = 1'b1;
                imm       = imm_i;
                alu_op    = ALU_ADD;
            end

            OP_STORE: begin  // SW, SH, SB
                alu_src_b = 1'b1;  // ALU computes address = rs1 + imm
                mem_wr    = 1'b1;
                imm       = imm_s;
                alu_op    = ALU_ADD;
            end

            OP_BRANCH: begin  // BEQ, BNE, BLT, BGE, BLTU, BGEU
                branch    = 1'b1;
                imm       = imm_b;
                alu_op    = ALU_SUB;  // ALU subtracts rs1-rs2, branch uses zero/sign flags
            end

            OP_JAL: begin
                reg_wr    = 1'b1;  // writes PC+4 (return address) to rd
                jal       = 1'b1;
                imm       = imm_j;
            end

            OP_JALR: begin
                reg_wr    = 1'b1;
                jalr      = 1'b1;
                alu_src_b = 1'b1;
                imm       = imm_i;
                alu_op    = ALU_ADD;  // target = rs1 + imm
            end

            OP_LUI: begin
                reg_wr    = 1'b1;
                alu_src_b = 1'b1;
                imm       = imm_u;
                alu_op    = ALU_LUI;  // pass immediate straight through to rd
            end

            OP_AUIPC: begin
                reg_wr    = 1'b1;
                alu_src_b = 1'b1;
                imm       = imm_u;
                auipc     = 1'b1;     // operand A = PC, not rs1
                alu_op    = ALU_ADD;  // rd = PC + imm_u
            end

            default: ;  // illegal instruction -- all outputs stay 0

        endcase
    end

endmodule
