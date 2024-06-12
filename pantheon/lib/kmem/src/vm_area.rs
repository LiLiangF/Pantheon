use alloc::{collections::BTreeMap, sync::Arc, vec};

use config::{KERNEL_DIRECT_OFFSET, PAGE_SIZE};
use utlis::async_utlis::block_on;
use vfs::{file::SeekFrom, File};

use crate::{
    address::{PhysPageNum, Step, VPNRange, VirtAddr, VirtPageNum},
    frame_allocator::{alloc_frame, FrameTracker},
    page_table::{PTEFlags, PageTable},
    permission::{MapPermission, MapType},
};

pub struct VmArea {
    pub area_type: VmAreaType, // Area的类型
    pub vpn_range: VPNRange, // Area的虚拟页范围 
    pub map_type: MapType, // 映射类别
    pub permission: MapPermission,// 映射标志位
    pub file: Option<Arc<dyn File>>, // 被映射的文件
    pub file_offset: usize,          // 被映射的文件在文件中的偏移量
    pub frame_map: BTreeMap<VirtPageNum, Arc<FrameTracker>>, //页帧与虚拟页号的映射关系 vpn -> frame_tracker
}

#[derive(Copy, Clone, PartialEq, Debug)]
pub enum VmAreaType {
    UserHeap,
    UserStack,
    Elf,
    Shared, // Mmap
    KernelStack,
    KernelSpace,
}

impl VmArea {
    pub fn new(
        start_va: VirtAddr,
        end_va: VirtAddr,
        map_type: MapType,
        area_type: VmAreaType,
        permission: MapPermission,
        file: Option<Arc<dyn File>>,
        file_offset: usize,
    ) -> Self {
        Self {
            vpn_range: VPNRange::from_va(start_va, end_va),
            map_type,
            area_type,
            permission,
            frame_map: BTreeMap::new(),
            file,
            file_offset,
        }
    }

    pub fn from_another(another: &Self) -> Self {
        let ret = Self {
            area_type: another.area_type,
            vpn_range: another.vpn_range,
            frame_map: BTreeMap::new(),
            map_type: another.map_type,
            permission: another.permission,
            file: another.file.clone(),
            file_offset: another.file_offset,
        };
        ret
    }

    pub fn start_vpn(&self) -> VirtPageNum {
        self.vpn_range.get_start()
    }

    pub fn end_vpn(&self) -> VirtPageNum {
        self.vpn_range.get_end()
    }

    pub fn inflate_pagetable(&mut self, page_table: &mut PageTable) {
        match self.map_type {
            MapType::Identical => {
                unreachable!();
            }
            MapType::Framed => {
                self.vpn_range.into_iter().for_each(|vpn| {
                    let frame = alloc_frame().expect("out of memory");
                    let ppn = frame.ppn;
                    if self.frame_map.contains_key(&vpn) {
                        panic!("vm area overlap");
                    }
                    self.frame_map.insert(vpn, Arc::new(frame));
                    let flags = PTEFlags::from_bits(self.permission.bits()).unwrap();
                    page_table.map(vpn, ppn, flags);
                });
            }
            MapType::Direct => {
                self.vpn_range.into_iter().for_each(|vpn| {
                    let ppn = PhysPageNum(vpn.0 - KERNEL_DIRECT_OFFSET);
                    let flags = PTEFlags::from_bits(self.permission.bits()).unwrap();
                    page_table.map(vpn, ppn, flags);
                });
            }
        }
    }

    /// 将当前逻辑段到物理内存的映射从传入的该逻辑段所属的地址空间的多级页表中删除
    /// 写回文件(如果 map_perm 包含 W)
    pub async fn write_back(&self, page_table: &mut PageTable) -> Result<(), ()> {
        if !self.permission.contains(MapPermission::W) {
            return Ok(());
        }
        if self.file.is_none() {
            return Ok(());
        }
        let file = self.file.as_ref().unwrap();
        if !file.writeable() {
            return Ok(());
        }
        for vpn in self.vpn_range {
            match page_table.translate(vpn) {
                None => {}
                Some(pte) => {
                    if !pte.is_valid() {
                        continue;
                    }
                    let data = pte.ppn().as_bytes_array();
                    let offset =
                        (vpn.0 - self.vpn_range.get_start().0) * PAGE_SIZE + self.file_offset;
                    file.lseek(SeekFrom::SeekSet(offset.try_into().unwrap()));
                    file.write(data.len(), data).await;
                }
            }
        }
        Ok(())
    }

    /// 将当前逻辑段到物理内存的映射从传入的该逻辑段所属的地址空间的多级页表中删除
    pub fn erase_pagetable(&mut self, page_table: &mut PageTable) {
        for vpn in self.vpn_range {
            // self.write_back(page_table).unwrap();
            page_table.unmap(vpn);
        }
    }

