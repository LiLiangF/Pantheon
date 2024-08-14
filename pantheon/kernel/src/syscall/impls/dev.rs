use log::info;
use nix::{RTC_RD_TIME, TCGETS, TCSETS, TIOCGPGRP, TIOCGWINSZ, TIOCSPGRP};
use utils::errno::{Errno, Result};

use crate::{
    return_errno, syscall::Syscall, task::processor::{current_user_token, take_current_task}
};

impl Syscall<'_> {
    // ioctl 29
    pub fn sys_ioctl(&self, fd: i32, request: usize, argp: *mut u8) -> Result {
        info!(
            "[sys_ioctl] fd: {}, request: {}, argp:{:x}",
            fd, request, argp as usize
        );
        let task = self.task;
        let fd_table = task.fd_table.lock();
        // 文件描述符不合法
        if fd as usize >= fd_table.table.len() {
            return_errno!(
                Errno::EBADF,
                "fd {} is out of fd_table.len: {}",
                fd,
                fd_table.table.len()
            );
        }
        unsafe {
            match request {
                TCGETS => {}
                TCSETS => {}
                TIOCGPGRP => *argp = 0 as u8,
                TIOCSPGRP => {}
                TIOCGWINSZ => *argp = 0 as u8,
                RTC_RD_TIME => {}
                _ => return_errno!(Errno::EINVAL, "request {} is not supported", request),
            }
        }
        Ok(0)
    }
}