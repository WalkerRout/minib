#include <stddef.h>
#include <stdint.h>

#include "uart0.h"

void print(const char *msg) {
  while (*msg) {
    uart0_write_byte((uint8_t)*msg++);
  }
}

void kmain(void) {
  const char *msg = "hello, world!\n";
  print(msg);
  for (;;)
    ;
}
