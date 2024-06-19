//! trap 处理模块
//!
//! 根据 trap 发生的原因进行分发处理

use kmem::address::VirtAddr;
use log::{debug, error, info, warn};
use riscv::register::{
    scause::{self, Exception, Interrupt, Trap},
    sepc, stval,
};
use task::ops::yield_now;
use time_tracer::set_next_trigger;

use super::set_kernel_trap_entry;
use crate::{
    syscall::syscall,
    task::processor::{take_current_task, take_current_trap_cx},
};

/// 内核态 trap 发生时的处理函数
#[no_mangle]
pub fn kernel_trap_handler() {
    error!(
        "[kernel] {:?}(scause:{}) in application, bad addr = {:#x}",
        scause::read().cause(),
        scause::read().bits(),
        stval::read(),
    );
    panic!(
        "a trap {:?} from kernel! stval {:#x}",
        scause::read().cause(),
        stval::read(),
    );
}

/// 用户态 trap 发生时的处理函数
#[no_mangle]
pub async fn user_trap_handler() {
    info!("[user_trap_handler]");
    set_kernel_trap_entry();
    let scause = scause::read();
    let stval = stval::read();
    info!(
        "trap in, sepc {:#x}, user sp {:#x}, kernel sp {:#x}",
        take_current_trap_cx().sepc,
        take_current_trap_cx().x[2],
        take_current_trap_cx().kernel_sp,
    );
    match scause.cause() {
        Trap::Exception(Exception::UserEnvCall) => {
            let cx = take_current_trap_cx();
            cx.sepc += 4;
            info!("Trap UserEnvCall syscall_id:{:?}", cx.a7());
            debug!("syscall_a0:{:x}", cx.a0());
            debug!("syscall_a1:{:x}", cx.a1());
            debug!("syscall_a2:{:x}", cx.a2());
            let result = syscall(
                cx.a7(),
                [cx.a0(), cx.a1(), cx.a2(), cx.a3(), cx.a4(), cx.a5()],
            )
            .await;

            // cx is changed during sys_exec, so we have to call it again
            cx.set_a0(result as usize);
        }

        Trap::Exception(Exception::StoreFault)
        | Trap::Exception(Exception::StorePageFault)
        | Trap::Exception(Exception::LoadFault)
        | Trap::Exception(Exception::LoadPageFault) => {
            info!(
                "user_trap_handler: memory fault, task: at {:#x}, {:#x}, scause {:?} stval {:#x}",
                VirtAddr::from(stval as usize).0,
                VirtAddr::from(stval as usize).floor().0,
                scause.cause(),
                stval as usize,
            );
            let va: VirtAddr = (stval as usize).into();
            let task = take_current_task();

            info!(
                "user_trap_handler: lazy mapping, task: {:?}",
                task.get_taskid()
            );

            let lazy: isize = task.check_lazy_async(va).await;
            if lazy != 0 {
                task.set_zombie();
            }
        }

        Trap::Exception(Exception::InstructionFault)
        | Trap::Exception(Exception::InstructionPageFault) => {
            info!("Trap InstructionPageFault");
            let task = take_current_task();
            warn!(
                "{:?} in task {}, bad addr = {:#x}, bad instruction = {:#x}.",
                scause.cause(),
                task.get_taskid(),
                stval,
                take_current_trap_cx().sepc,
            );
            // current_add_signal(Signal::SIGSEGV);
            task.set_zombie();
            panic!()
        }

        Trap::Exception(Exception::IllegalInstruction) => {
            warn!(
                "[kernel] IllegalInstruction in application, kernel killed it, stval {:#x}, sepc {:#x}",
                stval,
                sepc::read(),
            );
            let task = take_current_task();
            task.set_zombie();
            panic!();
            // terminate_all_tasks();
            // exit_and_terminate_all_threads(-2);
        }

        // 时间片到了
        Trap::Interrupt(Interrupt::SupervisorTimer) => {
            info!(
                "[trap_handler] timer interrupt, sepc {:#x}",
                take_current_trap_cx().sepc
            );
            set_next_trigger();
            yield_now().await
        }

        _ => panic!(
            "trap {:?} is unsupported, stval = {:#x}!",
            scause.cause(),
            stval
        ),
    }
}
