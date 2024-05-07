use log::debug;
use utlis::riscv::allow_access_user_memory;

use crate::task::processor::SumGuard;

/// Thread id
pub struct TidHandle(pub usize);

/// Tid address which may be set by `set_tid_address` syscall
pub struct TidAddress {
    /// Address
    pub addr: usize,
}

impl Drop for TidAddress {
    fn drop(&mut self) {
        debug!("Drop tid address {:#x}", self.addr);
        allow_access_user_memory();
        unsafe {
            *(self.addr as *mut usize) = 0;
        }
        // if futex_wake(self.addr, 1).is_err() {
        //     warn!("futex wake failed when thread died");
        // }
    }
}
