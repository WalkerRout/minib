#ifndef _UART0_H
#define _UART0_H

#include <stdint.h>

#include "config.h"

#define UART0_DR ((volatile uint8_t *)(UART0_BASE))
#define UART0_FR ((volatile uint8_t *)(UART0_BASE + UART0_FR_OFFSET))

void uart0_write_byte(uint8_t byte);

#endif // _UART0_H
