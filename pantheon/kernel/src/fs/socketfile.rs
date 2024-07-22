use alloc::{boxed::Box, sync::Arc};
use core::{intrinsics::mir::Move, task::Waker};

use kernel_sync::{RwLock, SpinMutex};
use log::{debug, info, trace};
use nix::OpenFlags;
use utils::errno::{Errno, GeneralRes};
use vfs::{
    file::FileMeta,
    inode::{DowncastArc, Inode, InodeMeta},
    File,
};

use crate::{alloc::string::ToString, knet::Socket, return_errno};
pub struct SocketFile {
    pub filemeta: Arc<FileMeta>,
}

impl SocketFile {
    pub fn new(filemeta: FileMeta) -> Self {
        Self {
            filemeta: Arc::new(filemeta),
        }
    }
}

impl File for SocketFile {
    fn file_meta(&self) -> core::result::Result<Arc<FileMeta>, Errno> {
        Ok(self.filemeta.clone())
    }
    // fn flags(&self) -> OpenFlags {
    //     *self.file_meta().unwrap().flags.lock()
    // }
    fn name(&self) -> alloc::string::String {
        "SocketFile".to_string()
    }

    fn pollin(&self, waker: Option<Waker>) -> GeneralRes<bool> {
        // todo:一定要实现，io相关，ioqueue
        info!("[SocketFile::pollin] enter default");
        trace!("[SocketFile::pollin] enter default");
        let socketinode = self
            .inode()
            .unwrap()
            .downcast_arc::<SocketInode>()
            .expect("Not a socket inode");
        trace!("[SocketFile::pollin] enter default");
        let mut socket = socketinode.inner();
        socket.pollin(waker)
        // todo!()
    }
    fn pollout(&self, waker: Option<Waker>) -> GeneralRes<bool> {
        // todo:一定要实现，io相关，ioqueue
        info!("[File::pollout] enter default");
        let socketinode = self
            .inode()
            .unwrap()
            .downcast_arc::<SocketInode>()
            .expect("Not a socket inode");
        let mut socket = socketinode.inner();
        socket.pollout(waker)
        // todo!()
    }
    fn flags(&self) -> OpenFlags {
        self.filemeta.flags.lock().clone()
    }
    fn write<'a>(&'a self, len: usize, buf: &'a [u8]) -> vfs::FileRet {
        Box::pin(async move {
            let flag = self.flags();
            let flag_bits = flag.bits();
            drop(flag);
            let socketinode = self
                .inode()
                .unwrap()
                .downcast_arc::<SocketInode>()
                .expect("Not a socket inode");
            let mut socket = socketinode.inner();
            socket.write(buf, None, flag_bits).await
            // socket.write(buf, None).await
        })
    }
    fn read<'a>(&'a self, len: usize, buf: &'a mut [u8]) -> vfs::FileRet {
        Box::pin(async move {
            // if self.flags().contains(OpenFlags::O_NONBLOCK) {
            //     return_errno!(Errno::EAGAIN, "fd is O_NONBLOCK");
            // }
            let flag = self.flags();
            let flag_bits = flag.bits();
            drop(flag);
            let socketinode = self
                .inode()
                .unwrap()
                .downcast_arc::<SocketInode>()
                .expect("Not a socket inode");
            let mut socket = socketinode.inner();
            match socket.read(buf, 0, flag_bits).await {
                // match socket.read(buf, 0).await {
                (Ok(size), _) => return Ok(size),
                (Err(e), _) => return Err(e),
            }
        })
    }
}

// pub const SOCKET_FILE_ERRROR: isize = -10000;
/// # Socket在文件系统中的inode封装
#[derive(Debug)]
pub struct SocketInode(SpinMutex<Box<dyn Socket>>);

// impl core::fmt::Debug for SocketInode {
//     fn fmt(&self, f: &mut core::fmt::Formatter<'_>) -> core::fmt::Result {
//         f.debug_tuple("SocketInode").field(&self.0).field(&self.1).finish()
//     }
// }

impl SocketInode {
    pub fn new(socket: Box<dyn Socket>) -> Arc<Self> {
        Arc::new(Self(SpinMutex::new(socket)))
    }

    #[inline]
    pub fn inner(
        &self,
    ) -> kernel_sync::spin::SpinMutexGuard<Box<dyn Socket>, kernel_sync::EmptyLockAction> {
        self.0.lock()
    }
}

impl Drop for SocketInode {
    fn drop(&mut self) {
        // for _ in 0..self.1.load(core::sync::atomic::Ordering::SeqCst) {
        //     let _ = self.do_close();
        // }
    }
}

impl Inode for SocketInode {
    fn inode_meta(&self) -> core::result::Result<Arc<InodeMeta>, Errno> {
        core::panic!("inode_meta");
    }

    fn create(
        self: Arc<Self>,
        name: &str,
        file_type: vfs::inode::FileType,
    ) -> core::result::Result<Arc<dyn Inode>, Errno> {
        core::panic!("create");
    }

    fn mknod(
        self: Arc<Self>,
        name: &str,
        file_type: vfs::inode::FileType,
    ) -> core::result::Result<Arc<dyn Inode>, Errno> {
        core::panic!("mknod");
    }

    fn open(
        self: Arc<Self>,
        _flags: OpenFlags,
        _mode: nix::CreateMode,
    ) -> core::result::Result<Arc<dyn File>, Errno> {
        core::panic!("open");
    }

    fn read_at<'a>(self: Arc<Self>, _offset: usize, len: usize, buf: &'a mut [u8]) -> vfs::FileRet {
        core::panic!("read_at");
    }

    fn write_at<'a>(self: Arc<Self>, _offset: usize, len: usize, buf: &'a [u8]) -> vfs::FileRet {
        core::panic!("write_at");
    }

    fn name(&self) -> alloc::string::String {
        self.inode_meta().unwrap().name.clone()
    }

    fn available(&self) -> bool {
        true
    }

    fn path(&self) -> kpath::AbsolutePath {
        self.inode_meta().unwrap().path.clone()
    }

    fn time_info(&self) -> nix::InodeTime {
        *self.inode_meta().unwrap().time_info.lock()
    }

    fn set_time_info(&self, time_info: nix::InodeTime) -> core::result::Result<(), Errno> {
        *self.inode_meta().unwrap().time_info.lock() = time_info;
        Ok(())
    }

    fn fid(&self) -> u64 {
        self.inode_meta().unwrap().fid
    }

    fn file_size(&self) -> usize {
        *self.inode_meta().unwrap().file_size.lock()
    }

    fn set_file_size(&self, len: usize) -> core::result::Result<(), Errno> {
        *self.inode_meta().unwrap().file_size.lock() = len;
        Ok(())
    }
}
