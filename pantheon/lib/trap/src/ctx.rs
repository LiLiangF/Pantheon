//! trap 上下文
//!
//! [`TrapContext`] 布局
//!
//! ```text
//! +--------------+
//! |   通用寄存器   |
//! +--------------+ <-- offset: 256
//! |   sstatus    |
//! +--------------+ <-- offset: 264
//! |    sepc      |
//! +--------------+ <-- offset: 272
//! |  kernel_satp |
//! +--------------+ <-- offset: 280
//! |  kernel_sp   |
//! +--------------+ <-- offset: 288
//! | trap_handler |
//! +--------------+
//! ```
// X0	zero	                    零寄存器	    可做源寄存器(rs)或目标寄存器(rd)
// X1	ra	                        链接寄存器	    保存函数返回地址
// X2	sp	                        栈指针寄存器	指向栈的地址
// X3	gp	                        全局寄存器	    用于链接器松弛优化
// X4	tp	                        线程寄存器
// 常用于在OS中保存指向进程控制块(task_struct)数据结构的指针 X5 ~ X7  X28 ~ X31
// t0 ~ t6	临时寄存器 X8	s0/fp	                    帧指针寄存器
// 用于函数调用，被调用函数需保存数据 X9	s1
// 用于函数调用 ，被调用函数需要保存的数据 X10 ~ X17	           a0 ~ a7
// 用于函数调用，传递参数和返回值 X18 ~ X27	           s2 ~ s11
// 用于函数调用 ，被调用函数需要保存的数据

use hart::hartid;
use riscv::register::sstatus::{self, Sstatus, SPP};

#[derive(Clone, Copy, Debug)]
#[repr(C)]
pub struct TrapContext {
    /// 通用寄存器
    pub x: [usize; 32], // 0-31

    /// 提供状态信息
    sstatus: Sstatus, // 32

    /// 记录 trap 发生前执行的最后一条指令的地址
    pub sepc: usize, // 33

    /// 进程内核栈栈顶的(虚拟)地址
    pub kernel_sp: usize, // 34
    ///
    pub kernel_ra: usize, // 35
    ///
    pub kernel_s: [usize; 12], // 36 - 47
    ///
    pub kernel_fp: usize, // 48

    pub executor_id: usize, /* 49 */

                            /* pub freg: [usize; 32], // Floating point registers */
}

// #[derive(Clone, Copy, Debug)]
// #[repr(C)]
// pub struct UserContext {
//     /// 通用寄存器
//     pub x: [usize; 32],
//     /// 提供状态信息
//     sstatus: Sstatus,
//     /// 记录 trap 发生前执行的最后一条指令的地址
//     pub sepc: usize,
// }

// impl UserContext {
//     /// Construct a new user context from trap context
//     pub fn from_trap_context(trap_context: &TrapContext) -> Self {
//         Self {
//             x: trap_context.x,
//             sstatus: trap_context.sstatus,
//             sepc: trap_context.sepc,
//         }
//     }
// }

impl TrapContext {
    pub fn app_init_context(entry: usize, sp: usize) -> Self {
        let sstatus = sstatus::read();
        unsafe { sstatus::set_spp(SPP::User) };
        // let tp = get_tp();
        // info!("app init context tp {:x}", tp);
        let mut cx = Self {
            x: [0; 32],
            sstatus,
            sepc: entry, // Trap 返回后到程序入口
            kernel_sp: 0,
            kernel_ra: 0,
            kernel_s: [0; 12],
            kernel_fp: 0,
            executor_id: hartid!(),
            // freg: [0; 32],
        };
        cx.set_sp(sp);
        cx
    }

    pub fn update_user_context(
        &mut self,
        entry: usize,
        sp: usize,
        argc: usize,
        argv: usize,
        envp: usize,
        // auxv: usize,
    ) {
        self.sepc = entry;
        self.set_sp(sp);
        self.set_a0(argc);
        self.set_a1(argv);
        self.set_a2(envp);
        // self.set_a3(auxv);
    }

    pub fn update_sig_context(
        &mut self,
        signo: usize,
        // siginfo_ptr: usize,
        ucontext_ptr: usize,
        sigreturn: usize,
        handler: usize,
    ) {
        self.sepc = handler;
        self.set_a0(signo);
        // self.set_a1(siginfo_ptr);
        self.set_a2(ucontext_ptr);
        self.set_ra(sigreturn);
        // // a0
        // trap_cx.set_a0(signo as usize);
        // // a1 (args1 = siginfo)
        // trap_cx.set_a1(siginfo_ptr);
        // // a2 (args2 = ucontext)
        // trap_cx.set_a2(ucontext_ptr);
        // // ra
        // trap_cx.set_ra(user_sigreturn as usize);
        // // sepc
        // trap_cx.sepc = handler;
    }

    /// 通用寄存器 `x0`
    #[allow(unused)]
    #[inline(always)]
    pub fn zero(&self) -> usize {
        0
    }
}

macro_rules! gen_register_getter_setter {
    ($trap_cx:ident, $($reg:ident, $offset:expr)+) => {
        #[allow(unused)]
        impl $trap_cx {
            paste::paste! {
            $(
                #[inline(always)]
                pub fn [<set_ $reg>](&mut self, val: usize) {
                    self.x[$offset] = val;
                }

                #[inline(always)]
                pub fn [<add_ $reg>](&mut self, val: usize) {
                    self.x[$offset] += val;
                }

                #[inline(always)]
                pub fn [<sub_ $reg>](&mut self, val: usize) {
                    self.x[$offset] -= val;
                }

                #[inline(always)]
                pub fn [<$reg>](&self) -> usize {
                    self.x[$offset]
                }
            )+
            }
        }
    };
}

gen_register_getter_setter! {
    TrapContext,

    ra, 1
    sp, 2
    gp, 3
    tp, 4
    t0, 5
    t1, 6
    t2, 7

    s0, 8
    fp, 8

    s1, 9
    a0, 10
    a1, 11
    a2, 12
    a3, 13
    a4, 14
    a5, 15
    a6, 16
    a7, 17
    s2, 18
    s3, 19
    s4, 20
    s5, 21
    s6, 22
    s7, 23
    s8, 24
    s9, 25
    s10, 26
    s11, 27
    t3, 28
    t4, 29
    t5, 30
    t6, 31
}
