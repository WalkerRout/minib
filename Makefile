# recursive wildcard match, finds full paths for files in subdirs
rwildcard = $(wildcard $(1)/$(2)) $(foreach d,$(wildcard $(1)/*),$(call rwildcard,$(d),$(2)))

CC      = clang
LD      = clang
OBJCOPY = llvm-objcopy

BIN      = minib.elf
IMG      = minib.bin
OBJS_DIR = .objs
BIN_DIR  = bin

WARNINGS = -Wall -Wextra -Wpedantic -Werror -Wformat=2 -Wconversion -Wimplicit-fallthrough
# nostdlib is a bit redundant for compile flags, but it does supress some implicit behaviours (memcpy)
CCFLAGS = --target=aarch64-none-elf -ffreestanding -nostdlib -O1 -Iinclude/ $(WARNINGS)
# use-ld specifies ld.lld, llvms builtin linker, not system ld...
LDFLAGS = --target=aarch64-none-elf -nostdlib -fuse-ld=lld -T qemu-linker.ld -Wl,--no-dynamic-linker

SRCS = $(call rwildcard,src,*.c)
ASMS = $(call rwildcard,src,*.S)
HDRS = $(call rwildcard,include,*.h)
OBJS = $(patsubst src/%,$(OBJS_DIR)/%.o,$(SRCS) $(ASMS))

all: $(BIN_DIR)/$(IMG)

# c files
$(OBJS_DIR)/%.c.o: src/%.c
	@mkdir -p $(dir $@)
	$(CC) $(CCFLAGS) -c $< -o $@

# assembly files
# (identical body to the above c file rule)
$(OBJS_DIR)/%.S.o: src/%.S
	@mkdir -p $(dir $@)
	$(CC) $(CCFLAGS) -c $< -o $@

# linking elf
$(BIN_DIR)/$(BIN): $(OBJS)
	@mkdir -p $(dir $@)
	$(LD) $(LDFLAGS) $^ -o $@

# flat bin
$(BIN_DIR)/$(IMG): $(BIN_DIR)/$(BIN)
	$(OBJCOPY) -O binary $< $@

fmt:
	clang-format -i $(SRCS) $(HDRS)

lint:
	clang-format --dry-run --Werror $(SRCS) $(HDRS)

clean:
	rm -rf $(OBJS_DIR) $(BIN_DIR)

simulate: $(BIN_DIR)/$(IMG)
	qemu-system-aarch64 -M virt -cpu cortex-a72 -nographic -kernel $<

.PHONY: all clean dump simulate fmt lint