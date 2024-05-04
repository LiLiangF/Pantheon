#![allow(unused)]
use alloc::{boxed::Box, sync::Arc, vec::Vec};
use core::{cell::SyncUnsafeCell, ops::Deref};

use config::{CLOCK_FREQ, PAGE_SIZE, USER_HEAP_SIZE, USER_STACK_SIZE};
use file::file::File;
use log::{debug, info};
use nix::{
    AuxEntry, AT_BASE, AT_CLKTCK, AT_EGID, AT_ENTRY, AT_EUID, AT_FLAGS, AT_GID, AT_HWCAP,
    AT_PAGESZ, AT_PHDR, AT_PHENT, AT_PHNUM, AT_RANDOM, AT_SECURE, AT_UID,
};

use super::vm_area::VmArea;
use crate::{
    address::{PhysPageNum, VirtAddr, VirtPageNum},
    frame_allocator::{alloc_frame, enquire_refcount, frame_add_ref, FrameTracker},
    kvmm::acquire_kvmm,
    mmap::MmapManager,
    page_table::{PTEFlags, PageTable, PageTableEntry},
    permission::{MapPermission, MapType},
    vm_area::VmAreaType,
};
pub const MMAP_BASE: usize = 0x100000;
pub const MMAP_END: usize = 0x180000; // mmap 区大小为 128 MiB

/// 虚拟地址空间抽象
///
/// 比如，用户进程的虚拟地址空间抽象:
///
/// ```text
/// +--------------------+
/// |     trampoline     |
/// +--------------------+
/// |      trap_cx       |
/// +--------------------+
/// |     Guard Page     | <-- 保护页
/// +--------------------+
/// |                    |
/// |     User Stack     | <-- 用户虚拟地址空间(U-mode)中的用户栈
/// |                    |
/// +--------------------+
/// |       Unused       |
/// +--------------------+
/// |                    |
/// |     mmap Areas     | <-- mmap 区
/// |                    |
/// +--------------------+
/// |                    |
/// |        ...         |
/// |                    |
/// +--------------------+ <-- brk
/// |                    |
/// |                    |
/// |     User Heap      |
/// |                    |
/// |                    |
/// +--------------------+ <-- brk_start
/// |                    |
/// |    Data Segments   | <-- ELF 文件加载后所有 Segment 的集合
/// |                    |
/// +--------------------+
/// ```
pub struct MemorySet {
    pub page_table: Arc<SyncUnsafeCell<PageTable>>,
    pub mmap_areas: Vec<VmArea>,
    pub mmap_manager: MmapManager,
    pub heap_areas: VmArea,

    // pub shm_areas: Vec<VmArea>,
    // pub shm_trackers: BTreeMap<VirtAddr, SharedMemoryTracker>,
    // pub shm_top: usize,
    pub brk_start: usize,
    pub brk: usize,
    pub user_stack_areas: VmArea,
    pub user_stack_start: usize,
    pub user_stack_end: usize,
}

impl MemorySet {
    /// 新建一个空的地址空间
    pub fn new_bare() -> Self {
        Self {
            page_table: Arc::new(SyncUnsafeCell::new(PageTable::new())),
            mmap_areas: Vec::new(),
            heap_areas: VmArea::new(
                0.into(),
                0.into(),
                MapType::Framed,
                VmAreaType::UserHeap,
                MapPermission::R | MapPermission::W | MapPermission::U,
                None,
                0,
            ),
            mmap_manager: MmapManager::new(VirtAddr::from(MMAP_BASE), VirtAddr::from(MMAP_BASE)),

            brk_start: 0,
            brk: 0,
            user_stack_areas: VmArea::new(
                0.into(),
                0.into(),
                MapType::Framed,
                VmAreaType::UserStack,
                MapPermission::R | MapPermission::W | MapPermission::U,
                None,
                0,
            ),
            user_stack_start: 0,
            user_stack_end: 0,
        }
    }

    /// Create an empty `MemorySet` but owns the global kernel mapping
    pub fn new_from_global() -> Self {
        let kernel_space = &acquire_kvmm();
        // TODO: optimize:
        // Now we copy all the kernel space's ptes one by one
        // but actually we can only copy the root ppn's corresponding ptes(i.e. level 1)
        // which may be faster (see `PageTable::from_global()`)
        let mut new_page_table = PageTable::new();
        for area in kernel_space.mmap_areas.iter() {
            let pte_flags = PTEFlags::from_bits(area.permission.bits()).unwrap();
            for vpn in area.vpn_range {
                let ppn = kernel_space.translate(vpn).unwrap().ppn();
                new_page_table.map(vpn, ppn, pte_flags);
            }
        }
        Self {
            page_table: Arc::new(SyncUnsafeCell::new(new_page_table)),
            mmap_areas: Vec::new(),
            heap_areas: VmArea::new(
                0.into(),
                0.into(),
                MapType::Framed,
                VmAreaType::UserHeap,
                MapPermission::R | MapPermission::W | MapPermission::U,
                None,
                0,
            ),
            mmap_manager: MmapManager::new(VirtAddr::from(MMAP_BASE), VirtAddr::from(MMAP_BASE)),
            brk_start: 0,
            brk: 0,
            user_stack_areas: VmArea::new(
                0.into(),
                0.into(),
                MapType::Framed,
                VmAreaType::UserStack,
                MapPermission::R | MapPermission::W | MapPermission::U,
                None,
                0,
            ),
            user_stack_start: 0,
            user_stack_end: 0,
        }
    }

