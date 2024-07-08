use alloc::sync::Arc;
use core::panic;

use lwext4_rust::{
    bindings::{SEEK_CUR, SEEK_END, SEEK_SET},
    KernelDevOp,
};
use utlis::errno::Errno;
const BLOCK_SIZE: usize = 512;
use crate::devices::Block::BLOCK_DEVICE;

pub struct Ext4Block {
    block_id: usize,
    offset: usize,
}

use lazy_static::lazy_static;
unsafe impl Send for Ext4Block {}
unsafe impl Sync for Ext4Block {}

impl Ext4Block {
    pub fn new() -> Self {
        Self {
            block_id: 0,
            offset: 0,
        }
    }
    pub fn size(&self) -> u64 {
        BLOCK_DEVICE.get().unwrap().size() as u64 * BLOCK_SIZE as u64
    }

    pub fn position(&self) -> u64 {
        (self.block_id * BLOCK_SIZE + self.offset) as u64
    }
    pub fn set_position(&mut self, pos: u64) {
        self.block_id = pos as usize / BLOCK_SIZE;
        self.offset = pos as usize % BLOCK_SIZE;
    }
    pub fn read_one(&mut self, buf: &mut [u8]) -> Result<usize, i32> {
        // info!("block id: {}", self.block_id);
        let read_size = if self.offset == 0 && buf.len() >= BLOCK_SIZE {
            // whole block
            BLOCK_DEVICE
                .get()
                .unwrap()
                .read_block(self.block_id, &mut buf[0..BLOCK_SIZE]);
            self.block_id += 1;
            BLOCK_SIZE
        } else {
            // partial block
            let mut data = [0u8; BLOCK_SIZE];
            let start = self.offset;
            let count = buf.len().min(BLOCK_SIZE - self.offset);
            if start > BLOCK_SIZE {
                println!("block size: {} start {}", BLOCK_SIZE, start);
            }

            BLOCK_DEVICE
                .get()
                .unwrap()
                .read_block(self.block_id, &mut data);
            buf[..count].copy_from_slice(&data[start..start + count]);

            self.offset += count;
            if self.offset >= BLOCK_SIZE {
                self.block_id += 1;
                self.offset -= BLOCK_SIZE;
            }
            count
        };
        Ok(read_size)
    }
    pub fn write_one(&mut self, buf: &[u8]) -> Result<usize, i32> {
        let write_size = if self.offset == 0 && buf.len() >= BLOCK_SIZE {
            // whole block

            BLOCK_DEVICE
                .get()
                .unwrap()
                .write_block(self.block_id, &buf[0..BLOCK_SIZE]);
            self.block_id += 1;
            BLOCK_SIZE
        } else {
            // partial block
            let mut data = [0u8; BLOCK_SIZE];
            let start = self.offset;
            let count = buf.len().min(BLOCK_SIZE - self.offset);
            BLOCK_DEVICE
                .get()
                .unwrap()
                .read_block(self.block_id, &mut data);
            data[start..start + count].copy_from_slice(&buf[..count]);

            BLOCK_DEVICE
                .get()
                .unwrap()
                .write_block(self.block_id, &data);

            self.offset += count;
            if self.offset >= BLOCK_SIZE {
                self.block_id += 1;
                self.offset -= BLOCK_SIZE;
            }
            count
        };
        Ok(write_size)
    }
}
impl KernelDevOp for Ext4Block {
    type DevType = Self;
    fn write(dev: &mut Self, mut buf: &[u8]) -> Result<usize, i32> {
        let mut write_len = 0;
        while !buf.is_empty() {
            match dev.write_one(buf) {
                Ok(0) => break,
                Ok(n) => {
                    buf = &buf[n..];
                    write_len += n;
                }
                Err(_e) => return Err(-1),
            }
        }
        // println!("WRITE rt len={}", write_len);
        Ok(write_len)
    }
    fn read(dev: &mut Self, mut buf: &mut [u8]) -> Result<usize, i32> {
        // println!("READ block device buf={}", buf.len());
        let mut read_len = 0;
        while !buf.is_empty() {
            match dev.read_one(buf) {
                Ok(0) => break,
                Ok(n) => {
                    let tmp = buf;
                    buf = &mut tmp[n..];
                    read_len += n;
                }
                Err(_e) => return Err(-1),
            }
        }
        Ok(read_len)
    }
    fn seek(dev: &mut Self, off: i64, whence: i32) -> Result<i64, i32> {
        let size = dev.size();
        // println!(
        //     "SEEK block device size:{}, pos:{}, offset={}, whence={}",
        //     size,
        //     &dev.position(),
        //     off,
        //     whence
        // );
        let new_pos = match whence as u32 {
            lwext4_rust::bindings::SEEK_SET => Some(off),
            lwext4_rust::bindings::SEEK_CUR => {
                dev.position().checked_add_signed(off).map(|v| v as i64)
            }
            lwext4_rust::bindings::SEEK_END => size.checked_add_signed(off).map(|v| v as i64),
            _ => {
                println!("invalid seek() whence: {}", whence);
                Some(off)
            }
        }
        .ok_or(-1)?;

        if new_pos as u64 > size {
            println!("Seek beyond the end of the block device");
        }
        dev.set_position(new_pos as u64);
        Ok(new_pos)
    }
    fn flush(dev: &mut Self) -> Result<usize, i32> {
        BLOCK_DEVICE.get().unwrap().flush();
        Ok(1)
    }
}

// Refer to the examples provided by virtio_drivers for implementation.
// [reference](https://github.com/rcore-os/virtio-drivers/tree/master/examples/riscv)

// lazy_static! {
//     pub static ref BLOCKDEVICE: Arc<dyn KernelDevOp<DevType = Ext4Block>> =
//         Arc::new(Ext4Block::new());
// }
