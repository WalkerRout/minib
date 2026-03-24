# must match the name of a subdirectory under targets/
TARGET ?= qemu-virt

RC = rustc
CC = clang
LD = clang
OBJCOPY = llvm-objcopy

BIN = minib.elf
IMG = minib.bin
OBJS_DIR = .objs
BIN_DIR = bin

RCFLAGS = --target=$(RUST_TARGET) --edition 2024 -C opt-level=1 -C panic=abort --emit=obj
ASFLAGS = --target=$(TARGET_TRIPLE) -ffreestanding -nostdlib -O1
LDFLAGS = --target=$(TARGET_TRIPLE) -nostdlib -fuse-ld=lld -T targets/$(TARGET)/linker.ld -Wl,--no-dynamic-linker

SRCS = src/kernel.rs
ASMS = src/boot.S
OBJS = $(OBJS_DIR)/kernel.rs.o $(OBJS_DIR)/boot.S.o

all: $(BIN_DIR)/$(IMG)

# include after all rule; all is default...
include targets/$(TARGET)/target.mk

# rust files
$(OBJS_DIR)/%.rs.o: src/%.rs
	@mkdir -p $(dir $@)
	TARGET_CONFIG=$(CURDIR)/targets/$(TARGET)/config.rs $(RC) $(RCFLAGS) $< -o $@

# assembly files
$(OBJS_DIR)/%.S.o: src/%.S
	@mkdir -p $(dir $@)
	$(CC) $(ASFLAGS) -c $< -o $@

# linking elf
$(BIN_DIR)/$(BIN): $(OBJS)
	@mkdir -p $(dir $@)
	$(LD) $(LDFLAGS) $^ -o $@

# flat bin
$(BIN_DIR)/$(IMG): $(BIN_DIR)/$(BIN)
	$(OBJCOPY) -O binary $< $@

fmt:
	rustfmt $(SRCS)

lint:
	rustfmt --check $(SRCS)

dump: $(BIN_DIR)/$(BIN)
	llvm-objdump -D $<

clean:
	rm -rf $(OBJS_DIR) $(BIN_DIR)

.PHONY: all clean dump simulate fmt lint
