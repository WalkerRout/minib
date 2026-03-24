#ifndef _UART0_H
#define _UART0_H

#include <stdint.h>

// todo move into impl specific target/
#define UART0_DR ((volatile uint8_t *)0x09000000)
#define UART0_FR ((volatile uint8_t *)0x09000018)

void uart0_write_byte(uint8_t byte);

#endif // _UART0_H