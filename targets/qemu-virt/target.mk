TARGET_TRIPLE = aarch64-none-elf
RUST_TARGET = aarch64-unknown-none

simulate: $(BIN_DIR)/$(IMG)
	qemu-system-aarch64 -M virt -cpu cortex-a72 -nographic -kernel $<
