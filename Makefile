export TARGET := riscv64gc-unknown-none-elf
export MODE   ?= release
export BOARD  ?= qemu-virt

export ROOT			:= $(shell pwd)
export TARGET_DIR 	:= $(ROOT)/target/$(TARGET)/$(MODE)

export ROOTFS  ?= $(ROOT)/part/img/sdcard-riscv.img

export TESTFS  ?= $(ROOT)/fs.img


export SBI ?= $(ROOT)/part/bin/rustsbi-qemu.bin

KERNEL_ELF := ./target/$(TARGET)/$(MODE)/pantheon
KERNEL_BIN := $(KERNEL_ELF).bin

SDCARD_BAK = $(ROOTFS).bak
FS_BAK = $(TESTFS).bak

export OBJCOPY := rust-objcopy --binary-architecture=riscv64


build: 
	mkdir -p .cargo
	cp -rf cargo-config/* .cargo
	cd pantheon/kernel && make build

QFLAGS := 
QFLAGS += -m 128
QFLAGS += -machine virt 
QFLAGS += -nographic
QFLAGS += -smp 2
QFLAGS += -kernel kernel-qemu
QFLAGS += -drive file=$(SDCARD_BAK),if=none,format=raw,id=x0 
QFLAGS += -device virtio-blk-device,drive=x0,bus=virtio-mmio-bus.0 
QFLAGS += -device virtio-net-device,netdev=net -netdev user,id=net
ifeq ($(BOARD), qemu-virt)
	QFLAGS += -bios sbi-qemu
endif

# File targets
$(KERNEL_ASM): $(KERNEL_ELF)
	@$(OBJDUMP) $(DISASM_ARGS) $(KERNEL_ELF) > $(KERNEL_ASM)
	@echo "Updated: $(KERNEL_ASM)"

backup: 
	@cp $(ROOTFS) $(SDCARD_BAK) 

fs-backup: 
	@cp $(TESTFS) $(FS_BAK) 

sbi-qemu:
	@cp $(SBI) sbi-qemu

run: sbi-qemu  backup
	@cp $(KERNEL_BIN) kernel-qemu
	qemu-system-riscv64 $(QFLAGS)
	rm -f $(SDCARD_BAK)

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

run-uitest: sbi-qemu fs-backup
	@cp $(KERNEL_BIN) kernel-qemu
	@qemu-system-riscv64 \
		-machine virt \
		-nographic \
		-kernel kernel-qemu \
		-drive file=$(FS_BAK),if=none,format=raw,id=x0 \
		-vnc :0\
	        -device virtio-blk-device,drive=x0,bus=virtio-mmio-bus.0 \
		-device virtio-net-device,netdev=net -netdev user,id=net\
		-device virtio-gpu-device,xres=640,yres=480\
		-device virtio-mouse-device\
		-device virtio-keyboard-device
	rm -f $(FS_BAK)

all: sbi-qemu build
	@cp $(KERNEL_BIN) kernel-qemu

.PHONY: all build run debug clean debug-client sbi-qemu backup sdcard fs-backup