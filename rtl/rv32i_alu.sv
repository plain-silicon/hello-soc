// RV32I ALU
// Performs all arithmetic and logic operations for the EX stage.

module rv32i_alu (
    input  logic [31:0] operand_a,   // rs1 value or PC
    input  logic [31:0] operand_b,   // rs2 value or immediate
    input  logic [3:0]  operation,   // which operation to perform
    output logic [31:0] result,      // computation result
    output logic        zero         // 1 when result == 0 (used for branches)
);

    // Operation codes
    localparam ALU_ADD  = 4'd0;   // add
    localparam ALU_SUB  = 4'd1;   // subtract
    localparam ALU_AND  = 4'd2;   // bitwise AND
    localparam ALU_OR   = 4'd3;   // bitwise OR
    localparam ALU_XOR  = 4'd4;   // bitwise XOR
    localparam ALU_SLL  = 4'd5;   // shift left logical
    localparam ALU_SRL  = 4'd6;   // shift right logical (zero fill from left)
    localparam ALU_SRA  = 4'd7;   // shift right arithmetic (sign fill from left)
    localparam ALU_SLT  = 4'd8;   // set 1 if A < B (signed comparison)
    localparam ALU_SLTU = 4'd9;   // set 1 if A < B (unsigned comparison)
    localparam ALU_LUI  = 4'd10;  // pass operand_b through unchanged (for LUI/AUIPC)

    always_comb begin
        unique case (operation)
            ALU_ADD:  result = operand_a + operand_b;
            ALU_SUB:  result = operand_a - operand_b;
            ALU_AND:  result = operand_a & operand_b;
            ALU_OR:   result = operand_a | operand_b;
            ALU_XOR:  result = operand_a ^ operand_b;
            ALU_SLL:  result = operand_a << operand_b[4:0];
            ALU_SRL:  result = operand_a >> operand_b[4:0];
            ALU_SRA:  result = $signed(operand_a) >>> operand_b[4:0];
            ALU_SLT:  result = ($signed(operand_a) < $signed(operand_b)) ? 32'd1 : 32'd0;
            ALU_SLTU: result = (operand_a < operand_b) ? 32'd1 : 32'd0;
            ALU_LUI:  result = operand_b;
            default:  result = 32'd0;
        endcase
    end

    assign zero = (result == 32'd0);

endmodule
