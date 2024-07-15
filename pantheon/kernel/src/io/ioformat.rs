use alloc::vec::Vec;

use log::debug;

use super::{
    fdset::FdSet,
    pollfd::{PollEvent, PollFd},
};

pub enum IOMulFormat {
    /// User addr, like `&mut [PollFd]`,
    /// used for `ppoll`
    PollFds(usize),
    /// User addr, like `&mut FdSet`,
    /// used for `pselect`
    FdSets(FdSetPtr),
}

pub struct FdSetPtr {
    /// User addr, like `&mut FdSet`
    pub read_fd_set_ptr: Option<usize>,
    /// User addr, like `&mut FdSet`
    pub write_fd_set_ptr: Option<usize>,
    /// User addr, like `&mut FdSet`
    pub except_fd_set_ptr: Option<usize>,
}

impl FdSetPtr {
    pub fn new(read_ptr: usize, write_ptr: usize, except_ptr: usize) -> Self {
        Self {
            read_fd_set_ptr: match read_ptr {
                0 => None,
                _ => Some(read_ptr),
            },
            write_fd_set_ptr: match write_ptr {
                0 => None,
                _ => Some(write_ptr),
            },
            except_fd_set_ptr: match except_ptr {
                0 => None,
                _ => Some(except_ptr),
            },
        }
    }
    pub fn update_by_fds_vec(&self, fds: &Vec<PollFd>) {
        for fd in fds.iter() {
            if let Some(fd_set_ptr) = self.read_fd_set_ptr {
                let fd_set = unsafe { &mut *(fd_set_ptr as *mut FdSet) };
                // fd_set.clear_all();
                if PollEvent::from_bits(fd.revents as u16)
                    .unwrap()
                    .contains(PollEvent::POLLIN)
                {
                    fd_set.set_fd(fd.fd as usize);
                    debug!(
                        "[update_by_fds_vec]: read fd set {:?}, fd set ptr {:#x}",
                        fd_set, fd_set_ptr
                    );
                }
            }
            if let Some(fd_set_ptr) = self.write_fd_set_ptr {
                let fd_set = unsafe { &mut *(fd_set_ptr as *mut FdSet) };
                // fd_set.clear_all();
                if PollEvent::from_bits(fd.revents as u16)
                    .unwrap()
                    .contains(PollEvent::POLLOUT)
                {
                    fd_set.set_fd(fd.fd as usize);
                    debug!("[update_by_fds_vec]: write fd set {:?}", fd_set);
                }
            }
            if let Some(fd_set_ptr) = self.except_fd_set_ptr {
                let fd_set = unsafe { &mut *(fd_set_ptr as *mut FdSet) };
                // fd_set.clear_all();
                if PollEvent::from_bits(fd.revents as u16)
                    .unwrap()
                    .contains(PollEvent::POLLPRI)
                {
                    fd_set.set_fd(fd.fd as usize);
                    debug!("[update_by_fds_vec]: except fd set {:?}", fd_set);
                }
            }
        }
        // if let Some(fd_set_ptr) = self.read_fd_set_ptr {
        //     log::debug!("[update_by_fds_vec] read fd set {:?}", unsafe {
        //         &*(fd_set_ptr as *mut FdSet)
        //     });
        // }
    }
}