    /// 获取当前页表的 token
    pub fn token(&self) -> usize {
        unsafe { (*self.page_table.get()).token() }
    }

    /// 在当前地址空间插入一个 `Framed` 方式映射到物理内存的逻辑段
    pub fn insert_framed_area(
        &mut self,
        start_va: VirtAddr,
        end_va: VirtAddr,
        permission: MapPermission,
        area_type: VmAreaType,
    ) {
        self.insert(
            VmArea::new(
                start_va,
                end_va,
                MapType::Framed,
                area_type,
                permission,
                None,
                0,
            ),
            None,
        );
    }

    // pub fn remove_mmap_area_with_start_vpn(&mut self, start_vpn: VirtPageNum) {
    //     if let Some((idx, mmap_area)) = self
    //         .mmap_areas
    //         .iter_mut()
    //         .enumerate()
    //         .find(|(_, area)| area.vpn_range.get_start() == start_vpn)
    //     {
    //         mmap_area.erase_pagetable(self.page_table.get_mut());
    //         self.mmap_areas.remove(idx);
    //     }
    // }

    /// 通过起始虚拟页号删除对应的逻辑段（包括连续逻辑段和离散逻辑段）
    pub fn remove_area_with_start_vpn(&mut self, start_vpn: VirtPageNum) {
        if let Some((idx, vm_area)) = self
            .mmap_areas
            .iter_mut()
            .enumerate()
            .find(|(_, area)| area.vpn_range.get_start() == start_vpn)
        {
            vm_area.erase_pagetable(unsafe { &mut (*self.page_table.get()) });
            self.mmap_areas.remove(idx);
        }
    }

    // pub fn remove_area(&mut self, start_va: VirtAddr, end_va: VirtAddr) {
    //     let mut op = |areas: &mut Vec<VmArea>| {
    //         let mut len = areas.len();
    //         let mut idx = 0;
    //         let start_vpn = start_va.floor();
    //         let end_vpn = end_va.ceil();
    //         let mut finish = false;

    //         while idx < len {
    //             let area = &mut areas[idx];
    //             let area_start_vpn = area.start_vpn();
    //             let area_end_vpn = area.end_vpn();
    //             let mut area_remove;
    //             if start_vpn > area_start_vpn && area_end_vpn > end_vpn {
    //                 // area_start_vpn < start_vpn < end_vpn < area_end_vpn
    //                 let front = area.split_left_pop(start_vpn, area.permission);
    //                 let end = area.split_right_pop(end_vpn, area.permission);
    //                 area_remove = areas.remove(idx);
    //                 areas.push(front);
    //                 areas.push(end);
    //                 finish = true;
    //             } else if area_start_vpn >= start_vpn
    //                 && area_start_vpn < end_vpn
    //                 && area_end_vpn >= end_vpn
    //             {
    //                 // start_vpn <= area_start_vpn < end_vpn <= area_end_vpn
    //                 area_remove = area.split_left_pop(end_vpn, area.permission);
    //                 idx += 1;
    //             } else if area_start_vpn <= start_vpn
    //                 && area_end_vpn > start_vpn
    //                 && area_end_vpn <= end_vpn
    //             {
    //                 // area_start_vpn <= start_vpn < area_end_vpn <= end_vpn
    //                 area_remove = area.split_right_pop(start_vpn,
    // area.permission);                 idx += 1;
    //             } else if area_start_vpn >= start_vpn && area_end_vpn <= end_vpn
    // {                 // start_vpn <= area_start_vpn < area_end_vpn <=
    // end_vpn                 area_remove = areas.remove(idx);
    //                 len -= 1;
    //             } else {
    //                 idx += 1;
    //                 continue;
    //             }

    //             area_remove
    //                 .write_back(unsafe { &mut (*self.page_table.get()) })
    //                 .unwrap();
    //             area_remove.erase_pagetable(unsafe { &mut
    // (*self.page_table.get()) });

    //             if finish {
    //                 return;
    //             }
    //         }
    //     };

