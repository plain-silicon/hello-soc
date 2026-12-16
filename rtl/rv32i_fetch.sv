// RV32I Fetch Stage (IF)
// Holds the program counter (PC), sends it to the instruction memory, and
// captures the instruction that comes back in the IF/ID pipeline register.
//
// PC update priority:
//   1. Reset       -> PC = 0
//   2. Jump/branch -> PC = pc_target (from the execute stage). Never masked by
//                     a stall: the redirect lasts one cycle and would be lost.
//   3. Normal      -> PC = PC + 4, held while `stall` is high

module rv32i_fetch (
    input  logic        clk,
    input  logic        rst_n,

    // Jump/branch target from execute stage
    input  logic        pc_load,      // 1 = jump/branch taken, use pc_target
    input  logic [31:0] pc_target,    // new PC value on jump/branch

    // Stall from hazard unit (pipeline stall -- hold PC, don't advance)
    input  logic        stall,

    // Instruction memory interface
    output logic [31:0] pc,           // current PC (sent to instruction SRAM)
    input  logic [31:0] instr,        // instruction read from SRAM at pc

    // Outputs to decode stage (pass along PC and instruction)
    output logic [31:0] if_id_pc,
    output logic [31:0] if_id_instr
);

    // -------------------------------------------------------------------------
    // PC register
    // -------------------------------------------------------------------------
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            pc <= 32'h0000_0000;
        else if (pc_load)
            pc <= pc_target;        // jump or branch taken -- never masked by stall
        else if (!stall)
            pc <= pc + 32'd4;
    end

    // -------------------------------------------------------------------------
    // IF/ID pipeline register
    // Flush on a taken branch or jump (insert a NOP to squash the wrong-path instruction).
    // The flush is synchronous, so it has its own branch: an asynchronous-reset branch may
    // test only the reset.
    // -------------------------------------------------------------------------
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            if_id_pc    <= 32'h0;
            if_id_instr <= 32'h0000_0013;  // NOP
        end else if (pc_load) begin
            if_id_pc    <= 32'h0;
            if_id_instr <= 32'h0000_0013;  // NOP
        end else if (!stall) begin
            if_id_pc    <= pc;
            if_id_instr <= instr;
        end
    end

endmodule
