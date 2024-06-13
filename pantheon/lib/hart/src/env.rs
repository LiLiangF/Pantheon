use arch::interrupt::{disable_visit_user_memory, enable_visit_user_memory};
use riscv::register::sstatus;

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
            disable_visit_user_memory()
        }
        self.sum -= 1
    }

    pub fn env_change(new: &Self, old: &Self) {
        unsafe {
            if (new.sum > 0) != (old.sum > 0) {
                if new.sum > 0 {
                    enable_visit_user_memory();
                } else {
                    disable_visit_user_memory()
                }
            }
        }
    }
}
