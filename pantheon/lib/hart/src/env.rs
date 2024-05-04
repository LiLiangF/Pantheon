use alloc::sync::Arc;
use core::cell::SyncUnsafeCell;

use riscv::register::sstatus;
use utlis::riscv::{allow_access_user_memory, interrupt_disable};

pub struct EnvContext {
    sie: usize,
    sum: usize,
}

impl EnvContext {
    pub const fn new() -> Self {
        Self { sie: 0, sum: 0 }
    }
    pub fn sum_inc(&mut self) {
        if self.sum == 0 {
            allow_access_user_memory();
        }
        self.sum += 1
    }

    pub fn sum_dec(&mut self) {
        if self.sum == 1 {
            unsafe {
                sstatus::clear_sum();
            }
        }
        self.sum -= 1
    }

    pub fn env_change(new: &Self, old: &Self) {
        unsafe {
            if (new.sum > 0) != (old.sum > 0) {
                if new.sum > 0 {
                    allow_access_user_memory();
                } else {
                    sstatus::clear_sum();
                }
            }
            interrupt_disable();
        }
    }
}
