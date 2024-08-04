KERNEL := pantheon

KERNEL_ELF := ../../target/$(TARGET)/$(MODE)/pantheon
KERNEL_BIN := $(KERNEL_ELF).bin

CARGO_ARGS :=

ifeq ($(MODE),release)
    CARGO_ARGS += --release
endif

FEATURES :=

MULTICORE := 

VF2 :=

PRELIMINARY :=

BUSYBOX := 

RUNTESTS := 

QEMU_RISCV := 

TIME_TRACER := 

UITEST := 1

DEV := 

SH := 

ifneq ($(MULTICORE), )
	FEATURES += multicore
endif

ifneq ($(UITEST), )
	FEATURES += uitest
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



# $(KERNEL_BIN):kernel
# 	@$(OBJCOPY) $(KERNEL_ELF) --strip-all -O binary $(KERNEL_BIN)

kernel:
	@echo "build kernel..."
	mkdir -p .cargo
	cp -rf cargo-config/* .cargo
	cargo build $(CARGO_ARGS)
	@$(OBJCOPY) $(KERNEL_ELF) --strip-all -O binary $(KERNEL_BIN)

build: initproc  kernel
	@echo "FINISHED"

initproc:
	@cd ../user/apps && make build
	
.PHONY: kernel build initproc