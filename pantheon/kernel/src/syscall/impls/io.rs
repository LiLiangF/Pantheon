use alloc::{string::ToString, sync::Arc, vec::Vec};
use core::{mem::size_of, ops::Add, time::Duration};

use config::MAX_PATHLEN;
use ktime::timeout::{TimeoutTaskFuture, TimeoutTaskResult};
use log::{debug, info, trace, warn};
use nix::{
    CreateMode, Dirent, FcntlFlags, Iovec, Kstat, OpenFlags, SigMask, SigSet, TimeSpec,
    RTC_RD_TIME, TIOCSPGRP,
};
use task::ops::yield_now;
use utils::{
    errno::{Errno, Result},
    user_buffer::UserBuffer,
};
use vfs::File;

use crate::{
    fs::{
        ext4::{chdir, open},
        fdtable,
        mount::MNT_TABLE,
        pipe::make_pipe,
        stdio::Stdin,
    },
    io::{
        fdset::{FdSet, FD_SET_LEN},
        ioformat::{FdSetPtr, IOMulFormat},
        pollfd::{PollEvent, PollFd},
        IOMulFuture,
    },
    kmm::{check_const_slice, check_mut_slice, translated_bytes_buffer, translated_str},
    return_errno,
    syscall::user_access::{check_and_clone_cstr, UserBufferReader, UserBufferWriter},
    task::{
        processor::{current_user_token, take_current_task},
        task::Task,
    },
};

// 这段代码展示了一个异步函数sys_ppoll，用于执行类似于ppoll系统调用的操作。
// 让我们分析一下这个函数的主要逻辑： 首先，函数接收四个参数：
// fds_ptr（文件描述符数组指针）、nfds（文件描述符数量）、
// timeout_ptr（超时时间指针）、sigmask_ptr（信号掩码指针）。
// 在函数内部，首先进行一些初始化操作，如创建SumGuard对象、
// 检查文件描述符数组的可写性，
// 并将原始文件描述符数组转换为可变的Vec<PollFd>类型的fds。
// 接着，根据timeout_ptr的值，判断超时时间是否为无限超时或具体的时间值，
// 并根据情况创建相应的Duration对象。 如果sigmask_ptr不为0，
// 则根据信号掩码指针获取信号掩码值，将新的信号掩码添加到当前任务的信号队列中。
// 接下来，创建一个IOMultiplexFuture对象poll_future，用于处理多路复用的IO操作。
// 如果设置了超时时间，则使用TimeoutTaskFuture结合poll_future进行超时处理，
// 等待超时或IO事件完成，根据结果返回相应的值。 如果没有设置超时时间，
// 则使用Select2Futures结合poll_future和当前任务等待事件的Future，
// 等待其中一个Future完成，返回相应的结果。
// 最终根据不同的情况返回SyscallRet类型的结果，表示操作的成功与否。
// 总的来说，这个函数的主要目的是执行类似于ppoll系统调用的异步操作，
// 处理文件描述符的多路复用IO事件，并根据超时或IO事件完成的情况返回相应的结果。
pub async fn sys_ppoll(
    fds_ptr: usize,
    nfds: usize,
    timeout_ptr: usize,
    sigmask_ptr: usize,
) -> Result {
    info!(
        "[sys_ppoll]: fds_ptr {:#x}, nfds {}, timeout_ptr {:#x}, sigmask_ptr {:#x}",
        fds_ptr, nfds, timeout_ptr, sigmask_ptr
    );
    let poll_fd_ptr: *mut PollFd = fds_ptr as *mut PollFd;
    if unsafe { (*poll_fd_ptr).events } == 0 {
        info!("[sys_ppoll]: fds_ptr is null wait other process to write");
        // return Err(Errno::EFAULT);
        yield_now().await;
    }
    check_mut_slice(fds_ptr as *mut u8, core::mem::size_of::<PollFd>());
    let raw_fds: &mut [PollFd] =
        unsafe { core::slice::from_raw_parts_mut(fds_ptr as *mut PollFd, nfds) };
    // TODO: can we just use the fds in place without allocating memeory in heap?
    let mut fds: Vec<PollFd> = Vec::new();
    fds.extend_from_slice(raw_fds);

    let timeout = match timeout_ptr {
        0 => None,
        _ => {
            check_mut_slice(timeout_ptr as *mut u8, core::mem::size_of::<TimeSpec>());
            Some(Duration::from(unsafe { *(timeout_ptr as *const TimeSpec) }))
        }
    };
    // log::info!("[sys_ppoll]: fds {:?}, timeout {:?}", fds, timeout);

    if sigmask_ptr != 0 {
        check_const_slice(sigmask_ptr as *mut u8, core::mem::size_of::<SigMask>());
        let sigmask = unsafe { *(sigmask_ptr as *const u32) };
        if let Some(new_sig_mask) = SigSet::from_bits(sigmask as usize) {
            // current_task().sig_queue.lock().blocked_sigs |= new_sig_mask;
            *take_current_task().sig_mask_mut() |= new_sig_mask;
        } else {
            warn!("[sys_ppoll]: invalid set arg");
        }
    }

    let poll_future = IOMulFuture::new(fds, IOMulFormat::PollFds(fds_ptr));
    if let Some(timeout) = timeout {
        match TimeoutTaskFuture::new(timeout, poll_future).await {
            TimeoutTaskResult::Ok(ret) => {
                return ret;
            }
            TimeoutTaskResult::TimeOut => {
                log::debug!("[sys_ppoll]: timeout");
                return Ok(0);
            }
        }
    } else {
        return poll_future.await;

        // match Select2Futures::new(
        //     poll_future,
        //     current_task().wait_for_events(Event::THREAD_EXIT |
        // Event::PROCESS_EXIT), )
        // .await
        // {
        //     SelectOutput::Output1(ret) => {
        //         // log::debug!("[sys_ppoll]: ready");
        //         ret
        //     }
        //     SelectOutput::Output2(e) => {
        //         info!("[sys_ppoll] interrupt by event {:?}", e);
        //         Err(SyscallErr::EINTR)
        //     }
        // }
    }
}

