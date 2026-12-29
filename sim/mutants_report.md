# Mutation check

24 of 24 mutants killed.

| Mutant | What is wrong | Result | Caught by |
|---|---|---|---|
| imm_bit30 | bit 30 treated as a function bit for immediate instructions | KILLED | asm_isa_alu, c_ctest, decode, imm_alu |
| auipc_reg | AUIPC adds to a register instead of the PC | KILLED | asm_hazards, auipc, c_ctest, core_regression |
| flush_over_stall | a flush clears ID/EX even while the bus stall holds it | KILLED | asm_hazards, c_ctest, jal_stall |
| lbu_whole_word | lbu returns the whole word | KILLED | asm_mem_access, c_ctest, c_hello, soc_soc_mmio |
| lb_zero_extend | lb zero-extends | KILLED | asm_mem_access, soc_soc_mmio |
| lh_wrong_half | lh/lhu always read the low half | KILLED | asm_mem_access |
| sb_no_lane | sb data not copied into every lane | KILLED | asm_mem_access, c_ctest, soc_soc_mmio |
| blt_overflow | blt decides from the sign of the subtraction | KILLED | asm_branches, c_ctest |
| bgeu_strict | bgeu is strictly greater | KILLED | asm_branches |
| jal_link_plus8 | jal/jalr save PC+8 | KILLED | asm_hazards, c_ctest, c_hello, core_regression, jal_stall, soc_soc_mmio |
| fwd_older_wins | when two writers match, the older one is forwarded | KILLED | asm_hazards, asm_isa_alu, c_ctest |
| fwd_x0 | a write to x0 is forwarded | KILLED | asm_hazards, asm_isa_alu |
| no_load_use | no bubble after a load | KILLED | asm_hazards, c_ctest, c_hello, core_regression, soc_soc_mmio, soc_soc_uart, soc_soc_uart_drop, soc_soc_uart_rx |
| no_write_through | register file does not forward a same-cycle write to read port 1 | KILLED | asm_branches, asm_hazards, asm_isa_alu, asm_mem_access, c_ctest, imm_alu, soc_soc_gpio, soc_soc_mmio, soc_soc_uart, soc_soc_uart_rx |
| sram_full_word | the SRAM subordinate always writes four bytes | KILLED | c_ctest, soc_soc_mmio |
| sram_half_lane | halfword enable ignores the address | KILLED | soc_soc_mmio |
| apb_wdata_stale | write data is stale in the APB setup phase | KILLED | bridge |
| apb_no_ready_wait | the bridge ignores PREADY | KILLED | bridge |
| decode_alias | the data SRAM decode is 64 KB wide (aliases) | KILLED | soc_soc_mmio |
| uart_baud_off | UART bit time is one cycle short | KILLED | c_ctest, c_hello, soc_soc_mmio, soc_soc_uart_drop |
| uart_rx_sync_removed | the UART receiver synchronizer has one stage | KILLED | sync_discipline |
| gpio_no_sync | the GPIO input is read without synchronizing | KILLED | sync_discipline |
| gpio_readback | GPIO reads back DATA instead of the pins | KILLED | soc_soc_gpio, soc_soc_mmio |
| uart_status_swap | STATUS bits swapped | KILLED | c_ctest, c_hello, soc_soc_mmio, soc_soc_uart, soc_soc_uart_drop, soc_soc_uart_rx |
