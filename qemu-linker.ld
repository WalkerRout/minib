# aarch64 -M virt -cpu cortex-a72

ENTRY(_start);

MEMORY {
	RAM (rwx) : ORIGIN = 0x40000000, LENGTH = 128M
}

_stack_top = ORIGIN(RAM) + LENGTH(RAM);

SECTIONS {
	. = 0x40000000;

	.text : { 
		*(.text.boot)
		*(.text*)
	}

	.rodata : {
		*(.rodata*)
	}

	.data : {
		*(.data*)
	}

	.bss : {
		*(.bss*)
		# thanks fortran
		*(COMMON)
	}
}