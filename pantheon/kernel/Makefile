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

VF2 :=

PRELIMINARY := 

BUSYBOX := 

RUNTESTS := 1

QEMU_RISCV := 

TIME_TRACER := 

DEV := 1

SH := 

ifneq ($(MULTICORE), )
	FEATURES += multicore
endif

ifneq ($(TIME_TRACER), )
	FEATURES += time_tracer
endif

ifneq ($(SH), )
	FEATURES += customized-sh
endif

ifneq ($(DEV), )
	FEATURES += dev
endif

ifneq ($(VF2), )
	FEATURES += vf2
endif

ifneq ($(QEMU_RISCV), )
	FEATURES += qemu_riscv
endif


ifneq ($(BUSYBOX), )
	FEATURES += busybox
endif

ifneq ($(PRELIMINARY), )
	FEATURES += preliminary
endif

ifneq ($(RUNTESTS), )
	FEATURES += runtests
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

build: initproc  $(KERNEL_BIN)
	@echo "FINISHED"

initproc:
	@cd ../user/apps && make build
	
.PHONY: kernel build initproc