    pub fn copy_data(
        &mut self,
        page_table: &mut PageTable,
        data_start: usize,
        mut data_len: usize,
        mut page_offset: usize,
    ) {
        assert_eq!(self.map_type, MapType::Framed);
        let mut offset: usize = 0;
        let mut current_vpn = self.vpn_range.get_start();
        let file = self.file.as_ref().unwrap();
        loop {
            let mut data = vec![0u8; data_len.min(PAGE_SIZE)];
            block_on(file.do_read(
                (data_start + offset) as usize,
                data_len.min(PAGE_SIZE),
                &mut data,
                true,
            ));
            let data_slice = data.as_slice();

            let src = &data_slice[0..data_len.min(PAGE_SIZE - page_offset)];
            let dst = &mut page_table
                .translate(current_vpn)
                .unwrap()
                .ppn()
                .as_bytes_array()[page_offset..page_offset + src.len()];
            dst.copy_from_slice(src);
            offset += PAGE_SIZE - page_offset;

            page_offset = 0;
            data_len -= src.len();
            if data_len == 0 {
                break;
            }
            current_vpn.step();
        }
    }

    pub fn lazy_map_vpn(&mut self, vpn: VirtPageNum, page_table: &mut PageTable) {
        self.map_one(page_table, vpn);
    }

    pub fn map_one(&mut self, page_table: &mut PageTable, vpn: VirtPageNum) -> PhysPageNum {
        let ppn: PhysPageNum;
        match self.map_type {
            MapType::Direct => {
                ppn = PhysPageNum(vpn.0 - KERNEL_DIRECT_OFFSET);
            }
            MapType::Framed => {
                if let Some(frame) = alloc_frame() {
                    ppn = frame.ppn;
                    self.frame_map.insert(vpn, Arc::new(frame));
                } else {
                    panic!("No more memory!");
                }
            }
            MapType::Identical => {
                unreachable!();
            }
        }
        let pte_flags = PTEFlags::from_bits(self.permission.bits()).unwrap();
        page_table.map(vpn, ppn, pte_flags);
        ppn
    }
    /// only add the given va and pa to the pagetable without allocating new
    /// physical frame
    pub fn map_one_lazily(
        &mut self,
        page_table: &mut PageTable,
        vpn: VirtPageNum,
        ph_frame: &Arc<FrameTracker>,
    ) -> PhysPageNum {
        match self.map_type {
            MapType::Framed => {
                self.frame_map.insert(vpn, ph_frame.clone());
            }
            _ => {
                panic!("Unsupported map type");
            }
        }
        let ppn = ph_frame.ppn;
        let pte_flags = PTEFlags::from_bits(self.permission.bits()).unwrap();
        page_table.map(vpn, ppn, pte_flags);
        ppn
    }

    // // 将 map_area 分裂, 并返回高地址部分
    // pub fn split_right_pop(&mut self, split_vpn: VirtPageNum, new_perm:
    // MapPermission) -> VmArea {     let mut new_data_map = BTreeMap::new();
    //     let mut vpn = split_vpn;
    //     let vpn_end = self.vpn_range.get_end();
    //     while vpn < vpn_end {
    //         let frame = self.frame_map.remove(&vpn).unwrap();
    //         new_data_map.insert(vpn, frame);
    //         vpn.step();
    //     }

    //     let new_area = VmArea {
    //         vpn_range: VPNRange::new(split_vpn, self.vpn_range.get_end()),
    //         frame_map: new_data_map,
    //         map_type: self.map_type,
    //         permission: new_perm,
    //         file: self.file.clone(),
    //         file_offset: self.file_offset
    //             + (split_vpn.0 - self.vpn_range.get_start().0) * PAGE_SIZE,
    //     };
    //     self.vpn_range = VPNRange::new(self.vpn_range.get_start(), split_vpn);
    //     new_area
    // }

    // // 将 map_area 分裂, 并返回低地址部分
    // pub fn split_left_pop(&mut self, split_vpn: VirtPageNum, new_perm:
    // MapPermission) -> VmArea {     let mut new_data_frames = BTreeMap::new();
    //     let mut vpn = self.vpn_range.get_start();
    //     let vpn_end = split_vpn;
    //     while vpn < vpn_end {
    //         let frame = self.frame_map.remove(&vpn).unwrap();
    //         new_data_frames.insert(vpn, frame);
    //         vpn.step();
    //     }

    //     let new_area = VmArea {
    //         vpn_range: VPNRange::new(self.vpn_range.get_start(), split_vpn),
    //         frame_map: new_data_frames,
    //         map_type: self.map_type,
    //         permission: new_perm,
    //         file: self.file.clone(),
    //         file_offset: self.file_offset,
    //     };

    //     self.vpn_range = VPNRange::new(split_vpn, self.vpn_range.get_end());
    //     self.file_offset =
    //         self.file_offset + (split_vpn.0 - self.vpn_range.get_start().0) *
    // PAGE_SIZE;     new_area
    // }
}
