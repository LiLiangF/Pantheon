export TARGET := riscv64gc-unknown-none-elf
export MODE   ?= release
export BOARD  ?= qemu-virt

export ROOT			:= $(shell pwd)
export TARGET_DIR 	:= $(ROOT)/target/$(TARGET)/$(MODE)
export DEBUG_DIR   	:= $(ROOT)/debug

export ROOTFS  ?= $(ROOT)/part/img/fat32.img
export SBI ?= $(ROOT)/part/bin/rustsbi-$(BOARD).bin

export KERNEL_ELF := ./target/$(TARGET)/$(MODE)/pantheon
export KERNEL_BIN := $(KERNEL_ELF).bin

.PHONY: all build run debug test clean

all: build

build:initproc
	mkdir -p .cargo
	cp -rf cargo-config/* .cargo
	mkdir -p debug
	cd pantheon/kernel && make build
	cp $(SBI) $(ROOT)/sbi-qemu

# QEMU_ARGS := -monitor stdio \
# 	-kernel $(KERNEL_BIN) \
# 	-nographic \
# 	-serial file:debug/qemu.log \
# 	-smp 2 -m 128M \
# 	-drive file=$(ROOTFS),if=none,format=raw,id=x0 \
# 	-device virtio-blk-device,drive=x0,bus=virtio-mmio-bus.0


QFLAGS := 
QFLAGS += -m 128M
QFLAGS += -machine virt 
QFLAGS += -nographic
QFLAGS += -smp 2
QFLAGS += -kernel $(KERNEL_BIN)
QFLAGS += -drive file=$(ROOTFS),if=none,format=raw,id=x0 
QFLAGS += -device virtio-blk-device,drive=x0,bus=virtio-mmio-bus.0 
ifeq ($(BOARD), qemu-virt)
	QFLAGS += -bios sbi-qemu
endif

run: build
	@echo $(KERNEL_BIN)
	qemu-system-riscv64 $(QFLAGS)


gdbserver: build
	@qemu-system-riscv64 $(QFLAGS) -s -S

gdbclient:
	@riscv64-unknown-elf-gdb -ex 'file $(KERNEL_ELF)' -ex 'set arch riscv:rv64' -ex 'target remote localhost:1234'

test:
ifeq ($(MODE),debug)
	cargo test --all-targets --features test
else
	cargo bench --all-targets --features test
endif

clean:
	cargo clean

initproc:
	cd pantheon/lib/libd && cargo build --release