use core::{cmp::min, ptr};

use nix::{SyslogAction, Utsname};
use utils::{
    errno::{Errno, Result},
    user_buffer::UserBuffer,
};

use crate::{
    return_errno, syscall::{user_access::UserBufferWriter, Syscall}, task::processor::take_current_task,
};


const LINUX_SYSINFO_LOADS_SCALE: usize = 65536;
const LOG_BUF_LEN: usize = 4096;
const LOG: &str = r"
[    0.000000] Linux version 6.5.0-1-riscv64 (debian-kernel@lists.debian.org) (gcc-13 (Debian 13.3.0-1) 13.3.0, GNU ld (GNU Binutils for Debian) 2.40.0) #1 SMP Debian 6.5.10-1 (2024-06-30)
";
impl Syscall<'_> {
    // syslog 116
    pub fn sys_syslog(&self, log_type: u32, buf: usize, len: usize) -> Result {
        let log_type = SyslogAction::try_from(log_type);
        if log_type.is_err() {
            return_errno!(Errno::EINVAL);
        }
        let mut user_writer_buffer = UserBufferWriter::new(buf as *mut u8, len)?;
        let user_buf: &mut [u8] = user_writer_buffer.buffer(0)?;
        match log_type.unwrap() {
            SyslogAction::OPEN | SyslogAction::CLOSE => Ok(0),
            SyslogAction::READ | SyslogAction::ReadAll | SyslogAction::ReadClear => {
                // let min_len = min(len, LOG_BUF_LEN);
                let log = LOG.as_bytes();
                let len = min(len, log.len());
                // the buf may be not valid, so we need to check it -- > sbrk heap
                // let mut buf = translated_bytes_buffer(token, buf as *mut u8, min_len);

                // let mut offset = 0;
                // buf.iter_mut().for_each(|buf| {
                //     let copy_len = min(log.len() - offset, buf.len());
                //     buf[..copy_len].copy_from_slice(&log[offset..offset + copy_len]);
                //     offset += copy_len;
                // });
                user_buf[0..len].copy_from_slice(log);
                Ok(len as isize)
            }
            SyslogAction::Unknown => return_errno!(Errno::EINVAL),
            _ => Ok(0),
        }
    }

    // sys_uname 160
    pub fn sys_uname(&self, buf: *const u8) -> Result {
        let buf_ptr = buf as *mut Utsname;
        let utsname = Utsname::get();
        unsafe {
            ptr::write(buf_ptr, utsname);
        }
        Ok(0)
    }

    pub fn sys_sysinfo(&self, dst_info: usize) -> Result {
        // let task = current_task().unwrap();
        // // calculate the task number
        // let task_number = 10; // fake task number
        // let machine_info = platform::platform_machine_info();
        // let memory_info = machine_info.memory.clone();
        // let info = Sysinfo {
        //     uptime: (get_time_ms() / 1000) as usize,
        //     loads: [
        //         task_number * LINUX_SYSINFO_LOADS_SCALE / 60,
        //         task_number * LINUX_SYSINFO_LOADS_SCALE / 300,
        //         task_number * LINUX_SYSINFO_LOADS_SCALE / 900,
        //     ],
        //     totalram: memory_info.end - memory_info.start,
        //     freeram: memory_info.end - ekernel as usize,
        //     sharedram: 0,
        //     bufferram: 0,
        //     totalswap: 0,
        //     freeswap: 0,
        //     procs: task_number as u16,
        //     totalhigh: 0,
        //     freehigh: 0,
        //     mem_unit: 1,
        // };
        // task.access_inner()
        //     .copy_to_user(&info, dst_info as *mut Sysinfo);
        Ok(0)
    }
}