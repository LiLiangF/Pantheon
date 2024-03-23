KERNEL := pantheon
KERNEL_ELF := ../../target/$(TARGET)/$(MODE)/pantheon
KERNEL_BIN := $(KERNEL_ELF).bin

KERNEL_RAW 	:= $(TARGET_DIR)/$(KERNEL)
KERNEL_SYM 	:= $(DEBUG_DIR)/$(KERNEL).sym
KERNEL_META := $(DEBUG_DIR)/$(KERNEL).txt
KERNEL_ASM  := $(DEBUG_DIR)/$(KERNEL).asm


OBJCOPY := rust-objcopy --binary-architecture=riscv64

CARGO_ARGS := --target $(TARGET) \
	--no-default-features \
	--features $(BOARD) \
	-Zbuild-std=core,compiler_builtins,alloc,panic_abort \
	-Zbuild-std-features=compiler-builtins-mem

ifeq ($(MODE),release)
    CARGO_ARGS += --release
endif

.PHONY: build

$(KERNEL_BIN):
	@$(OBJCOPY) $(KERNEL_ELF) --strip-all -O binary $@

build:
	mkdir -p .cargo
	cp -rf cargo-config/* .cargo
	cargo build $(CARGO_ARGS)
	@echo $(KERNEL_BIN)
	make $(KERNEL_BIN)
	cp $(KERNEL_RAW)  $(KERNEL_SYM)
	rust-strip --strip-debug --strip-symbol="" \
		$(KERNEL_RAW) -o $(ROOT)/kernel-qemu
	rust-objdump $(ROOT)/kernel-qemu -CxR > $(KERNEL_META)
	rust-objdump $(ROOT)/kernel-qemu -Cd > $(KERNEL_ASM)


initproc:
	@echo "2"
	cd ../lib/libd && cargo build --release --target $(TARGET)