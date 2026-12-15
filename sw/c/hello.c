/* hello.c -- the program of this book: send "hello, world" out of the UART, then report
 * pass. It touches the UART only through the register struct in soc.h. */
#include "soc.h"

static void uart_putc(char c)
{
    while (UART->status & UART_TX_BUSY)
        ;                                   /* wait for the transmitter to be free */
    UART->tx_data = (uint32_t)c;
}

static void uart_puts(const char *s)
{
    while (*s)
        uart_putc(*s++);
}

int main(void)
{
    uart_puts("hello, world\n");
    return 0;
}
