use ktime::set_next_trigger;
use log::{debug, info};
use riscv::register::{
    mcause::{Exception, Interrupt, Trap},
    sepc, stval,
};
use utlis::interrupt::check_timer_interrupt_pending;

pub trait TrapHandler {
    fn user_trap_handler(&self);
    fn kernel_trap_handler(&self, sp: usize);
}

impl TrapHandler for Trap {
    fn kernel_trap_handler(&self, sp: usize) {
        let stval = stval::read();
        let sepc = sepc::read();
        match self {
            Trap::Interrupt(Interrupt::SupervisorTimer) => {
                info!("[kernel] timer interrupt");
                // write_irq_info(1);
                // check_timer_queue();
                // solve_futex_wait();
                set_next_trigger();
                // set_next_trigger_in_kernel();
                todo!()
            }
            Trap::Exception(Exception::StorePageFault) => {
                debug!(
                    "[kernel] {:?} in kernel, stval:{:#x?} sepc:{:#x?}",
                    self, stval, sepc
                );
                {
                    // let phy = mem::query_kernel_space(stval);
                    debug!("physical address: {:#x?}", phy);
                    todo!()
                }
            }
            Trap::Exception(_) => {
                panic!(
                    "unhandled trap: {:?}, stval: {:#x?}, sepc: {:#x}, sp: {:#x}",
                    self, stval, sepc, sp
                )
            }
            Trap::Interrupt(Interrupt::SupervisorExternal) => {
                // external_interrupt_handler();
                todo!()
            }
            _ => {
                panic!(
                    "unhandled trap: {:?}, stval: {:?}, sepc: {:x}",
                    self, stval, sepc
                )
            }
        }
        // check timer interrupt
        check_timer_interrupt_pending();
    }

    fn user_trap_handler(&self) {
        todo!()
    }
}