// #[cfg(not(feature = "multicore"))]
// const MAX_PSELECT_TIMES: u8 = 5;

// /// pselect主要目的是监视一组文件描述符的状态变化，
// /// 并在任何一个文件描述符准备好读、写或有异常时返回。 readfds_ptr，
// /// writefds_ptr，exceptfds_ptr：这些是指向文件描述符集的指针，
// 分别用于监视读、 /// 写和异常条件。
// timeout_ptr：指向TimeSpec结构的指针，用于指定等待的超时时间。 ///
// sigmask_ptr： 指向信号掩码的指针，用于在pselect调用期间阻止特定的信号。 pub
// async fn sys_pselect6(     nfds: usize,
//     readfds_ptr: usize,
//     writefds_ptr: usize,
//     exceptfds_ptr: usize,
//     timeout_ptr: usize,
//     sigmask_ptr: usize,
// ) -> Result {
//     // 检查每个文件描述符集的指针是否为0，如果不为0，
//     // 则将其转换为FdSet类型的可变引用。然后，它检查超时指针，如果不为0，
//     // 则将其转换为Duration类型。
//     let mut readfds = {
//         if readfds_ptr != 0 {
//             Some(unsafe { &mut *(readfds_ptr as *mut FdSet) })
//         } else {
//             None
//         }
//     };
//     let mut writefds = {
//         if writefds_ptr != 0 {
//             Some(unsafe { &mut *(writefds_ptr as *mut FdSet) })
//         } else {
//             None
//         }
//     };
//     let mut exceptfds = {
//         if exceptfds_ptr != 0 {
//             Some(unsafe { &mut *(exceptfds_ptr as *mut FdSet) })
//         } else {
//             None
//         }
//     };

//     let timeout = match timeout_ptr {
//         0 => {
//             debug!("[sys_pselect]: infinite timeout");
//             None
//         }
//         _ => Some(Duration::from(unsafe { *(timeout_ptr as *const TimeSpec)
// })),     };
//     info!(
//         "[sys_pselect]: readfds {:?}, writefds {:?}, exceptfds {:?}, timeout
// {:?}",         readfds, writefds, exceptfds, timeout
//     );
//     trace!(
//         "[sys_pselect]: readfds {:?}, writefds {:?}, exceptfds {:?}, timeout
// {:?}",         readfds,
//         writefds,
//         exceptfds,
//         timeout
//     );
//     // 函数遍历每个文件描述符，并检查它是否在每个文件描述符集中。如果在，
//     // 它将创建一个PollFd结构，并将其添加到fds向量中。
//     let fd_slot_bits = 8 * core::mem::size_of::<usize>();
//     let fd_table = take_current_task().fd_table.lock();

//     let mut fds: Vec<PollFd> = Vec::new();
//     for fd_slot in 0..FD_SET_LEN {
//         for offset in 0..fd_slot_bits {
//             let fd = fd_slot * fd_slot_bits + offset;
//             if fd >= nfds as usize {
//                 break;
//             }
//             if let Some(readfds) = readfds.as_ref() {
//                 if readfds.is_valid(fd_slot, offset) {
//                     if fd_table.get_ref(fd).is_none() {
//                         log::warn!("[sys_pselect] bad fd {}", fd);
//                         return Err(Errno::EBADF);
//                     }