    //     op(&mut self.vm_areas);
    //     op(&mut self.mmap_areas);
    // }

    /// 在当前地址空间插入一个新的连续逻辑段
    ///
    /// - 物理页号是随机分配的
    /// - 如果是以 Framed 方式映射到物理内存,
    /// 还可以可选性地在那些被映射到的物理页帧上写入一些初始化数据
    /// - data:(osinode,offset,len,page_offset)
    pub fn insert(&mut self, mut map_area: VmArea, data: Option<(usize, usize, usize)>) {
        map_area.inflate_pagetable(unsafe { &mut (*self.page_table.get()) });
        if let Some(data) = data {
            // 写入初始化数据，如果数据存在
            map_area.copy_data(
                unsafe { &mut (*self.page_table.get()) },
                data.0,
                data.1,
                data.2,
            );
        }
        self.mmap_areas.push(map_area); // 将生成的数据段压入 areas
                                        // 使其生命周期由areas控制
    }

    /// 在当前地址空间插入一段已被分配空间的连续逻辑段
    ///
    /// 主要用于 COW 创建时子进程空间连续逻辑段的插入，其要求指定物理页号
    fn push_mapped_area(&mut self, map_area: VmArea) {
        self.mmap_areas.push(map_area);
    }

    /// 映射跳板的虚拟页号和物理物理页号
    // pub fn map_trampoline(&mut self) {
    //     extern "C" {
    //         fn strampoline();
    //     }
    //     self.page_table.map(
    //         VirtAddr::from(TRAMPOLINE).into(),
    //         PhysAddr::from(strampoline as usize).into(),
    //         PTEFlags::R | PTEFlags::X,
    //     );
    // }

    // fn map_trap_context(&mut self) {
    //     self.insert(
    //         VmArea::new(
    //             TRAP_CONTEXT.into(),
    //             TRAMPOLINE.into(),
    //             MapType::Framed,
    //             MapPermission::R | MapPermission::W,
    //             None,
    //             0,
    //         ),
    //         None,
    //     );
    // }

