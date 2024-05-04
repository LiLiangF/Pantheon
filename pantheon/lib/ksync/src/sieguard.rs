use utlis::interrupt::{interrupt_disable, interrupt_enable, is_interrupt_enable};

pub struct SieGuard(bool);

impl SieGuard {
    /// Construct a SieGuard
    pub fn new() -> Self {
        Self({
            interrupt_disable();
            is_interrupt_enable()
        })
    }
}

impl Default for SieGuard {
    fn default() -> Self {
        Self::new()
    }
}

impl Drop for SieGuard {
    fn drop(&mut self) {
        if self.0 {
            interrupt_enable();
        }
    }
}
