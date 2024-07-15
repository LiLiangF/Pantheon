pub const FD_SET_SIZE: usize = 1024;
pub const FD_SIZE: usize = 8 * core::mem::size_of::<usize>();
pub const FD_SET_LEN: usize = FD_SET_SIZE / FD_SIZE;

#[derive(Debug)]
pub struct FdSet {
    fd_list: [u64; FD_SET_LEN],
}

impl FdSet {
    pub fn new() -> Self {
        Self {
            fd_list: [0; FD_SET_LEN],
        }
    }

    fn check_fd(fd: usize) -> bool {
        if fd < FD_SET_SIZE {
            return true;
        } else {
            return false;
        }
    }

    pub fn set_fd(&mut self, fd: usize) {
        if Self::check_fd(fd) {
            let index = fd / FD_SIZE; // fd/64
            let offset = fd % FD_SIZE; // fd%64
            self.fd_list[index] |= 1 << offset;
        }
    }

    pub fn clear_fd(&mut self, fd: usize) {
        // TODO wrong implement
        if Self::check_fd(fd) {
            let index = fd / FD_SIZE;
            let offset = fd % FD_SIZE;
            self.fd_list[index] &= (0 << offset) & 0xFFFFFFFFFFFFFFFF;
        }
    }

    pub fn clear_all(&mut self) {
        for i in 0..FD_SET_LEN {
            self.fd_list[i] = 0;
        }
    }
    pub fn is_valid(&self, fd_slot: usize, offset: usize) -> bool {
        if self.fd_list[fd_slot] & (1 << offset) == 0 {
            false
        } else {
            true
        }
    }

    // pub fn count(&mut self) -> usize {
    //     let fd_vec = self.get_fd_vec();
    //     fd_vec.len()
    // }

    // pub fn get_fd_vec(&self) -> Vec<usize> {
    //     let mut fd_v = Vec::new();
    //     for i in 0..FD_SET_LEN {
    //         let mut tmp = self.fd_list[i];
    //         for off in 0..64 {
    //             let fd_bit = tmp & 1;
    //             if fd_bit == 1 {
    //                 fd_v.push((i << 6) + off); // index*64 + offset
    //             }
    //             tmp = tmp >> 1;
    //         }
    //     }
    //     fd_v
    // }

    // pub fn as_bytes(&self) -> &[u8] {
    //     let size = core::mem::size_of::<Self>();
    //     unsafe { core::slice::from_raw_parts(self as *const _ as usize as *const
    // u8, size) } }

    // pub fn as_bytes_mut(&mut self) -> &mut [u8] {
    //     let size = core::mem::size_of::<Self>();
    //     unsafe { core::slice::from_raw_parts_mut(self as *mut _ as usize as *mut
    // u8, size) } }
}
