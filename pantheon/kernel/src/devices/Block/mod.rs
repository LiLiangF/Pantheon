pub mod vf2sd;
pub mod virtio;
use alloc::sync::Arc;

use spin::Once;
use utlis::errno::Errno;

use super::Device;

pub static BLOCK_DEVICE: Once<Arc<dyn BlockDevice>> = Once::new();

pub fn init_block_device(block_device: Arc<dyn BlockDevice>) {
    BLOCK_DEVICE.call_once(|| block_device);
}
pub trait BlockDevice: Device {
    fn read_block(&self, buf: &mut [u8], offset: usize) -> Result<usize, Errno>;
    fn write_block(&self, buf: &[u8], offset: usize) -> Result<usize, Errno>;
    fn read_async_block(&self, block_id: usize, buf: &mut [u8]) -> Result<(), Errno>;
    fn write_async_block(&self, block_id: usize, buf: &[u8]) -> Result<(), Errno>;
    fn size(&self) -> usize;
    fn flush(&self) -> Result<(), Errno>;
}
impl dyn BlockDevice {
    pub fn read(&self, buf: &mut [u8], offset: usize) -> Result<usize, Errno> {
        let mut page_id = offset / PAGE_CACHE_SIZE;
        let mut offset = offset % PAGE_CACHE_SIZE;

        let mut cache_lock = self.cache.lock();
        let len = buf.len();
        let mut count = 0;

        while count < len {
            if !cache_lock.contains(&page_id) {
                let cache = alloc_frames(1);
                let mut cache = FrameTracker::new(cache as usize);
                let start_block = page_id * PAGE_CACHE_SIZE / 512;
                let end_block = start_block + PAGE_CACHE_SIZE / 512;
                for i in start_block..end_block {
                    let target_buf =
                        &mut cache[(i - start_block) * 512..(i - start_block + 1) * 512];
                    self.read_block(i, target_buf).unwrap();
                }
                let old_cache = cache_lock.push(page_id, cache);
                if let Some((id, old_cache)) = old_cache {
                    let start_block = id * PAGE_CACHE_SIZE / 512;
                    let end_block = start_block + PAGE_CACHE_SIZE / 512;
                    for i in start_block..end_block {
                        let target_buf =
                            &old_cache[(i - start_block) * 512..(i - start_block + 1) * 512];
                        self.write_block(i, target_buf).unwrap();
                    }
                }
            }
            let cache = cache_lock.get(&page_id).unwrap();
            let copy_len = min(PAGE_CACHE_SIZE - offset, len - count);
            buf[count..count + copy_len].copy_from_slice(&cache[offset..offset + copy_len]);
            count += copy_len;
            offset = 0;
            page_id += 1;
        }
        Ok(buf.len())
    }
    pub fn write(&self, buf: &[u8], offset: usize) -> Result<usize, Errno> {
        let mut page_id = offset / PAGE_CACHE_SIZE;
        let mut offset = offset % PAGE_CACHE_SIZE;
        let mut cache_lock = self.cache.lock();
        let len = buf.len();
        let mut count = 0;
        while count < len {
            if !cache_lock.contains(&page_id) {
                let device = &self.device;
                let cache = alloc_frames(1);
                let mut cache = FrameTracker::new(cache as usize);
                let start_block = page_id * PAGE_CACHE_SIZE / 512;
                let end_block = start_block + PAGE_CACHE_SIZE / 512;
                for i in start_block..end_block {
                    let target_buf =
                        &mut cache[(i - start_block) * 512..(i - start_block + 1) * 512];
                    device.read_block(i, target_buf).unwrap();
                }
                let old_cache = cache_lock.push(page_id, cache);
                if let Some((id, old_cache)) = old_cache {
                    let start_block = id * PAGE_CACHE_SIZE / 512;
                    let end_block = start_block + PAGE_CACHE_SIZE / 512;
                    for i in start_block..end_block {
                        let target_buf =
                            &old_cache[(i - start_block) * 512..(i - start_block + 1) * 512];
                        device.write_block(i, target_buf).unwrap();
                        self.dirty.lock().retain(|&x| x != id);
                    }
                }
            }
            let cache = cache_lock.get_mut(&page_id).unwrap();
            let copy_len = min(PAGE_CACHE_SIZE - offset, len - count);
            cache[offset..offset + copy_len].copy_from_slice(&buf[count..count + copy_len]);
            count += copy_len;
            offset = (offset + copy_len) % PAGE_CACHE_SIZE;
            page_id += 1;
        }
        Ok(buf.len())
    }
}
