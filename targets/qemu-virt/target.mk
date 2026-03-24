TARGET_TRIPLE = aarch64-none-elf

simulate: $(BIN_DIR)/$(IMG)
	qemu-system-aarch64 -M virt -cpu cortex-a72 -nographic -kernel $<
