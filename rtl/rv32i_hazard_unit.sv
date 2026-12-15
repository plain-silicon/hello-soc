// RV32I Hazard Unit
// Detects load-use data hazards -- when a LOAD in EX stage writes a register
// that the very next instruction (currently in ID stage) needs to read.
//
// Forwarding cannot help here: the load result is only available AFTER MEM
// stage, which is one cycle too late for the dependent instruction's EX stage.
// Solution: stall for 1 cycle (freeze PC and IF/ID, insert NOP into ID/EX).
//
// Example:
//   LW  x3, 0(x1)   <- in EX: id_ex_mem_rd=1, id_ex_rd_addr=3
//   ADD x4, x3, x2  <- in ID: needs x3 (if_id_rs1_addr=3)  <-- STALL

module rv32i_hazard_unit (
    // Instruction currently in EX stage
    input  logic        id_ex_mem_rd,    // 1 = it is a load
    input  logic [4:0]  id_ex_rd_addr,   // register being loaded into

    // Source registers of instruction currently in ID stage
    input  logic [4:0]  if_id_rs1_addr,
    input  logic [4:0]  if_id_rs2_addr,

    // Stall output: 1 = freeze PC + IF/ID, insert NOP into ID/EX
    output logic        stall
);

    assign stall = id_ex_mem_rd &&
                   (id_ex_rd_addr != 5'd0) &&
                   (id_ex_rd_addr == if_id_rs1_addr ||
                    id_ex_rd_addr == if_id_rs2_addr);

endmodule
