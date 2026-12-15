/* A tour of ordinary C on the core: globals, arrays, structs, recursion, signed and
 * unsigned arithmetic, and the operations RV32I has no instruction for (multiply,
 * divide), which the compiler turns into library calls. */
#include "soc.h"

static void putc_(char c)
{
    while (UART->status & UART_TX_BUSY)
        ;
    UART->tx_data = (uint32_t)c;
}

static void puts_(const char *s)
{
    while (*s)
        putc_(*s++);
}

static void put_dec(uint32_t v)                     /* needs divide and remainder */
{
    char tmp[11];
    int n = 0;
    do { tmp[n++] = (char)('0' + v % 10u); v /= 10u; } while (v);
    while (n)
        putc_(tmp[--n]);
}

/* `volatile` so the compiler must really read them: it would otherwise assume that a
 * static zero-initialised variable is zero, and fold the check away. */
static volatile unsigned counter;                   /* .bss: must start at zero      */
static volatile char     zeros[16];                 /* .bss                          */
static int      table[8] = {3, 1, 4, 1, 5, 9, 2, 6};   /* .data: initial values     */
static const char *names[] = {"zero", "one"};    /* .data holding pointers to .rodata */

struct mix { int8_t a; int16_t b; int32_t c; uint8_t d; };

static int fib(int n) { return n < 2 ? n : fib(n - 1) + fib(n - 2); }

int main(void)
{
    /* 1. zero-initialised globals really are zero (the data SRAM was full of junk) */
    if (counter != 0) return 2;
    for (int i = 0; i < 16; i++) if (zeros[i] != 0) return 2;

    /* 2. initialised globals have their values; pointers into constants work */
    int sum = 0;
    for (int i = 0; i < 8; i++) sum += table[i];
    if (sum != 31) return 3;
    if (names[1][0] != 'o' || names[0][3] != 'o') return 3;

    /* 3. an insertion sort over the array */
    for (int i = 1; i < 8; i++) {
        int k = table[i], j = i - 1;
        while (j >= 0 && table[j] > k) { table[j + 1] = table[j]; j--; }
        table[j + 1] = k;
    }
    for (int i = 1; i < 8; i++) if (table[i - 1] > table[i]) return 4;
    if (table[0] != 1 || table[7] != 9) return 4;

    /* 4. recursion uses the stack */
    if (fib(12) != 144) return 5;

    /* 5. multiply and divide are library routines on RV32I */
    volatile uint32_t x = 1234, y = 5678;
    if (x * y != 7006652u) return 6;
    volatile uint32_t big = 100000u;
    if (big / 7u != 14285u || big % 7u != 5u) return 7;

    /* 6. signed and unsigned behave differently */
    volatile int32_t  neg = -8;
    volatile uint32_t uneg = (uint32_t)neg;
    if ((neg >> 1) != -4) return 8;                         /* arithmetic shift   */
    if ((uneg >> 29) != 7u) return 8;                       /* logical shift      */
    if (!(neg < 1) || !(uneg > 1u)) return 8;               /* signed vs unsigned */
    volatile int32_t imin = (int32_t)0x80000000u;
    if (!(imin < 0) || !(imin < 1)) return 8;               /* the INT_MIN corner */

    /* 7. narrow types: byte, halfword and word members next to each other */
    struct mix m;
    m.a = (int8_t)0x80; m.b = (int16_t)0x8001; m.c = (int32_t)0xDEADBEEF; m.d = 0xFE;
    if (m.a != -128 || m.b != -32767 || (uint32_t)m.c != 0xDEADBEEFu || m.d != 254) return 9;
    m.a = 5; m.d = 0xFF;
    if (m.b != -32767 || (uint32_t)m.c != 0xDEADBEEFu) return 9;   /* neighbours intact */
    volatile uint8_t small = 250;
    small = (uint8_t)(small + 10);
    if (small != 4) return 9;                                      /* wraps at 8 bits */

    /* 8. strings */
    char buf[16] = {0};
    const char *src = "silicon";
    int n = 0;
    while (src[n]) { buf[n] = src[n]; n++; }
    for (int i = 0; i < n / 2; i++) { char t = buf[i]; buf[i] = buf[n - 1 - i]; buf[n - 1 - i] = t; }
    if (n != 7 || buf[0] != 'n' || buf[6] != 's') return 10;

    counter = 12345;
    puts_("ctest: fib(12)=");  put_dec((uint32_t)fib(12));
    puts_(" x*y=");            put_dec(x * y);
    puts_(" ");                puts_(buf);
    puts_(" ");                put_dec(counter);
    puts_(" ok\n");
    return 0;
}
