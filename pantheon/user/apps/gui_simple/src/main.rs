#![no_std]
#![no_main]

use embedded_graphics::prelude::Size;
use libd::syscall::{framebuffer, framebuffer_flush};
pub const VIRTGPU_XRES: u32 = 640;
pub const VIRTGPU_YRES: u32 = 480;
pub const VIRTGPU_LEN: usize = (VIRTGPU_XRES * VIRTGPU_YRES * 4) as usize;

pub struct Display {
    pub size: Size,
    pub fb: &'static mut [u8],
}

impl Display {
    pub fn new(size: Size) -> Self {
        let fb_ptr = framebuffer() as *mut u8;
        let fb = unsafe { core::slice::from_raw_parts_mut(fb_ptr, VIRTGPU_LEN as usize) };
        Self { size, fb }
    }
    pub fn framebuffer(&mut self) -> &mut [u8] {
        self.fb
    }
    pub fn paint_on_framebuffer(&mut self, p: impl FnOnce(&mut [u8]) -> ()) {
        p(self.framebuffer());
        framebuffer_flush();
    }
}

#[no_mangle]
pub fn main() -> i32 {
    let mut disp = Display::new(Size::new(VIRTGPU_XRES, VIRTGPU_YRES));
    disp.paint_on_framebuffer(|fb| {
        for y in 0..VIRTGPU_YRES as usize {
            for x in 0..VIRTGPU_XRES as usize {
                let idx = (y * VIRTGPU_XRES as usize + x) * 4;
                fb[idx] = x as u8;
                fb[idx + 1] = y as u8;
                fb[idx + 2] = (x + y) as u8;
            }
        }
    });
    loop {}
    0
}
