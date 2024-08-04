#!/bin/bash
elf_path="target/riscv64gc-unknown-none-elf/release"

rm -f fs.img
dd if=/dev/zero of=fs.img bs=3M count=16
mkfs.ext4 fs.img
mkdir fs
sudo mount -o loop fs.img fs
find $elf_path -maxdepth 1 -type f -exec file {} \; | grep "\<ELF\>" | awk -F ':' '{print $1}' | while read line
do
    sudo cp $line fs/
done
sudo cp fs_data/* fs/
sleep 0.1
sudo umount fs
rmdir fs