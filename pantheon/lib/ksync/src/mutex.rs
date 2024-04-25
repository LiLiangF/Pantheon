use kernel_sync::{ticket::TicketMutexGuard, LockAction};
use utlis::interrupt::{interrupt_disable, interrupt_enable, is_interrupt_enable};

pub type SpinMutex<T> = kernel_sync::spin::SpinMutex<T, KernelLockAction>;
pub type TicketMutex<T> = kernel_sync::ticket::TicketMutex<T, KernelLockAction>;
pub type RwLock<T> = kernel_sync::RwLock<T>;
pub type Mutex<T> = TicketMutex<T>;
pub type MutexGuard<'a, T> = TicketMutexGuard<'a, T, KernelLockAction>;

pub struct KernelLockAction;
impl LockAction for KernelLockAction {
    #[inline(always)]
    fn before_lock() {
        push_off();
    }
    #[inline(always)]
    fn after_lock() {
        pop_off();
    }
}

pub(crate) fn push_off() {
    SieGuard::new();
}

pub(crate) fn pop_off() {}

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
pub trait MutexSupport {
    /// Guard data
    type GuardData;
    /// Called before lock() & try_lock()
    fn before_lock() -> Self::GuardData;
    /// Called when MutexGuard dropping
    fn after_lock(_: &mut Self::GuardData);
}

/// Spin MutexSupport
pub struct Spin;

impl MutexSupport for Spin {
    type GuardData = ();
    #[inline(always)]
    fn before_lock() -> Self::GuardData {}
    #[inline(always)]
    fn after_lock(_: &mut Self::GuardData) {}
}

/// Sie Guard
pub struct SieGuard2(bool);

impl SieGuard2 {
    /// Construct a SieGuard
    pub fn new() -> Self {
        Self({
            let a = is_interrupt_enable();
            interrupt_disable();
            a
        })
    }
}
impl Default for SieGuard2 {
    fn default() -> Self {
        Self::new()
    }
}

impl Drop for SieGuard2 {
    fn drop(&mut self) {
        if self.0 {
            interrupt_enable();
        }
    }
}
/// SpinNoIrq MutexSupport
pub struct SpinNoIrq;

impl MutexSupport for SpinNoIrq {
    type GuardData = SieGuard2;
    #[inline(always)]
    fn before_lock() -> Self::GuardData {
        SieGuard2::new()
    }
    #[inline(always)]
    fn after_lock(_: &mut Self::GuardData) {}
}

// pub(crate) fn push_off() {
//     let old = is_interrupt_enable();
//     interrupt_disable();
//     let mut cpu = get_current_processor();
//     if cpu.noff == 0 {
//         cpu.interrupt_enable = old;
//     }
//     cpu.noff += 1;
// }

// pub(crate) fn pop_off() {
//     let mut cpu = get_current_processor();
//     if is_interrupt_enable() || cpu.noff < 1 {
//         panic!("pop_off");
//     }
//     cpu.noff -= 1;
//     let should_enable = cpu.noff == 0 && cpu.interrupt_enable;
//     drop(cpu);
//     // NOTICE: intr_on() may lead to an immediate inerrupt, so we *MUST*
// drop(cpu)     // in advance.
//     if should_enable {
//         interrupt_enable();
//     }
// }
