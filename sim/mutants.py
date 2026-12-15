#!/usr/bin/env python3
"""Mutation check of the test suite.

Each mutant is the design with one deliberate, small mistake. The whole regression is run
on it; a mutant is "killed" if at least one test fails. A mutant that survives points at
something the tests do not look at.

Usage: python3 sim/mutants.py [name-filter]     (writes sim/mutants_report.md)
"""
import concurrent.futures as cf, os, re, shutil, subprocess, sys, tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
RTL = os.path.join(HERE, "..", "rtl")


def sub(old, new, count=1):
    def f(src):
        assert src.count(old) == count, "pattern not found exactly %d time(s): %r" % (count, old[:60])
        return src.replace(old, new)
    return f


MUTANTS = [
 # name, file, mutation, description
 ("imm_bit30",      "rv32i_decode.sv", lambda s: re.sub(r"unique case \(funct3\)\n(\s+)3'b000: alu_op = ALU_ADD;\n\s+3'b111: alu_op = ALU_AND;\n\s+3'b110: alu_op = ALU_OR;\n\s+3'b100: alu_op = ALU_XOR;\n\s+3'b010: alu_op = ALU_SLT;\n\s+3'b011: alu_op = ALU_SLTU;\n\s+3'b001: alu_op = ALU_SLL;\n\s+3'b101: alu_op = funct7\[5\] \? ALU_SRA : ALU_SRL;",
        "unique case ({funct7[5], funct3})\n4'b0_000: alu_op = ALU_ADD;\n4'b0_111: alu_op = ALU_AND;\n4'b0_110: alu_op = ALU_OR;\n4'b0_100: alu_op = ALU_XOR;\n4'b0_010: alu_op = ALU_SLT;\n4'b0_011: alu_op = ALU_SLTU;\n4'b0_001: alu_op = ALU_SLL;\n4'b0_101: alu_op = ALU_SRL;\n4'b1_101: alu_op = ALU_SRA;", s, count=1),
        "bit 30 treated as a function bit for immediate instructions"),
 ("auipc_reg",      "rv32i_execute.sv", sub("(id_ex_jal || id_ex_auipc) ? id_ex_pc", "(id_ex_jal) ? id_ex_pc"), "AUIPC adds to a register instead of the PC"),
 ("flush_over_stall","rv32i_decode_stage.sv", lambda s: sub("        if (!rst_n) begin\n            id_ex_pc", "        if (!rst_n || flush) begin\n            id_ex_pc")(sub("if (flush || haz_stall) begin", "if (haz_stall) begin")(s)), "a flush clears ID/EX even while the bus stall holds it"),
 ("lbu_whole_word", "rv32i_mem.sv", sub("3'b100:  load_data = {24'h0,            ld_byte};   // LBU", "3'b100:  load_data = dmem_rd_data;"), "lbu returns the whole word"),
 ("lb_zero_extend", "rv32i_mem.sv", sub("{{24{ld_byte[7]}}, ld_byte}", "{24'h0, ld_byte}"), "lb zero-extends"),
 ("lh_wrong_half",  "rv32i_mem.sv", sub("ex_mem_alu_result[1] ? dmem_rd_data[31:16] : dmem_rd_data[15:0]", "dmem_rd_data[15:0]"), "lh/lhu always read the low half"),
 ("sb_no_lane",     "rv32i_mem.sv", sub("3'b000:  dmem_wr_data = {4{ex_mem_rs2_data[7:0]}};    // SB\n", ""), "sb data not copied into every lane"),
 ("blt_overflow",   "rv32i_execute.sv", sub("3'b100: branch_taken = ($signed(rs1_fwd) <  $signed(rs2_fwd)); // BLT", "3'b100: branch_taken = alu_result[31];"), "blt decides from the sign of the subtraction"),
 ("bgeu_strict",    "rv32i_execute.sv", sub("3'b111: branch_taken = (rs1_fwd >= rs2_fwd);                    // BGEU", "3'b111: branch_taken = (rs1_fwd >  rs2_fwd);"), "bgeu is strictly greater"),
 ("jal_link_plus8", "rv32i_execute.sv", sub("id_ex_pc + 32'd4", "id_ex_pc + 32'd8"), "jal/jalr save PC+8"),
 ("fwd_older_wins", "rv32i_forwarding_unit.sv", sub("        if (ex_mem_reg_wr && ex_mem_rd_addr != 5'd0 &&\n            ex_mem_rd_addr == id_ex_rs1_addr)", "        if (ex_mem_reg_wr && ex_mem_rd_addr != 5'd0 &&\n            ex_mem_rd_addr == id_ex_rs1_addr && !(mem_wb_reg_wr && mem_wb_rd_addr == id_ex_rs1_addr))"), "when two writers match, the older one is forwarded"),
 ("fwd_x0",         "rv32i_forwarding_unit.sv", sub("        if (ex_mem_reg_wr && ex_mem_rd_addr != 5'd0 &&\n            ex_mem_rd_addr == id_ex_rs1_addr)", "        if (ex_mem_reg_wr &&\n            ex_mem_rd_addr == id_ex_rs1_addr)"), "a write to x0 is forwarded"),
 ("no_load_use",    "rv32i_hazard_unit.sv", sub("assign stall = id_ex_mem_rd &&", "assign stall = 1'b0 && id_ex_mem_rd &&"), "no bubble after a load"),
 ("no_write_through","rv32i_regfile.sv", sub("                      (wr_en && wr_addr == rs1_addr)    ? wr_data  :\n", ""), "register file does not forward a same-cycle write to read port 1"),
 ("sram_full_word", "ahb_sram_subordinate.sv", sub("data_phase && lat_write ? byte_en : 4'h0", "data_phase && lat_write ? 4'hF : 4'h0"), "the SRAM subordinate always writes four bytes"),
 ("sram_half_lane", "ahb_sram_subordinate.sv", sub("3'b001:  byte_en = 4'b0011 << lat_addr[1:0];", "3'b001:  byte_en = 4'b0011;"), "halfword enable ignores the address"),
 ("apb_wdata_stale","ahb_to_apb_bridge.sv", sub("(state == SETUP) ? HWDATA : lat_wdata", "lat_wdata"), "write data is stale in the APB setup phase"),
 ("apb_no_ready_wait","ahb_to_apb_bridge.sv", sub("assign HREADYOUT = (state == IDLE) || (state == ACCESS && pready_sel);", "assign HREADYOUT = (state == IDLE) || (state == ACCESS);"), "the bridge ignores PREADY"),
 ("decode_alias",   "ahb_interconnect.sv", sub("HADDR[31:12] == 20'h00010", "HADDR[31:16] == 16'h0001"), "the data SRAM decode is 64 KB wide (aliases)"),
 ("uart_baud_off",  "uart.sv", sub("if (tx_baud_cnt == baud_div - 1) begin\n                    tx_baud_cnt <= 16'd0;\n                    uart_tx     <= tx_shift[0];", "if (tx_baud_cnt == baud_div - 2) begin\n                    tx_baud_cnt <= 16'd0;\n                    uart_tx     <= tx_shift[0];"), "UART bit time is one cycle short"),
 ("uart_rx_sync_removed","uart.sv", sub("rx_sync2 <= rx_sync;", "rx_sync2 <= uart_rx;"), "the UART receiver synchronizer has one stage"),
 ("gpio_no_sync",   "gpio.sv", sub("(~dir_reg & in_sync2)", "(~dir_reg & gpio_in)"), "the GPIO input is read without synchronizing"),
 ("gpio_readback",  "gpio.sv", sub("(dir_reg & data_reg) | (~dir_reg & in_sync2)", "(data_reg & 8'hFF)"), "GPIO reads back DATA instead of the pins"),
 ("uart_status_swap","uart_apb_regs.sv", sub("2'b01: PRDATA = {30'h0, rx_valid, tx_busy};", "2'b01: PRDATA = {30'h0, tx_busy, rx_valid};"), "STATUS bits swapped"),
]


