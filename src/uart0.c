#include "uart0.h"

void uart0_write_byte(uint8_t byte) {
  // check if TXFF (tx queue full) bit is set...
  while (*UART0_FR & (1 << 5))
    ;
  // we have an opening!
  *UART0_DR = byte;
}