    /// 中 ELF 文件中构建出一个 [`MemorySet`]
    ///
    /// *因为我们是加载 ELF 文件，所以我们只关心执行视图(Execution View)*
    ///
    /// *需要注意的是，无论是什么视图，对于 ELF
    /// 文件来说只是划分标准不同而已，布局基本没有差别*
    ///
    /// ELF 文件在 x64 的布局(Execution View):
    ///
    /// ```text
    /// +----------------------+
    /// |    Program Header    | <-- ELF Header 包含了 ELF 文件的各个段的长度等基本信息等
    /// +----------------------+
    /// | Program Header Table | <-- ph_* 包含了运行时加载所需的基本信息
    /// +----------------------+
    /// |       Segment1       |
    /// +----------------------+
    /// |       Segment2       |
    /// +----------------------+
    /// |         ...          |
    /// +----------------------+
    /// | Section Header Table |
    /// |      (Optional)      |
    /// +----------------------+
    /// ```
    ///
    /// 当前实现中，ELF 加载后在内存中的布局(进程的地址空间布局):
    ///
    /// ```text
    /// +--------------------+
    /// |     trampoline     |
    /// +--------------------+
    /// |      trap_cx       |
    /// +--------------------+
    /// |     Guard Page     | <-- 保护页
    /// +--------------------+
    /// |                    |
    /// |     User Stack     | <-- 用户虚拟地址空间(U-mode)中的用户栈
    /// |                    |
    /// +--------------------+
    /// |     Guard Page     |
    /// +--------------------+
    /// |                    |
    /// |     mmap Areas     | <-- mmap 区
    /// |                    |
    /// +--------------------+
    /// |                    |
    /// |        ...         |
    /// |                    |
    /// +--------------------+ <-- brk
    /// |                    |
    /// |                    | <-- brk
    /// |                    | <-- brk
    /// |     User Heap      |
    /// |                    |
    /// |                    |
    /// +--------------------+ <-- brk_start
    /// |                    |
    /// |    Data Segments   | <-- ELF 文件加载后所有 Segment 的集合
    /// |                    |
    /// +--------------------+
    /// ```
    pub fn load_elf(elf_file: Arc<dyn File>) -> LoadedELF {
        let mut memory_set = Self::new_from_global();
        let mut auxs = Vec::new();

        // 第一次读取前64字节确定程序表的位置与大小
        let elf_head_data = elf_file.read_to_vec(0, 64);
        let elf_head_data_slice = elf_head_data.as_slice();
        let elf = xmas_elf::ElfFile::new(elf_head_data_slice).unwrap();

        let ph_entry_size = elf.header.pt2.ph_entry_size() as usize;
        let ph_offset = elf.header.pt2.ph_offset() as usize;
        let ph_count = elf.header.pt2.ph_count() as usize;
        let mut entry_point = elf.header.pt2.entry_point() as usize;
        info!("[map_elf]: entry point {:#x}", entry_point);

        // 进行第二次读取，这样的elf对象才能正确解析程序段头的信息
        let elf_head_data = elf_file.read_to_vec(0, ph_offset + ph_count * ph_entry_size);
        let elf = xmas_elf::ElfFile::new(elf_head_data.as_slice()).unwrap();

        // 记录目前涉及到的最大的虚拟地址
        let mut brk_start_va = VirtAddr(0);
        let mut max_end_vpn = VirtPageNum(0);
        let mut head_va = 0;

        // auxs.push(AuxEntry(AT_EXECFN, 32));
        // do not add this line, too wide
        // auxs.push(AuxEntry(AT_NULL, 0));
        // 遍历程序段进行加载
        for i in 0..ph_count as u16 {
            let ph = elf.program_header(i).unwrap();
            match ph.get_type().unwrap() {
                xmas_elf::program::Type::Load => {
                    let start_va: VirtAddr = (ph.virtual_addr() as usize).into();
                    let end_va: VirtAddr = ((ph.virtual_addr() + ph.mem_size()) as usize).into();
                    if head_va == 0 {
                        head_va = start_va.0;
                    }
                    let mut permission = MapPermission::U;
                    let ph_flags = ph.flags();
                    if ph_flags.is_read() {
                        permission |= MapPermission::R;
                    }
                    if ph_flags.is_write() {
                        permission |= MapPermission::W;
                    }
                    if ph_flags.is_execute() {
                        permission |= MapPermission::X;
                    }
                    let map_area = VmArea::new(
                        start_va,
                        end_va,
                        MapType::Framed,
                        VmAreaType::Elf,
                        permission,
                        Some(Arc::clone(&elf_file)),
                        start_va.page_offset(),
                    );
                    debug!(
                        "[map_elf] [{:#x}, {:#x}], permission: {:?} start...",
                        start_va.0, end_va.0, permission
                    );
                    debug!(
                        "[map_elf] ph offset {:#x}, file size {:#x}, mem size {:#x}",
                        ph.offset(),
                        ph.file_size(),
                        ph.mem_size()
                    );
                    max_end_vpn = map_area.vpn_range.get_end();
                    brk_start_va = end_va;
                    memory_set.insert(
                        map_area,
                        Some((
                            ph.offset() as usize,
                            ph.file_size() as usize,
                            start_va.page_offset(),
                        )),
                    );
                }
                _ => continue,
            }
        }

        let ph_head_addr = head_va + elf.header.pt2.ph_offset() as usize;

        let max_end_va: VirtAddr = max_end_vpn.into();
        let mut user_stack_bottom: usize = max_end_va.into();
        user_stack_bottom += PAGE_SIZE;
        let user_stack_top = user_stack_bottom + USER_STACK_SIZE;

        // get auxv vector
        auxs.push(AuxEntry(0x21, 0 as usize)); // no vdso
        auxs.push(AuxEntry(0x28, 0 as usize)); // AT_L1I_CACHESIZE:     0
        auxs.push(AuxEntry(0x29, 0 as usize)); // AT_L1I_CACHEGEOMETRY: 0x0
        auxs.push(AuxEntry(0x2a, 0 as usize)); // AT_L1D_CACHESIZE:     0
        auxs.push(AuxEntry(0x2b, 0 as usize)); // AT_L1D_CACHEGEOMETRY: 0x0
        auxs.push(AuxEntry(0x2c, 0 as usize)); // AT_L2_CACHESIZE:      0
        auxs.push(AuxEntry(0x2d, 0 as usize)); // AT_L2_CACHEGEOMETRY:  0x0
        auxs.push(AuxEntry(AT_PHENT, elf.header.pt2.ph_entry_size() as usize)); // ELF64 header 64bytes
        auxs.push(AuxEntry(AT_PHNUM, ph_count as usize));
        // Interp
        auxs.push(AuxEntry(AT_BASE, 0));
        auxs.push(AuxEntry(AT_FLAGS, 0 as usize));
        auxs.push(AuxEntry(AT_ENTRY, elf.header.pt2.entry_point() as usize));
        auxs.push(AuxEntry(AT_UID, 0 as usize));
        auxs.push(AuxEntry(AT_EUID, 0 as usize));
        auxs.push(AuxEntry(AT_GID, 0 as usize));
        auxs.push(AuxEntry(AT_EGID, 0 as usize));
        auxs.push(AuxEntry(AT_HWCAP, 0 as usize));
        auxs.push(AuxEntry(AT_PAGESZ, PAGE_SIZE as usize));
        auxs.push(AuxEntry(AT_CLKTCK, CLOCK_FREQ as usize));
        auxs.push(AuxEntry(AT_SECURE, 0 as usize));
        // do not add this line, program will run additional check?
        auxs.push(AuxEntry(
            AT_RANDOM,
            user_stack_top - 2 * core::mem::size_of::<usize>(),
        ));
        debug!("[from_elf] AT_PHDR  ph_head_addr is {:x} ", ph_head_addr);
        auxs.push(AuxEntry(AT_PHDR, ph_head_addr as usize));
        memory_set.insert(
            // change to lazy
            VmArea::new(
                user_stack_bottom.into(),
                user_stack_top.into(),
                MapType::Framed,
                VmAreaType::UserStack,
                MapPermission::R | MapPermission::W | MapPermission::U,
                Some(Arc::clone(&elf_file)),
                VirtAddr(user_stack_bottom).page_offset(),
            ),
            None,
        );
        info!(
            "[from_elf] map ustack: {:#x}, {:#x}",
            user_stack_bottom, user_stack_top,
        );

        // 分配用户堆，懒加载
        let user_heap_bottom: usize = usize::from(user_stack_top) + PAGE_SIZE;
        let user_heap_top: usize = user_heap_bottom + USER_HEAP_SIZE;
        memory_set.heap_areas = VmArea::new(
            user_heap_bottom.into(),
            user_heap_top.into(),
            MapType::Framed,
            VmAreaType::UserHeap,
            MapPermission::R | MapPermission::W | MapPermission::U,
            Some(Arc::clone(&elf_file)),
            VirtAddr(user_heap_bottom).page_offset(),
        );
        info!(
            "[from_elf] map heap: {:#x}, {:#x}",
            user_heap_bottom, user_heap_top,
        );
        memory_set.brk = user_heap_bottom;
        memory_set.brk_start = user_heap_bottom;

        LoadedELF {
            memory_set,
            user_stack_top,
            elf_entry: entry_point,
            auxs,
        }
    }

