KERNEL := pantheon

KERNEL_RAW 	:= $(TARGET_DIR)/$(KERNEL)
KERNEL_SYM 	:= $(DEBUG_DIR)/$(KERNEL).sym
KERNEL_META := $(DEBUG_DIR)/$(KERNEL).txt
KERNEL_ASM  := $(DEBUG_DIR)/$(KERNEL).asm

KERNEL_ELF := ../../target/$(TARGET)/$(MODE)/pantheon
KERNEL_BIN := $(KERNEL_ELF).bin

CARGO_ARGS := --target $(TARGET) \
	--no-default-features \
	--features $(BOARD) \
	-Zbuild-std=core,compiler_builtins,alloc,panic_abort \
	-Zbuild-std-features=compiler-builtins-mem

ifeq ($(MODE),release)
    CARGO_ARGS += --release
endif

.PHONY: build

$(KERNEL_BIN):kernel
	@$(OBJCOPY) $(KERNEL_ELF) --strip-all -O binary $@

kernel:
	@echo "build kernel..."
	cargo build --release --target $(TARGET) 


env:
	 (rustup target list | grep "riscv64gc-unknown-none-elf (installed)") || rustup target add $(TARGET)
	 cargo install cargo-binutils
	 rustup component add rust-src
	 rustup component add llvm-tools-preview

build: env initproc  $(KERNEL_BIN)
	@echo "FINISHED"

initproc:
	@cd ../crates/libd && cargo build --release