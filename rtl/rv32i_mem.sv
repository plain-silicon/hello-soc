// RV32I Memory Stage (MEM)
// Performs loads (LB/LH/LW/LBU/LHU) and stores (SB/SH/SW) on the data SRAM.
// funct3 selects the width: [1:0] = 00 byte, 01 halfword, 10 word; for loads funct3[2]
// = 1 means zero-extend (LBU/LHU), 0 means sign-extend.
// Stores: the data is replicated across the byte lanes and the byte enable picks the
// lanes that are written. Loads: the addressed lane is picked out of the word and extended.
// The address must be aligned to the access width (misaligned accesses are not supported).

module rv32i_mem (
    input  logic        clk,
    input  logic        rst_n,

    // From EX/MEM pipeline register
    input  logic [31:0] ex_mem_alu_result,  // memory address (for load/store)
    input  logic [31:0] ex_mem_rs2_data,    // data to write (for store)
    input  logic [4:0]  ex_mem_rd_addr,
    input  logic        ex_mem_reg_wr,
    input  logic        ex_mem_mem_wr,
    input  logic        ex_mem_mem_rd,
    input  logic [2:0]  ex_mem_funct3,
    input  logic        mem_stall,         // hold MEM/WB register when bus busy

    // Data SRAM interface
    output logic [31:0] dmem_addr,
    output logic [31:0] dmem_wr_data,
    output logic [3:0]  dmem_wr_en,      // byte enable: which bytes to write
    output logic        dmem_rd_en,
    input  logic [31:0] dmem_rd_data,

    // MEM/WB pipeline register outputs
    output logic [31:0] mem_wb_alu_result,
    output logic [31:0] mem_wb_mem_data,
    output logic [4:0]  mem_wb_rd_addr,
    output logic        mem_wb_reg_wr,
    output logic        mem_wb_mem_to_reg // 1=write memory data to rd, 0=write ALU result
);

    // -------------------------------------------------------------------------
    // Data memory address and write data
    // -------------------------------------------------------------------------
    assign dmem_addr    = ex_mem_alu_result;
    // Store data: a byte or halfword is copied into every lane it could occupy,
    // and the byte enable below picks the lane(s) that really get written.
    always_comb begin
        case (ex_mem_funct3)
            3'b000:  dmem_wr_data = {4{ex_mem_rs2_data[7:0]}};    // SB
            3'b001:  dmem_wr_data = {2{ex_mem_rs2_data[15:0]}};   // SH
            default: dmem_wr_data = ex_mem_rs2_data;              // SW
        endcase
    end
    assign dmem_rd_en   = ex_mem_mem_rd;

    // Byte enable: which of the 4 bytes to write based on funct3 and address
    always_comb begin
        dmem_wr_en = 4'b0000;
        if (ex_mem_mem_wr) begin
            case (ex_mem_funct3)
                3'b000: dmem_wr_en = 4'b0001 << ex_mem_alu_result[1:0]; // SB
                3'b001: dmem_wr_en = 4'b0011 << ex_mem_alu_result[1:0]; // SH
                3'b010: dmem_wr_en = 4'b1111;                           // SW
                default: dmem_wr_en = 4'b0000;
            endcase
        end
    end

    // -------------------------------------------------------------------------
    // Load data: pick the addressed byte or halfword out of the word read, and
    // extend it to 32 bits (sign for LB/LH, zero for LBU/LHU).
    // -------------------------------------------------------------------------
    logic [7:0]  ld_byte;
    logic [15:0] ld_half;
    logic [31:0] load_data;

    always_comb begin
        ld_byte = dmem_rd_data[8*ex_mem_alu_result[1:0] +: 8];
        ld_half = ex_mem_alu_result[1] ? dmem_rd_data[31:16] : dmem_rd_data[15:0];
        case (ex_mem_funct3)
            3'b000:  load_data = {{24{ld_byte[7]}}, ld_byte};   // LB
            3'b100:  load_data = {24'h0,            ld_byte};   // LBU
            3'b001:  load_data = {{16{ld_half[15]}}, ld_half};  // LH
            3'b101:  load_data = {16'h0,            ld_half};   // LHU
            default: load_data = dmem_rd_data;                  // LW
        endcase
    end

    // -------------------------------------------------------------------------
    // MEM/WB pipeline register
    // -------------------------------------------------------------------------
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            mem_wb_alu_result <= 32'h0;
            mem_wb_mem_data   <= 32'h0;
            mem_wb_rd_addr    <= 5'h0;
            mem_wb_reg_wr     <= 1'b0;
            mem_wb_mem_to_reg <= 1'b0;
        end else if (!mem_stall) begin
            mem_wb_alu_result <= ex_mem_alu_result;
            mem_wb_mem_data   <= load_data;
            mem_wb_rd_addr    <= ex_mem_rd_addr;
            mem_wb_reg_wr     <= ex_mem_reg_wr;
            mem_wb_mem_to_reg <= ex_mem_mem_rd;
        end
    end

endmodule