    /// Clone a same `MemorySet`
    pub fn from_existed_user_lazily(user_space: &mut Self) -> Self {
        let mut memory_set = Self::new_from_global();
        // SAFETY: the process inner has been locked when invoking this function
        let new_pagetable = unsafe { &mut (*memory_set.page_table.get()) };
        let user_pagetable = unsafe { &mut (*user_space.page_table.get()) };
        for area in user_space.mmap_areas.iter_mut() {
            // clear write bit && add cow bit
            if area.permission.contains(MapPermission::W)
                || area.permission.contains(MapPermission::COW)
            {
                area.permission |= MapPermission::COW;
                area.permission.remove(MapPermission::W);
            }
        }
        // copy data sections/trap_context/user_stack
        for area in user_space.mmap_areas.iter() {
            let mut new_area: VmArea = VmArea::from_another(area);
            // memory_set.push(new_area, None);
            // copy data from another space
            debug!(
                "[from_existed_user_lazily] area range [{:#x}, {:#x}), map perm {:?}",
                new_area.start_vpn().0,
                new_area.end_vpn().0,
                new_area.permission,
            );
            for vpn in area.vpn_range {
                // SAFETY: we've locked the process inner before calling this function
                if let Some(ph_frame) = unsafe { area.frame_map.get(&vpn) } {
                    // If there is related physcial frame, then we let the child and father share
                    // it.
                    let pte = user_pagetable.find_pte(vpn).unwrap();
                    if pte.flags().contains(PTEFlags::W) || pte.flags().contains(PTEFlags::COW) {
                        let mut new_flags: PTEFlags = pte.flags() | PTEFlags::COW;
                        new_flags.remove(PTEFlags::W);
                        pte.set_flags(new_flags);
                        assert!(pte.flags().contains(PTEFlags::COW));
                        assert!(!pte.flags().contains(PTEFlags::W));
                    }
                    user_pagetable.set_flags(vpn, pte.flags());
                    let dst_ppn = new_area.map_one_lazily(new_pagetable, vpn, ph_frame);
                    frame_add_ref(dst_ppn);
                } else {
                    debug!("no ppn for vpn {:#x}", vpn.0);
                }
            }
            memory_set.mmap_areas.push(new_area);
        }
        user_space.activate();
        new_pagetable.activate();
        memory_set
    }
    // fn push_lazily(&mut self, vm_area: VmArea, _: Option<&[u8]>) {
    //     self.mmap_areas.push(vm_area);
    // }
    /// Copy an address space using the Copy-On-Write (COW) technique.
    pub fn from_copy_on_write(user_space: &mut MemorySet) -> MemorySet {
        let mut new_memory_set = Self::new_from_global(); // use 1 page (page_table root)

        // This part is for copy on write
        let parent_areas = &user_space.mmap_areas;
        let parent_page_table = unsafe { &mut (*user_space.page_table.get()) };
        let new_mm_page_table = unsafe { &mut (*new_memory_set.page_table.get()) };
        for area in parent_areas.iter() {
            match area.area_type {
                // VmAreaType::TrapContext => {
                //     let new_area = VmArea::from_another(area);
                //     new_memory_set.insert(new_area, None);
                //     for vpn in area.vpn_range {
                //         let src_ppn = parent_page_table.translate(vpn).unwrap().ppn();
                //         let dst_ppn = new_memory_set.translate(vpn).unwrap().ppn();
                //         // println!{"[COW TRAP_CONTEXT] mapping {:?} --- {:?}, src: {:?}", vpn,
                //         // dst_ppn, src_ppn};
                //         dst_ppn
                //             .as_bytes_array()
                //             .copy_from_slice(src_ppn.as_bytes_array());
                //     }
                // }
                VmAreaType::UserStack | VmAreaType::Elf => {
                    let mut new_area = VmArea::from_another(area);
                    // map the former physical address
                    for vpn in area.vpn_range {
                        // change the map permission of both pagetable
                        // get the former flags and ppn
                        let pte = parent_page_table.translate(vpn).unwrap();
                        let pte_flags = pte.flags() & !PTEFlags::W;
                        let src_ppn = pte.ppn();
                        // frame_add_ref(src_ppn);
                        // change the flags of the src_pte
                        parent_page_table.set_flags(vpn, pte_flags);
                        parent_page_table.set_cow(vpn);
                        // map the cow page table to src_ppn
                        new_mm_page_table.map(vpn, src_ppn, pte_flags);
                        new_mm_page_table.set_cow(vpn);
                        new_area
                            .frame_map
                            .insert(vpn, FrameTracker::from_ppn(src_ppn).into());
                    }
                    new_memory_set.push_mapped_area(new_area);
                }
                _ => {
                    unreachable!()
                }
            }
        }
        new_memory_set.mmap_manager = user_space.mmap_manager.clone();
        for (vpn, mmap_page) in user_space.mmap_manager.mmap_map.iter() {
            // Only perform copy-on-write on the already mapped segments.
            if mmap_page.valid {
                let vpn = vpn.clone();
                if let Some(pte) = parent_page_table.translate(vpn) {
                    // change the map permission of both pagetable
                    // get the former flags and ppn

                    let pte_flags = pte.flags() & !PTEFlags::W;
                    let src_ppn = pte.ppn();
                    // frame_add_ref(src_ppn);
                    // change the flags of the src_pte
                    parent_page_table.set_flags(vpn, pte_flags);
                    parent_page_table.set_cow(vpn);
                    // map the cow page table to src_ppn
                    new_mm_page_table.map(vpn, src_ppn, pte_flags);
                    new_mm_page_table.set_cow(vpn);
                }
            }
        }
        new_memory_set.user_stack_areas = VmArea::from_another(&user_space.user_stack_areas);
        for vpn in user_space.user_stack_areas.vpn_range.into_iter() {
            // change the map permission of both pagetable
            // get the former flags and ppn

            // Only perform copy-on-write on the already mapped segments.
            if let Some(pte) = parent_page_table.translate(vpn) {
                let pte_flags = pte.flags() & !PTEFlags::W;
                let src_ppn = pte.ppn();
                // frame_add_ref(src_ppn);
                // change the flags of the src_pte
                parent_page_table.set_flags(vpn, pte_flags);
                parent_page_table.set_cow(vpn);
                // map the cow page table to src_ppn
                new_mm_page_table.map(vpn, src_ppn, pte_flags);
                new_mm_page_table.set_cow(vpn);

                new_memory_set
                    .user_stack_areas
                    .frame_map
                    .insert(vpn, FrameTracker::from_ppn(src_ppn).into());
            }
        }
        new_memory_set.user_stack_start = user_space.user_stack_start;
        new_memory_set.user_stack_end = user_space.user_stack_end;

        new_memory_set.heap_areas = VmArea::from_another(&user_space.heap_areas);
        for vpn in user_space.heap_areas.vpn_range.into_iter() {
            // change the map permission of both pagetable
            // get the former flags and ppn

            // Only perform copy-on-write on the already mapped segments.
            if let Some(pte) = parent_page_table.translate(vpn) {
                let pte_flags = pte.flags() & !PTEFlags::W;
                let src_ppn = pte.ppn();
                // frame_add_ref(src_ppn);
                // change the flags of the src_pte
                parent_page_table.set_flags(vpn, pte_flags);
                parent_page_table.set_cow(vpn);
                // map the cow page table to src_ppn
                new_mm_page_table.map(vpn, src_ppn, pte_flags);
                new_mm_page_table.set_cow(vpn);

                new_memory_set
                    .heap_areas
                    .frame_map
                    .insert(vpn, FrameTracker::from_ppn(src_ppn).into());
            }
        }
        new_memory_set.brk_start = user_space.brk_start;
        new_memory_set.brk = user_space.brk;

        // for shm_area in user_space.shm_areas.iter() {
        //     let new_shm_area = VmArea::from_another(shm_area);

        //     for vpn in shm_area.vpn_range.into_iter() {
        //         // change the map permission of both pagetable
        //         // get the former flags and ppn

        //         if let Some(pte) = parent_page_table.translate(vpn) {
        //             let pte_flags = pte.flags();
        //             let src_ppn = pte.ppn();
        //             new_memory_set.page_table.map(vpn, src_ppn, pte_flags);
        //         }
        //     }
        //     new_memory_set.shm_areas.push(new_shm_area);
        // }
        // new_memory_set.shm_top = user_space.shm_top;
        // for (va, shm_tracker) in user_space.shm_trackers.iter() {
        //     let new_shm_tracker = SharedMemoryTracker::new(shm_tracker.key);
        //     new_memory_set
        //         .shm_trackers
        //         .insert(va.clone(), new_shm_tracker);
        // }

        new_memory_set
    }

