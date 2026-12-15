/* soc.h -- the memory map of the SoC, as the software sees it.
 *
 * This file, link.ld and the address decode in rtl/ahb_interconnect.sv and
 * rtl/ahb_to_apb_bridge.sv describe the same map. If one changes, all change. */
#ifndef SOC_H
#define SOC_H

#include <stdint.h>

#define IMEM_BASE   0x00000000u   /* instruction SRAM, 4 KB (not readable by loads) */
#define DMEM_BASE   0x00010000u   /* data SRAM, 4 KB */
#define UART_BASE   0x10000000u
#define GPIO_BASE   0x10002000u

/* Every peripheral register is 32 bits wide, so a struct of volatile words maps it.
 * `volatile` tells the compiler that each access matters and must really happen. */
typedef struct {
    volatile uint32_t tx_data;    /* 0x00  write: send a byte                       */
    volatile uint32_t status;     /* 0x04  bit 0 tx busy, bit 1 rx byte waiting    */
    volatile uint32_t rx_data;    /* 0x08  read: received byte (clears rx waiting) */
    volatile uint32_t baud_div;   /* 0x0C  clock cycles per bit                     */
} uart_regs_t;

typedef struct {
    volatile uint32_t dir;        /* 0x00  1 = output                               */
    volatile uint32_t data;       /* 0x04  write: output value, read: pin state     */
} gpio_regs_t;

#define UART  ((uart_regs_t *)UART_BASE)
#define GPIO  ((gpio_regs_t *)GPIO_BASE)

#define UART_TX_BUSY   (1u << 0)
#define UART_RX_VALID  (1u << 1)

#endif
