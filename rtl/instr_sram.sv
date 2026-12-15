// Instruction SRAM
//
// Holds the program. The core reads it directly with a combinational read: the
// instruction is available in the same cycle the address (the PC) is presented,
// so fetching never waits on a bus.
//
// The testbench fills it before the core is released from reset, either by
// writing mem[] directly or by naming a hex file in INIT_FILE.

module instr_sram #(
    parameter int    DEPTH     = 1024,   // number of 32-bit words (4 KB)
    parameter string INIT_FILE = ""      // optional $readmemh file
) (
    input  logic [31:0] addr,            // byte address (the PC)
    output logic [31:0] data             // the instruction at that address
);

    logic [31:0] mem [0:DEPTH-1];

    // Word-addressed: the two low address bits are always zero for an aligned PC.
    assign data = mem[addr[$clog2(DEPTH)+1:2]];

    initial begin
        if (INIT_FILE != "") $readmemh(INIT_FILE, mem);
    end

endmodule
