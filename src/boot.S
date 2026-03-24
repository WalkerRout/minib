.section .text.boot

# expose _start symbol to linker script...
.global _start
_start:
	# disable exceptions/interrupts
	msr DAIFSet, #0xf
	
	# park cores by testing aff0
	mrs x0, MPIDR_EL1
	and x0, x0, #0xff
	cbnz x0, .hang

	# setup stack at top of memory/ram region
	ldr x0, =_stack_top
	mov sp, x0

	# call main
	bl kmain

# do none
.hang:
	wfi
	b .hang
