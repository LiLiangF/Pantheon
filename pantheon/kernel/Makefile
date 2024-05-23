KERNEL := pantheon

# KERNEL_RAW 	:= $(TARGET_DIR)/$(KERNEL)
# KERNEL_SYM 	:= $(DEBUG_DIR)/$(KERNEL).sym
# KERNEL_META := $(DEBUG_DIR)/$(KERNEL).txt
# KERNEL_ASM  := $(DEBUG_DIR)/$(KERNEL).asm

KERNEL_ELF := ../../target/$(TARGET)/$(MODE)/pantheon
KERNEL_BIN := $(KERNEL_ELF).bin

CARGO_ARGS := --target $(TARGET) \
	--no-default-features \
	-Zbuild-std=core,compiler_builtins,alloc,panic_abort \
	-Zbuild-std-features=compiler-builtins-mem

ifeq ($(MODE),release)
    CARGO_ARGS += --release
endif

FEATURES :=

MULTICORE := 

ifneq ($(MULTICORE), )
	FEATURES += multicore
endif

ifneq ($(FEATURES), )
    CARGO_ARGS += --features "$(FEATURES)"
endif



$(KERNEL_BIN):kernel
	@$(OBJCOPY) $(KERNEL_ELF) --strip-all -O binary $@

kernel:
	@echo "build kernel..."
	mkdir -p .cargo
	cp -rf cargo-config/* .cargo
	cargo build $(CARGO_ARGS)

# cp $(KERNEL_RAW)  $(KERNEL_SYM)
# rust-strip --strip-debug --strip-symbol="" \
# 	$(KERNEL_RAW) -o $(ROOT)/kernel-qemu
# rust-objdump $(ROOT)/kernel-qemu -CxR > $(KERNEL_META)
# rust-objdump $(ROOT)/kernel-qemu -Cd > $(KERNEL_ASM)

# env:
# 	 (rustup target list | grep "riscv64gc-unknown-none-elf (installed)") || rustup target add $(TARGET)
# 	 cargo install cargo-binutils
# 	 rustup component add rust-src
# 	 rustup component add llvm-tools-preview

build: initproc  $(KERNEL_BIN)
	@echo "FINISHED"

initproc:
	@cd ../lib/libd && cargo build --release
	
.PHONY: kernel build initproc