//                     fds.push(PollFd {
//                         fd: fd as i32,
//                         events: PollEvent::POLLIN.bits() as i16,
//                         revents: PollEvent::empty().bits() as i16,
//                     })
//                 }
//             }
//             if let Some(writefds) = writefds.as_ref() {
//                 if writefds.is_valid(fd_slot, offset) {
//                     // if let Some(last_fd) = fds.last()
//                     //     && last_fd.fd == fd as i32
//                     if let Some(last_fd) = fds.last()
//                         && last_fd.fd == fd as i32
//                     {
//                         let events = PollEvent::from_bits(last_fd.events as
// u16).unwrap()                             | PollEvent::POLLOUT;
//                         fds.last_mut().unwrap().events = events.bits() as
// i16;                     } else {
//                         if fd_table.get_ref(fd).is_none() {
//                             log::warn!("[sys_pselect] bad fd {}", fd);
//                             return Err(Errno::EBADF);
//                         }
//                         fds.push(PollFd {
//                             fd: fd as i32,
//                             events: PollEvent::POLLOUT.bits() as i16,
//                             revents: PollEvent::empty().bits() as i16,
//                         })
//                     }
//                 }
//             }
//             if let Some(exceptfds) = exceptfds.as_ref() {
//                 if exceptfds.is_valid(fd_slot, offset) {
//                     if let Some(last_fd) = fds.last()
//                         && last_fd.fd == fd as i32
//                     {
//                         let events = PollEvent::from_bits(last_fd.events as
// u16).unwrap()                             | PollEvent::POLLPRI;
//                         fds.last_mut().unwrap().events = events.bits() as
// i16;                     } else {
//                         if fd_table.get_ref(fd).is_none() {
//                             log::trace!("[sys_pselect] bad fd {}", fd);
//                             return Err(Errno::EBADF);
//                         }
//                         fds.push(PollFd {
//                             fd: fd as i32,
//                             events: PollEvent::POLLPRI.bits() as i16,
//                             revents: PollEvent::empty().bits() as i16,
//                         })
//                     }
//                 }
//             }
//         }
//     }
//     drop(fd_table);
//     if let Some(fds) = readfds.as_mut() {
//         fds.clear_all();
//     }
//     if let Some(fds) = writefds.as_mut() {
//         fds.clear_all();
//     }
//     if let Some(fds) = exceptfds.as_mut() {
//         fds.clear_all();
//     }
//     info!(
//         "[sys_pselect]: concerned fds {:?}, timeout {:?}",
//         fds, timeout
//     );
//     trace!(
//         "[sys_pselect]: concerned fds {:?}, timeout {:?}",
//         fds,
//         timeout
//     );
//     // 函数检查信号掩码指针，如果不为0，它将更新当前任务的阻塞信号集。
//     if sigmask_ptr != 0 {
//         let sigmask = unsafe { *(sigmask_ptr as *const u32) };
//         if let Some(new_sig_mask) = SigSet::from_bits(sigmask as usize) {
//             *take_current_task().sig_mask_mut() |= new_sig_mask;
//         } else {
//             warn!("[sys_ppoll]: invalid set arg");
//         }
//     }
//     info!("[sys_pselect] concerned fds {:?}", fds);
//     trace!("[sys_pselect] concerned fds {:?}", fds);

//     // #[cfg(not(feature = "multicore"))]
//     // let times = {
//     //     let times = take_current_task().pcb_map(|proc| {
//     //         let times = proc.pselect_times;
//     //         proc.pselect_times += 1;
//     //         times
//     //     });
//     //     info!("[sys_pselect] current times: {}", times);
//     //     times
//     // };

//     // 函数创建一个IOMultiplexFuture，并等待它完成。如果提供了超时，
//     // 它将使用TimeoutTaskFuture来等待。 如果在超时期间完成，它将返回结果，
//     // 否则，它将返回0。如果没有提供超时，
//     // 它将等待IOMultiplexFuture或线程退出事件完成。
//     let poll_future = IOMulFuture::new(
//         fds,
//         IOMulFormat::FdSets(FdSetPtr::new(readfds_ptr, writefds_ptr,
// exceptfds_ptr)),     );
//     if let Some(timeout) = timeout {
//         if !timeout.is_zero() {
//             info!("[sys_pselect]: timeout {:?}", timeout);
//         }
//         match TimeoutTaskFuture::new(timeout, poll_future).await {
//             TimeoutTaskResult::Ok(ret) => {
//                 if !timeout.is_zero() {
//                     info!("[sys_pselect]: ready");
//                 } else {
//                     info!("[sys_pselect]: ready");
//                 }
//                 // #[cfg(not(feature = "multicore"))]
//                 // {
//                 //     if times == MAX_PSELECT_TIMES {
//                 //         take_current_task().pcb_map(|proc|
// proc.pselect_times = 0);                 //         yield_now().await;
//                 //     }
//                 // }
//                 return ret;
//             }
//             TimeoutTaskResult::TimeOut => {
//                 if !timeout.is_zero() {
//                     info!("[sys_pselect]: timeout!, {:?}", timeout);
//                 } else {
//                     debug!("[sys_pselect]: timeout!");
//                 }
//                 // #[cfg(not(feature = "multicore"))]
//                 // take_current_task().pcb_map(|proc| proc.pselect_times =
// 0);                 return Ok(0);
//             }
//         }
//     } else {
//         info!("[sys_pselect]: timeout is None");
//         let a = poll_future.await;
//         info!(
//             "[sys_pselect]: return from poll_future.await return {:?}",
//             a
//         );
//         return a;
//     }
// }