    #[no_mangle]
    pub fn cow_alloc(&mut self, vpn: VirtPageNum, former_ppn: PhysPageNum) -> isize {
        // 如果只有一个引用，那么改回 writable, 而不是重新分配 ppn
        if enquire_refcount(former_ppn) == 1 {
            unsafe { &mut (*self.page_table.get()) }.reset_cow(vpn);
            // change the flags of the src_pte
            unsafe { &mut (*self.page_table.get()) }.set_flags(
                vpn,
                unsafe { &mut (*self.page_table.get()) }
                    .translate(vpn)
                    .unwrap()
                    .flags()
                    | PTEFlags::W,
            );
            return 0;
        }
        // 如果有多个引用，那么分配一个新的物理页，将内容复制过去
        let frame = alloc_frame().unwrap();
        let ppn = frame.ppn;
        self.remap_cow(vpn, ppn, former_ppn);

        // 注意: 这里通过 BTreeMap insert() 减少了引用计数
        for area in self.mmap_areas.iter_mut() {
            let head_vpn = area.vpn_range.get_start();
            let tail_vpn = area.vpn_range.get_end();
            if vpn < tail_vpn && vpn >= head_vpn {
                // Before the BTreeMap insert, enqueue_refcount(former_ppn) > 1
                area.frame_map.insert(vpn, Arc::new(frame));
                // After the BTreeMap insert, since vpn key has already been inserted in
                // frame_map during from_copy_on_write(), the insert will return the old value,
                // the original FrameTracker will be dropped, reducing the reference count of
                // former_ppn.
                return 0;
            }
        }
        if vpn >= VirtPageNum::from(self.mmap_manager.mmap_start)
            && vpn < VirtPageNum::from(self.mmap_manager.mmap_top)
        {
            self.mmap_manager.frame_trackers.insert(vpn, frame);
            return 0;
        }
        if vpn >= self.user_stack_areas.vpn_range.get_start()
            && vpn < self.user_stack_areas.vpn_range.get_end()
        {
            self.user_stack_areas.frame_map.insert(vpn, Arc::new(frame));
            return 0;
        }

        if vpn >= self.heap_areas.vpn_range.get_start() && vpn < self.heap_areas.vpn_range.get_end()
        {
            self.heap_areas.frame_map.insert(vpn, Arc::new(frame));
            return 0;
        }
        // for mmap_area in self.mmap_areas.iter_mut() {
        //     let head_vpn = mmap_area.vpn_range.get_start();
        //     let tail_vpn = mmap_area.vpn_range.get_end();
        //     if vpn < tail_vpn && vpn >= head_vpn {
        //         mmap_area.frame_map.insert(vpn, Arc::new(frame));
        //         return 0;
        //     }
        // }
        // let head_vpn = self.heap_areas.vpn_range.get_start();
        // let tail_vpn = self.heap_areas.vpn_range.get_end();
        // if vpn < tail_vpn && vpn >= head_vpn {
        //     self.heap_areas.frame_map.insert(vpn, Arc::new(frame));
        //     return 0;
        // }
        panic!("cow of of range");
    }

