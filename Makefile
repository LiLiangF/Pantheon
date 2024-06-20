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

SDCARD_BAK = $(ROOTFS).bak

export OBJCOPY := rust-objcopy --binary-architecture=riscv64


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
QFLAGS += -kernel kernel-qemu
QFLAGS += -drive file=$(SDCARD_BAK),if=none,format=raw,id=x0 
QFLAGS += -device virtio-blk-device,drive=x0,bus=virtio-mmio-bus.0 

ifeq ($(BOARD), qemu-virt)
	QFLAGS += -bios sbi-qemu
endif

sdcard:
	@cd testsuits/ \
	&& docker run --rm -it -v $$(pwd):/code --privileged --entrypoint make alphamj/os-contest:v7.7 -C /code sdcard \
	&& mv sdcard.img $(SDCARD_BAK) \
	&& cp $(SDCARD_BAK) $(ROOTFS)
	@echo 'sdcard.img, sdcard.img.bak have been created successfully! You are ready to go :-)'

backup: 
	@cp $(ROOTFS) $(SDCARD_BAK) 

sbi-qemu:
	@cp $(SBI) sbi-qemu

run: sbi-qemu build backup
	@cp $(KERNEL_BIN) kernel-qemu
	qemu-system-riscv64 $(QFLAGS)
	rm -f $(ROOTFS)
	mv $(SDCARD_BAK) $(ROOTFS)

qemu-dtb:backup
	qemu-system-riscv64 $(QFLAGS) -machine dumpdtb=qemu.dtb
	@dtc -o qemu.dts -O dts -I dtb qemu.dtb
	rm -f $(ROOTFS)
	mv $(SDCARD_BAK) $(ROOTFS)

debug: build
	qemu-system-riscv64 $(QFLAGS) -s -S

debug-client:
	@riscv64-unknown-elf-gdb -ex 'file $(KERNEL_BIN)' -ex 'set arch riscv:rv64' -ex 'target remote localhost:1234'

clean:
	@rm -f kernel-qemu
	@rm -f sbi-qemu
	cargo clean

all: sbi-qemu build
	@cp $(KERNEL_BIN) kernel-qemu

.PHONY: all build run debug clean debug-client sbi-qemu backup sdcard