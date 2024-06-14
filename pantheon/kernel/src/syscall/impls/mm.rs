//! 内存管理系统调用

use config::PAGE_SIZE;
use log::info;
use nix::{MmapFlags, MmapProts};
use utlis::errno::{Errno, Result};

use crate::task::processor::take_current_task;

// #define SYS_brk 214
pub fn sys_brk(brk: usize) -> Result {
    let task = take_current_task();
    if brk == 0 {
        Ok(task.grow_proc(0) as isize)
    } else {
        let former_addr = task.grow_proc(0);
        let grow_size: isize = (brk - former_addr) as isize;
        Ok(take_current_task().grow_proc(grow_size) as isize)
    }
}

// #define SYS_munmap 215
pub fn sys_munmap(addr: usize, length: usize) -> Result {
    let task = take_current_task();
    Ok(task.munmap(addr, length))
}

// #define SYS_mmap 222
pub fn sys_mmap(
    addr: usize,
    length: usize,
    prot: usize,
    flags: usize,
    fd: isize,
    offset: usize,
) -> Result {
    if length == 0 {
        return Err(Errno::EINVAL);
    }
    let mut padding = PAGE_SIZE - length % PAGE_SIZE;
    if padding == PAGE_SIZE {
        padding = 0;
    }
    let length = length + padding;
    let task = take_current_task();
    let fd_table = task.fd_table.lock();
    let prot = MmapProts::from_bits(prot).expect("unsupported mmap prot");
    let flags = MmapFlags::from_bits(flags).expect("unsupported mmap flags");
    if !flags.contains(MmapFlags::MAP_ANONYMOUS)
        && (fd as usize >= fd_table.table.len() || fd_table.table[fd as usize].is_none())
    {
        return Err(Errno::EBADF);
    }
    drop(fd_table);

    let result_addr = task.mmap(addr, length, prot, flags, fd, offset);

    Ok(result_addr as isize)
}
