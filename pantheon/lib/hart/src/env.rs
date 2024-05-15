use riscv::register::sstatus;
use utlis::riscv::{enable_visit_user_memory, interrupt_disable};

pub struct EnvContext {
    sum: usize,
}

impl EnvContext {
    pub const fn new() -> Self {
        Self { sum: 0 }
    }
    pub fn sum_inc(&mut self) {
        if self.sum == 0 {
            enable_visit_user_memory();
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
                    enable_visit_user_memory();
                } else {
                    sstatus::clear_sum();
                }
            }
        }
    }
}