    fn remap_cow(&mut self, vpn: VirtPageNum, ppn: PhysPageNum, former_ppn: PhysPageNum) {
        unsafe { &mut (*self.page_table.get()) }.remap_cow(vpn, ppn, former_ppn);
    }

    // 为mmap缺页分配空页表
    // pub fn lazy_mmap(&mut self, stval: VirtPageNum) {
    //     for mmap_area in self.mmap_areas.iter_mut() {
    //         if stval >= mmap_area.vpn_range.get_start().into()
    //             && stval < mmap_area.vpn_range.get_end().into()
    //         {
    //             mmap_area.lazy_map_vpn(stval.floor(), unsafe { &mut
    // (*self.page_table.get()) });         }
    //     }
    // }
    pub fn lazy_mmap(&mut self, vpn: VirtPageNum) {
        if let Some(frame) = alloc_frame() {
            let ppn = frame.ppn;
            self.mmap_manager.frame_trackers.insert(vpn, frame);
            let mmap_page = self.mmap_manager.mmap_map.get_mut(&vpn).unwrap();
            let pte_flags = PTEFlags::from_bits((mmap_page.prot.bits() << 1 & 0xf) as u16).unwrap();
            let pte_flags: PTEFlags = pte_flags | PTEFlags::U;
            let page_table = unsafe { &mut (*self.page_table.get()) };
            page_table.map(vpn, ppn, pte_flags);
            mmap_page.lazy_map_page(page_table.token());
        } else {
            panic!("No more memory!");
        }
    }

