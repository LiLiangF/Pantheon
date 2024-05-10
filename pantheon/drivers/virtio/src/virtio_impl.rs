//! The examples provided by virtio_drivers serve as references for
//! implementation. [reference](https://github.com/rcore-os/virtio-drivers/tree/master/examples/riscv)

use alloc::vec::Vec;
use core::ptr::NonNull;

use config::VIRT_ADDR_OFFSET;
use kmem::{
    address::{PhysAddr as KPhysAddr, PhysPageNum, Step},
    frame_allocator::{alloc_frame, dealloc_frame, FrameTracker},
    page_table::PageTable,
};
use ksync::mutex::SpinMutex;
use virtio_drivers::{BufferDirection, Hal, PhysAddr};

static DMA_PADDR: SpinMutex<Vec<FrameTracker>> = SpinMutex::new(Vec::new());

pub struct HalImpl;

unsafe impl Hal for HalImpl {
    #[no_mangle]
    fn dma_alloc(pages: usize, _direction: BufferDirection) -> (PhysAddr, NonNull<u8>) {
        let mut ppn_base = PhysPageNum(0);
        for i in 0..pages {
            let frame = alloc_frame().unwrap();
            if i == 0 {
                ppn_base = frame.ppn;
            }
            assert_eq!(frame.ppn.0, ppn_base.0 + i);
            DMA_PADDR.lock().push(frame);
        }
        let kpaddr: KPhysAddr = ppn_base.into();
        let paddr: PhysAddr = kpaddr.0;
        let vaddr = NonNull::new((paddr | VIRT_ADDR_OFFSET) as *mut u8).unwrap();
        (paddr, vaddr)
    }
    #[no_mangle]
    unsafe fn dma_dealloc(paddr: PhysAddr, _vaddr: NonNull<u8>, pages: usize) -> i32 {
        let pa: KPhysAddr = paddr.into();
        let mut ppn_base: PhysPageNum = pa.into();
        for _ in 0..pages {
            dealloc_frame(ppn_base);
            ppn_base.step();
        }

        0
    }
    #[no_mangle]
    unsafe fn mmio_phys_to_virt(paddr: PhysAddr, _size: usize) -> NonNull<u8> {
        // let vaddr = KPhysAddr::from(paddr).0 + VIRT_ADDR_OFFSET;
        let vaddr = paddr | VIRT_ADDR_OFFSET;
        NonNull::new(vaddr as _).unwrap()
    }
    #[no_mangle]
    unsafe fn share(buffer: NonNull<[u8]>, _direction: BufferDirection) -> PhysAddr {
        // Nothing to do, as the host already has access to all memory.
        let phys = buffer.as_ptr() as *mut u8 as usize - VIRT_ADDR_OFFSET;
        KPhysAddr::from(phys).0
    }
    #[no_mangle]
    unsafe fn unshare(_paddr: PhysAddr, _buffer: NonNull<[u8]>, _direction: BufferDirection) {
        // Nothing to do
    }
}

// fn virt_to_phys(vaddr: usize) -> PhysAddr {
//     PageTable::from_token(acquire_kvmm().token())
//         .translate_va(vaddr.into())
//         .unwrap()
//         .0
// }
