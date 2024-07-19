//! trap 处理模块
//!
//! 根据 trap 发生的原因进行分发处理

use kmem::address::VirtAddr;
use ktime::{get_time_duration, get_timeval, set_next_trigger, timer::TIMER_QUEUE};
use log::{debug, error, info, trace, warn};
use nix::{OtherInfo, SigCode, SigInfo, Signal, TimeVal};
use riscv::register::{
    scause::{self, Exception, Interrupt, Trap},
    sepc, stval,
};
use task::ops::yield_now;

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
    set_kernel_trap_entry();
    let mut cx = take_current_trap_cx();
    let scause = scause::read();
    let stval = stval::read();
    debug!(
        "trap in, sepc {:#x}, user sp {:#x}, kernel sp {:#x}",
        cx.sepc, cx.x[2], cx.kernel_sp,
    );
    if scause.is_exception() {
        take_current_task().interrupt_count(scause.code());
    }
    match scause.cause() {
        Trap::Exception(Exception::UserEnvCall) => {
            cx.sepc += 4;
            trace!("syscall_id:{:?}", cx.a7());
            // debug!("syscall_a0:{:x}", cx.a0());
            // debug!("syscall_a1:{:x}", cx.a1());
            // debug!("syscall_a2:{:x}", cx.a2());
            let result = syscall(
                cx.a7(),
                [cx.a0(), cx.a1(), cx.a2(), cx.a3(), cx.a4(), cx.a5()],
            )
            .await;
            cx = take_current_trap_cx();
            cx.set_a0(result as usize);
        }

        Trap::Exception(Exception::StoreFault)
        | Trap::Exception(Exception::StorePageFault)
        | Trap::Exception(Exception::LoadFault)
        | Trap::Exception(Exception::LoadPageFault) => {
            debug!(
                "user_trap_handler: memory fault, task: at {:#x}, {:#x}, scause {:?} stval {:#x}",
                VirtAddr::from(stval as usize).0,
                VirtAddr::from(stval as usize).floor().0,
                scause.cause(),
                stval as usize,
            );
            let va: VirtAddr = (stval as usize).into();
            let task = take_current_task();

            debug!(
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
            debug!("Trap InstructionPageFault");
            let task = take_current_task();
            info!(
                "{:?} in task {}, bad addr = {:#x}, bad instruction = {:#x}.",
                scause.cause(),
                task.get_taskid(),
                stval,
                take_current_trap_cx().sepc,
            );
            // current_add_signal(Signal::SIGSEGV);
            task.set_zombie();
            // panic!()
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
        }

        // 时间片到了
        Trap::Interrupt(Interrupt::SupervisorTimer) => {
            debug!(
                "[trap_handler] timer interrupt, sepc {:#x}",
                take_current_trap_cx().sepc
            );
            TIMER_QUEUE.handle_timeout(get_time_duration());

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

pub fn check_interval_timer() {
    let task = take_current_task();
    let mut inner = task.pcb();
    if inner.interval_timer.is_none() {
        return;
    }

    let itimer = inner.interval_timer.as_mut().unwrap();
    let duration = get_timeval() - itimer.creation_time;
    let itime_value = itimer.timer_value;
    // INFO: 现在只处理 ITIMER_REAL
    if duration > itime_value.it_value {
        if itime_value.it_interval == TimeVal::zero() {
            inner.interval_timer = None;
        } else {
            itimer.timer_value.it_value = itimer.timer_value.it_interval;
        }
        take_current_task().proc_recv_siginfo(SigInfo {
            si_signo: Signal::SIGALRM.into(),
            si_code: SigCode::Kernel,
            si_errno: 0,
            otherinfo: OtherInfo::Basic,
        })
    }
}
