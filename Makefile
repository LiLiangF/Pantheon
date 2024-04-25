export TARGET := riscv64gc-unknown-none-elf
export MODE   ?= release
export BOARD  ?= qemu-virt

export ROOT			:= $(shell pwd)
export TARGET_DIR 	:= $(ROOT)/target/$(TARGET)/$(MODE)
export DEBUG_DIR   	:= $(ROOT)/debug

export ROOTFS  ?= $(ROOT)/part/img/fat32.img
export SBI ?= $(ROOT)/part/bin/rustsbi-qemu.bin

KERNEL_ELF := ./target/$(TARGET)/$(MODE)/pantheon
KERNEL_BIN := $(KERNEL_ELF).bin

export OBJCOPY := rust-objcopy --binary-architecture=riscv64

.PHONY: all build run debug test clean

build: 
	mkdir -p .cargo
	cp -rf cargo-config/* .cargo
	mkdir -p debug
	cd pantheon/kernel && make build

QFLAGS := 
QFLAGS += -m 128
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
	qemu-system-riscv64 $(QFLAGS)

debug-server: build
	qemu-system-riscv64 $(QFLAGS) -s -S

debug-client:
	@riscv64-unknown-elf-gdb -ex 'file $(KERNEL_BIN)' -ex 'set arch riscv:rv64' -ex 'target remote localhost:1234'

# test:
# ifeq ($(MODE),debug)
# 	cargo test --all-targets --features test
# else
# 	cargo bench --all-targets --features test
# endif

clean:
	cargo clean