use core::ptr;

use crate::config;

pub fn write_byte(byte: u8) {
    let dr = config::UART0_BASE as *mut u8;
    let fr = (config::UART0_BASE + config::UART0_FR_OFFSET) as *const u8;
    unsafe {
        // spin until TXFF (bit 5) is clear
        while ptr::read_volatile(fr) & (1 << 5) != 0 {}
        ptr::write_volatile(dr, byte);
    }
}
