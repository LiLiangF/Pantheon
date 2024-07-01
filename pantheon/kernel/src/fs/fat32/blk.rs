use alloc::sync::Arc;
use core::panic;

use lwext4_rust::{
    bindings::{SEEK_CUR, SEEK_END, SEEK_SET},
    KernelDevOp,
};
use utlis::errno::Errno;

use crate::devices::Block::BLOCK_DEVICE;

pub struct Ext4Block {
    offset: i64,
}

use lazy_static::lazy_static;
unsafe impl Send for Ext4Block {}
unsafe impl Sync for Ext4Block {}

impl KernelDevOp for Ext4Block {
    type DevType = Self;
    fn write(dev: &mut Self, buf: &[u8]) -> Result<usize, i32> {
        let blk_id = dev.offset / 4096;
        BLOCK_DEVICE
            .get()
            .unwrap()
            .write_block(blk_id as usize, buf);
        Ok(buf.len())
    }
    fn read(dev: &mut Self, buf: &mut [u8]) -> Result<usize, i32> {
        let blk_id = dev.offset / 4096;
        BLOCK_DEVICE.get().unwrap().read_block(blk_id as usize, buf);
        Ok(buf.len())
    }
    fn seek(dev: &mut Self, off: i64, whence: i32) -> Result<i64, i32> {
        match whence as u32 {
            SEEK_SET => {
                dev.offset = off;
                // 设置文件指针为距离文件开头 off 个字节的位置
            }
            SEEK_CUR => {
                dev.offset = dev.offset + off;
                // 设置文件指针为当前位置之后 off 个字节的位置
            }
            SEEK_END => {
                panic!("11");
                // 设置文件指针为距离文件末尾 off 个字节的位置
            }
            // 张锦轩要修改
            _ => return Err(0), // 无效的 whence 值
        }
        Ok(dev.offset.into())
    }
    fn flush(dev: &mut Self) -> Result<usize, i32> {
        BLOCK_DEVICE.get().unwrap().flush();
        Ok(1)
    }
}

// Refer to the examples provided by virtio_drivers for implementation.
// [reference](https://github.com/rcore-os/virtio-drivers/tree/master/examples/riscv)

impl Ext4Block {
    pub fn new() -> Self {
        Self { offset: 0 }
    }
}
// lazy_static! {
//     pub static ref BLOCKDEVICE: Arc<dyn KernelDevOp<DevType = Ext4Block>> =
//         Arc::new(Ext4Block::new());
// }
