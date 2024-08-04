export TARGET := riscv64gc-unknown-none-elf
export MODE   ?= release
export BOARD  ?= qemu-virt

export ROOT			:= $(shell pwd)
export TARGET_DIR 	:= $(ROOT)/target/$(TARGET)/$(MODE)

export ROOTFS  ?= $(ROOT)/part/img/sdcard.img

export TESTFS  ?= $(ROOT)/fs.img


export SBI ?= $(ROOT)/part/bin/rustsbi-qemu.bin

KERNEL_ELF := ./target/$(TARGET)/$(MODE)/pantheon
KERNEL_BIN := $(KERNEL_ELF).bin

SDCARD_BAK = $(ROOTFS).bak
FS_BAK = $(TESTFS).bak
# FS_IMG_DIR := .

# FS_IMG := $(FS_IMG_DIR)/sdcard.img

# FS := ext4

# TEST_DIR := ./tests/24/final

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


backup: 
	@cp $(ROOTFS) $(SDCARD_BAK) 

fs-backup: 
	@cp $(TESTFS) $(FS_BAK) 

sbi-qemu:
	@cp $(SBI) sbi-qemu

run: sbi-qemu build backup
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

# fs-img:
# 	@echo "\e[49;34m\e[1m----------Making fs.img-----------\e[0m"
# 	@rm -f $(FS_IMG)
# 	@mkdir -p $(FS_IMG_DIR)
# 	@mkdir -p mnt
# 	@dd if=/dev/zero of=$(FS_IMG) count=2048 bs=1M
# 	@mkfs.ext4  -F -O ^metadata_csum_seed $(FS_IMG)
# 	@echo "making ext4 image by using $(TEST_DIR)"
# 	@mount $(FS_IMG) mnt
# 	@cp -r $(TEST_DIR)/* mnt
# 	@umount mnt
# 	@rm -rf mnt
# 	@chmod 777 $(FS_IMG)
# 	@echo "building fs-img finished"


build-gui:
	@echo "\e[49;34m\e[1m----------Building user-----------\e[0m"
	@cd pantheon/user/apps && make build
	@echo "\e[49;34m\e[1m----------Making fs.img-----------\e[0m"
	@./make_fs.sh
	@echo "\e[49;34m\e[1m----------Building kernel---------\e[0m"
	@cd pantheon/kernel && make kernel

run-uitest: sbi-qemu build-gui fs-backup
	@echo "\e[49;34m\e[1m----------GUI Test-----------\e[0m"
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

.PHONY: all build run debug clean debug-client sbi-qemu backup sdcard fs-backup fs-img build-gui