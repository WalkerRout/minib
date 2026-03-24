#![no_std]
#![no_main]

use core::panic::PanicInfo;

mod config;
mod never;
mod uart0;

use never::Never;

use uart0::write_byte;

#[panic_handler]
fn panic(_: &PanicInfo) -> Never {
    loop {}
}

fn print(msg: &[u8]) {
    for &byte in msg {
        write_byte(byte);
    }
}

#[unsafe(no_mangle)]
pub extern "C" fn kmain() {
    let msg = b"hello, world!\n";
    print(msg);
    loop {}
}