    pub fn lazy_alloc_heap(&mut self, vpn: VirtPageNum) -> isize {
        self.heap_areas
            .lazy_map_vpn(vpn, unsafe { &mut (*self.page_table.get()) });

        0
    }

    pub fn lazy_alloc_stack(&mut self, vpn: VirtPageNum) -> isize {
        self.user_stack_areas
            .lazy_map_vpn(vpn, unsafe { &mut (*self.page_table.get()) });

        0
    }

    /// 根据多级页表和 vpn 查找页表项
    pub fn translate(&self, vpn: VirtPageNum) -> Option<PageTableEntry> {
        unsafe { (*self.page_table.get()).translate(vpn) }
    }

    /// 回收应用地址空间
    ///
    /// 将地址空间中的逻辑段列表 areas 清空（即执行 Vec 向量清空），
    /// 这将导致应用地址空间被回收（即进程的数据和代码对应的物理页帧都被回收），
    /// 但用来存放页表的那些物理页帧此时还不会被回收（会由父进程最后回收子进程剩余的占用资源）
    pub fn recycle_data_pages(&mut self) {
        //*self = Self::new_bare();
        self.mmap_areas.clear();
    }

    /// 在地址空间中插入一个空的离散逻辑段
    ///
    /// - 已确定：
    ///     - 起止虚拟地址
    ///     - 映射方式：Framed
    ///     - permission
    /// - 留空：
    ///     - vpn_table
    ///     - data_frames
    pub fn insert_mmap_area(
        &mut self,
        start_va: VirtAddr,
        end_va: VirtAddr,
        permission: MapPermission,
        area_type: VmAreaType,
    ) {
        let new_mmap_area = VmArea::new(
            start_va,
            end_va,
            MapType::Framed,
            area_type,
            permission,
            None,
            0,
        );

        self.mmap_areas.push(new_mmap_area);
    }

    pub fn check_va_range(&self, start_va: VirtAddr, len: usize) -> bool {
        let end_va = VirtAddr::from(start_va.0 + len);
        for area in self.mmap_areas.iter() {
            if area.vpn_range.get_start() <= start_va.floor()
                && end_va.ceil() <= area.vpn_range.get_end()
            {
                return true;
            }
        }
        for mmap_area in self.mmap_areas.iter() {
            if mmap_area.vpn_range.get_start() <= start_va.floor()
                && end_va.ceil() <= mmap_area.vpn_range.get_end()
            {
                return true;
            }
        }
        if self.heap_areas.vpn_range.get_start() <= start_va.floor()
            && end_va.ceil() <= self.heap_areas.vpn_range.get_end()
        {
            return true;
        }
        return false;
    }

    pub fn is_lazy_mapped(&self, addr_vpn: VirtPageNum) -> bool {
        unsafe { &mut (*self.page_table.get()) }
            .find_pte(addr_vpn)
            .is_some()
    }

    /// Refresh TLB with `sfence.vma`
    pub fn activate(&self) {
        unsafe {
            let page_table = &mut (*self.page_table.get());
            page_table.activate();
        }
    }

    /// Find the immutable ref of map area by the given vpn
    pub fn find_vm_area_by_vpn(&self, vpn: VirtPageNum) -> Option<&VmArea> {
        // Range query to find the map area that this vpn belongs to
        for area in self.mmap_areas.iter() {
            if vpn == area.start_vpn() {
                return Some(area);
            }
        }
        None
    }
}

pub struct LoadedELF {
    pub memory_set: MemorySet,
    pub user_stack_top: usize,
    pub elf_entry: usize,
    pub auxs: Vec<AuxEntry>,
}