def run(m):
    name, fname, fn, desc = m
    tmp = tempfile.mkdtemp(prefix="mut_" + name + "_")
    try:
        rtl = os.path.join(tmp, "rtl"); shutil.copytree(RTL, rtl)
        p = os.path.join(rtl, fname)
        os.chmod(p, 0o644)
        src = open(p).read()
        new = fn(src)
        if new == src:
            return name, desc, None, "mutation changed nothing"
        open(p, "w").write(new)
        env = dict(os.environ, HELLOSOC_RTL=rtl, HELLOSOC_BUILD=os.path.join(tmp, "build"), HELLOSOC_SKIP_SW="1")
        r = subprocess.run(["bash", os.path.join(HERE, "run_tests.sh")], env=env, capture_output=True, text=True, errors="replace")
        out = r.stdout
        failed = sorted({l.split()[1] for l in out.splitlines() if l.startswith(("FAIL ", "BUILD FAIL", "ASM FAIL", "C FAIL"))})
        if "BUILD FAIL" in out:
            return name, desc, None, "mutant does not compile"
        return name, desc, failed, ""
    except AssertionError as e:
        return name, desc, None, "pattern: " + str(e)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)


if __name__ == "__main__":
    filt = sys.argv[1] if len(sys.argv) > 1 else ""
    todo = [m for m in MUTANTS if filt in m[0]]
    # The programs are built once here, then shared (read-only) by every mutant run.
    base = subprocess.run(["bash", os.path.join(HERE, "run_tests.sh")], capture_output=True, text=True, errors="replace")
    print(base.stdout.strip().splitlines()[-1])
    if "0 failed" not in base.stdout:
        print("\n".join(l for l in base.stdout.splitlines() if not l.startswith("PASS")))
        sys.exit("the unmodified design must pass every test before mutants mean anything")
    rows = []
    with cf.ThreadPoolExecutor(max_workers=6) as ex:
        for name, desc, failed, note in ex.map(run, todo):
            status = "n/a" if failed is None else ("KILLED" if failed else "SURVIVED")
            rows.append((name, desc, status, ", ".join(failed) if failed else note))
            print("%-20s %-9s %s" % (name, status, rows[-1][3][:100]), flush=True)
    killed = sum(1 for r in rows if r[2] == "KILLED"); valid = sum(1 for r in rows if r[2] in ("KILLED", "SURVIVED"))
    with open(os.path.join(HERE, "mutants_report.md"), "w") as f:
        f.write("# Mutation check\n\n%d of %d mutants killed.\n\n| Mutant | What is wrong | Result | Caught by |\n|---|---|---|---|\n" % (killed, valid))
        for r in rows:
            f.write("| %s | %s | %s | %s |\n" % r)
    print("%d of %d mutants killed" % (killed, valid))
