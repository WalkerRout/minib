#![no_std]
#![no_main]

use core::panic::PanicInfo;
use core::ptr;

mod never;

use never::Never;

#[panic_handler]
fn panic(_: &PanicInfo) -> Never {
    loop {}
}

const UART0_BASE: usize = 0x09000000;
const UART0_FR_OFFSET: usize = 0x18;

fn uart0_write_byte(byte: u8) {
    let dr = UART0_BASE as *mut u8;
    let fr = (UART0_BASE + UART0_FR_OFFSET) as *const u8;
    unsafe {
        // spin until TXFF (bit 5) is clear
        while ptr::read_volatile(fr) & (1 << 5) != 0 {}
        ptr::write_volatile(dr, byte);
    }
}

fn print(msg: &[u8]) {
    for &byte in msg {
        uart0_write_byte(byte);
    }
}

#[unsafe(no_mangle)]
pub extern "C" fn kmain() {
    let msg = b"hello, world!\n";
    print(msg);
    loop {}
}
