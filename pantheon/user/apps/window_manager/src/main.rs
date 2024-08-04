#![no_std]
#![no_main]

// #[macro_use]
// extern crate user;
#[macro_use]
extern crate alloc;
extern crate tinybmp;

use alloc::{
    boxed::Box,
    collections::{BTreeMap, VecDeque},
    string::{String, ToString},
    vec::{self, Vec},
};
use core::{convert::TryInto, mem::swap, sync::atomic::AtomicUsize};

use derive_more::{From, Into, TryInto};
use embedded_graphics::{
    image::Image,
    mock_display::ColorMapping,
    mono_font::{
        ascii::{FONT_6X10, FONT_6X12, FONT_7X14},
        iso_8859_10::FONT_10X20,
        MonoTextStyle,
    },
    pixelcolor::Rgb888,
    prelude::*,
    primitives::{Line, PrimitiveStyle, PrimitiveStyleBuilder, Rectangle},
    text::{Alignment, Text, TextStyleBuilder},
};
use lazy_static::lazy_static;
use libd::{
    lib_event::{Event, EventArgType, EventSender, EventType},
    lib_request::{Request, RequestArgType, RequestReceiver, RequestType},
    println,
    syscall::{
        event_get, execve, fork, framebuffer, framebuffer_flush, get_time, getdents, listen, open,
        utils::OpenFlags,
    },
    utils::{DrawElementLine, DrawElementRect, DrawElementText},
};
use spin::Mutex;
use tinybmp::Bmp;
use virtio_input_decoder::{DecodeType, Key, KeyType, Mouse};
pub const VIRTGPU_XRES: u32 = 640;
pub const VIRTGPU_YRES: u32 = 480;
pub const FONT_WIDTH: u32 = 6;
pub const FONT_HEIGHT: u32 = 12;
pub const DEFAULT_WINDOW_SIZE: Size = Size {
    width: 250,
    height: 250,
};
// o--> x
// |
// |
// v
//
// y

pub const TITLEBAR_HEIGHT: u32 = 16;
pub const TASKBAR_HEIGHT: u32 = 16;
pub const MENUBAR_HEIGHT: u32 = 16;
pub const MENUBAR_ITEM_WIDTH: u32 = 32;
pub const VIRTGPU_LEN: usize = (VIRTGPU_XRES * VIRTGPU_YRES * 4) as usize;
pub static BUTTON_CLOSE_DATA: &[u8] = include_bytes!("../../asserts/button_close.bmp");
pub static BUTTON_MAX_DATA: &[u8] = include_bytes!("../../asserts/button_max.bmp");
pub static BUTTON_MIN_DATA: &[u8] = include_bytes!("../../asserts/button_min.bmp");
const SCREEN_MAX: Point = Point {
    x: VIRTGPU_XRES as i32,
    y: VIRTGPU_YRES as i32,
};
const MAX_WINDOW_SIZE: Size = Size {
    width: VIRTGPU_XRES as u32,
    height: (VIRTGPU_YRES - TASKBAR_HEIGHT) as u32,
};

pub struct Display {
    pub size: Size,
    pub fb: &'static mut [u8],
}
impl OriginDimensions for Display {
    fn size(&self) -> Size {
        self.size
    }
}

// static  local_framebuffer:Mutex<[u8;VIRTGPU_LEN]>=Mutex::new([0;
// VIRTGPU_LEN]);

impl Display {
    pub fn new(size: Size) -> Self {
        let fb_ptr = framebuffer() as *mut u8;
        let fb = unsafe { core::slice::from_raw_parts_mut(fb_ptr, VIRTGPU_LEN as usize) };
        Self { size, fb }
    }
    // pub fn copy_to_framebuffer(&mut self,new_fb:&[u8]){
    // 	self.fb.copy_from_slice(new_fb)
    // }
    pub fn flush(&self) {
        framebuffer_flush();
    }
}

trait DrawElement: Send + Sync {
    fn draw(&self, position: Point, bound: Point, target: &mut Display);
}
impl DrawElement for DrawElementRect {
    fn draw(&self, positon: Point, bound: Point, target: &mut Display) {
        let start = (self.start + positon).component_min(bound);
        let end = (self.start + self.size + positon).component_min(bound);
        let size = end - start;
        let size = Size::new(size.x as u32, size.y as u32);
        Rectangle::new(start, size)
            .into_styled(
                PrimitiveStyleBuilder::new()
                    .stroke_width(self.stoke_width)
                    .stroke_color(self.stoke_color)
                    .fill_color(self.fill_color)
                    .build(),
            )
            .draw(target)
            .unwrap();
    }
}
impl DrawElement for DrawElementLine {
    fn draw(&self, positon: Point, bound: Point, target: &mut Display) {
        let start = (self.start + positon).component_min(bound);
        let end = (self.end + positon).component_min(bound);
        Line::new(start, end)
            .into_styled(PrimitiveStyle::with_stroke(
                self.stoke_color,
                self.stoke_width,
            ))
            .draw(target)
            .unwrap();
    }
}
impl DrawElement for DrawElementText {
    fn draw(&self, position: Point, bound: Point, target: &mut Display) {
        let style = MonoTextStyle::new(&FONT_6X12, self.color);
        let text_style = TextStyleBuilder::new().baseline(embedded_graphics::text::Baseline::Top);
        let text_style = if self.centered {
            text_style.alignment(Alignment::Center)
        } else {
            text_style.alignment(Alignment::Left)
        }
        .build();
        Text::with_text_style(&self.text, self.position + position, style, text_style)
            .draw(target)
            .unwrap();
    }
}
struct Titlebar {
    title: String,
}
impl Titlebar {
    pub fn draw(
        &self,
        window_position: Point,
        window_size: Size,
        is_top: bool,
        target: &mut Display,
    ) {
        let title_size = window_size.x_axis() + Size::new(0, TITLEBAR_HEIGHT);
        let title_background_style = if is_top {
            PrimitiveStyleBuilder::new()
                .fill_color(Rgb888::CSS_CORNFLOWER_BLUE)
                .build()
        } else {
            PrimitiveStyleBuilder::new()
                .fill_color(Rgb888::CSS_GRAY)
                .build()
        };
        Rectangle::new(window_position, title_size)
            .into_styled(title_background_style)
            .draw(target)
            .unwrap();
        let center = window_position + title_size / 2;
        let text_area_size = Size::new(FONT_WIDTH * self.title.len() as u32, TITLEBAR_HEIGHT);
        // draw text background
        Rectangle::new(center - text_area_size / 2, text_area_size)
            .into_styled(
                PrimitiveStyleBuilder::new()
                    .fill_color(Rgb888::BLACK)
                    .build(),
            )
            .draw(target)
            .unwrap();
        let title_style = MonoTextStyle::new(&FONT_6X12, Rgb888::WHITE);
        Text::with_alignment(
            &self.title,
            center + Point::new(0, 2), // half of font height
            title_style,
            Alignment::Center,
        )
        .draw(target)
        .unwrap();
    }
}
struct Menubar {
    main_items: Vec<String>,
    sub_items: BTreeMap<usize, Vec<String>>,
    select_main: Option<usize>,
    select_sub: Option<usize>,
}
impl Menubar {
    pub fn new() -> Self {
        Self {
            main_items: vec![],
            sub_items: BTreeMap::new(),
            select_main: None,
            select_sub: None,
        }
    }
    pub fn get_submenu_area(&self) -> Option<(Point, Size)> {
        if let Some(selet_main) = self.select_main {
            println!("select_main:{:?}", selet_main);
            let position = Point::new((selet_main * MENUBAR_ITEM_WIDTH as usize) as i32, 0);
            let sub_count = self.sub_items.get(&selet_main).unwrap().len();
            let size = Size::new(MENUBAR_ITEM_WIDTH, MENUBAR_HEIGHT * sub_count as u32);
            Some((position, size))
        } else {
            None
        }
    }
    pub fn get_sub_item_id(&self, main_index: usize, sub_index: usize) -> usize {
        let index: usize = self
            .sub_items
            .values()
            .take(main_index)
            .map(|v| v.len())
            .sum();
        index + sub_index
    }
    pub fn draw(&self, position: Point, window_width: u32, target: &mut Display) {
        let menubar_size = Size::new(window_width, MENUBAR_HEIGHT);

        // menubar background
        {
            Rectangle::new(position, menubar_size)
                .into_styled(
                    PrimitiveStyleBuilder::new()
                        .fill_color(Rgb888::CSS_MEDIUM_PURPLE)
                        .build(),
                )
                .draw(target)
                .unwrap();
        }
        let mut item_position = position;
        let item_size = Size::new(MENUBAR_ITEM_WIDTH, MENUBAR_HEIGHT);
        for (index, name) in self.main_items.iter().enumerate() {
            if Some(index) == self.select_main {
                Rectangle::new(item_position, item_size)
                    .into_styled(PrimitiveStyleBuilder::new().fill_color(Rgb888::RED).build())
                    .draw(target)
                    .unwrap();
                // draw submenu
                let mut subitem_position = item_position + item_size.y_axis();
                for sub_name in self.sub_items.get(&index).unwrap() {
                    Rectangle::new(subitem_position, item_size)
                        .into_styled(
                            PrimitiveStyleBuilder::new()
                                .fill_color(Rgb888::CSS_MEDIUM_PURPLE)
                                .build(),
                        )
                        .draw(target)
                        .unwrap();
                    let item_style = MonoTextStyle::new(&FONT_6X12, Rgb888::WHITE);
                    Text::with_alignment(
                        sub_name,
                        subitem_position + Point::new(0, 10),
                        item_style,
                        Alignment::Left,
                    )
                    .draw(target)
                    .unwrap();
                    subitem_position += item_size.y_axis();
                }
            }

            let item_style = MonoTextStyle::new(&FONT_6X12, Rgb888::WHITE);
            Text::with_alignment(
                name,
                item_position + Point::new(0, 10),
                item_style,
                Alignment::Left,
            )
            .draw(target)
            .unwrap();
            item_position += item_size.x_axis();
        }
    }
}
struct Window {
    position: Point,
    size: Size,
    titlebar: Titlebar,
    hide_titlebar: bool,
    hide_menubar: bool,
    menubar: Menubar,
    draw_elments: Vec<Box<dyn DrawElement + Send + Sync>>,
    draw_elments_buffer: Vec<Box<dyn DrawElement + Send + Sync>>,
    closed: bool,
    maxed: bool,
    mined: bool,
}
impl Window {
    pub fn new(position: Point, size: Size, title: String, hide_menubar: bool) -> Self {
        Self {
            position,
            size,
            titlebar: Titlebar { title },
            hide_titlebar: false,
            hide_menubar,
            menubar: Menubar::new(),
            draw_elments: vec![],
            draw_elments_buffer: vec![],
            closed: false,
            maxed: false,
            mined: false,
        }
    }
    pub fn get_position(&self) -> Point {
        if self.maxed {
            Point::zero()
        } else {
            self.position
        }
    }
    pub fn get_size(&self) -> Size {
        // BUG use "SCREEN_SIZE" makes system lag
        if self.maxed {
            MAX_WINDOW_SIZE
        } else {
            self.size
        }
    }
    pub fn get_framesize(&self) -> Size {
        self.get_size() - self.get_titlebar_size().y_axis() - self.get_menubar_size().y_axis()
    }
    pub fn get_title(&self) -> String {
        self.titlebar.title.clone()
    }
    pub fn draw(&self, is_top: bool, target: &mut Display) {
        // println!("draw window,position:{:?},size:{:?}", self.position, self.size);
        let window_position = self.get_position();
        let window_size = self.get_size();
        let boarder_style = PrimitiveStyleBuilder::new()
            .stroke_width(2)
            .stroke_color(Rgb888::CSS_PINK);

        let boarder_style = if is_top {
            boarder_style.stroke_color(Rgb888::RED)
        } else {
            boarder_style
        };
        // frame background
        let frame_background_style = PrimitiveStyleBuilder::new().fill_color(Rgb888::WHITE);
        Rectangle::new(window_position, window_size)
            .into_styled(frame_background_style.build())
            .draw(target)
            .unwrap();
        // titlebar
        if !self.hide_titlebar {
            self.titlebar
                .draw(window_position, window_size, is_top, target);
        }
        let button_close = Bmp::from_slice(BUTTON_CLOSE_DATA).unwrap();
        let button_size = button_close.size();
        let button_position = window_position + window_size.x_axis() - button_size.x_axis();

        Image::new(&button_close, button_position)
            .draw(target)
            .unwrap();
        Line::new(button_position, button_position + button_size.y_axis())
            .into_styled(PrimitiveStyle::with_stroke(Rgb888::BLACK, 1))
            .draw(target)
            .unwrap();

        let button_max = Bmp::from_slice(BUTTON_MAX_DATA).unwrap();
        let button_position = button_position - button_size.x_axis();
        Image::new(&button_max, button_position)
            .draw(target)
            .unwrap();
        Line::new(button_position, button_position + button_size.y_axis())
            .into_styled(PrimitiveStyle::with_stroke(Rgb888::BLACK, 1))
            .draw(target)
            .unwrap();

        let button_min = Bmp::from_slice(BUTTON_MIN_DATA).unwrap();
        let button_position = button_position - button_size.x_axis();
        Image::new(&button_min, button_position)
            .draw(target)
            .unwrap();

        let frame_position =
            window_position + self.get_titlebar_size().y_axis() + self.get_menubar_size().y_axis();
        for e in &self.draw_elments {
            e.draw(
                frame_position,
                (window_position + window_size).component_min(SCREEN_MAX),
                target,
            );
        }

        // menubar
        if !self.hide_menubar {
            self.menubar.draw(
                window_position + Point::new(0, TITLEBAR_HEIGHT as i32),
                window_size.width,
                target,
            );
        }
        // boarder
        let boarder_size = Size::new(1, 1);
        Rectangle::new(
            window_position - boarder_size,
            window_size + boarder_size * 2,
        )
        .into_styled(boarder_style.build())
        .draw(target)
        .unwrap();
    }
    pub fn move_relative(&mut self, shift: Point) {
        self.position += shift
    }
    pub fn add_element(&mut self, element: Box<dyn DrawElement + Send + Sync>) {
        self.draw_elments_buffer.push(element);
    }
    pub fn flush_elements(&mut self) {
        self.draw_elments.clear();
        swap(&mut self.draw_elments, &mut self.draw_elments_buffer);
    }
    pub fn get_titlebar_size(&self) -> Size {
        Size::new(self.get_size().width, TITLEBAR_HEIGHT)
    }
    pub fn get_menubar_position(&self) -> Point {
        self.get_position() + self.get_titlebar_size().y_axis()
    }
    pub fn get_menubar_size(&self) -> Size {
        if self.hide_menubar {
            Size::new(self.get_size().width, 0)
        } else {
            Size::new(self.get_size().width, MENUBAR_HEIGHT)
        }
    }
    pub fn add_menu_item(&mut self, name: String) {
        let index = self.menubar.main_items.len();
        self.menubar.main_items.push(name);
        self.menubar.sub_items.insert(index, vec![]);
    }
    pub fn add_sub_menu_item(&mut self, main_item: u32, name: String) {
        self.menubar
            .sub_items
            .get_mut(&(main_item as usize))
            .unwrap()
            .push(name);
    }
    // try avoid elements overlap
    pub fn on_event(&mut self, target: DesktopElements, event: Event) -> Option<Event> {
        match target {
            DesktopElements::Titlebar(_) => match event.event_type {
                libd::lib_event::EventType::MouseClick => {
                    self.menubar.select_main.take();
                    // println!("click");
                    let position: Point = event.args[0].clone().try_into().unwrap();
                    let offset = (self.get_size().width as i32 - position.x) as u32;
                    // println!("offset:{:?}", offset);
                    let index = offset / TITLEBAR_HEIGHT;
                    // println!("index:{:?}", index);
                    match index {
                        // close
                        0 => {
                            // println!("close");
                            self.closed = true;
                            None
                        }
                        // toggle max
                        1 => {
                            // println!("max");
                            self.maxed ^= true;
                            Some(Event::resize(self.get_framesize()))
                        }
                        // min
                        2 => {
                            // println!("min");
                            self.mined = true;
                            None
                        }
                        _ => None,
                    }
                }
                libd::lib_event::EventType::MouseDrag => {
                    let shift: Point = event.args[0].clone().try_into().unwrap();
                    self.move_relative(shift);
                    None
                }
                _ => None,
            },
            DesktopElements::WindowFrame(_) => match event.event_type {
                libd::lib_event::EventType::MouseClick => {
                    self.menubar.select_main.take();
                    let click_position: Point = event.args[0].clone().try_into().unwrap();
                    let frame_click_position = click_position
                        - self.get_titlebar_size().y_axis()
                        - self.get_menubar_size().y_axis();
                    Some(Event::mouse_click(frame_click_position))
                }
                libd::lib_event::EventType::MousePress => {
                    self.menubar.select_main.take();
                    let press_position: Point = event.args[0].clone().try_into().unwrap();
                    let frame_press_position = press_position
                        - self.get_titlebar_size().y_axis()
                        - self.get_menubar_size().y_axis();
                    Some(Event::mouse_press(frame_press_position))
                }
                libd::lib_event::EventType::MouseDrag => {
                    self.menubar.select_main.take();
                    let shift: Point = event.args[0].clone().try_into().unwrap();
                    Some(Event::mouse_drag(shift))
                }
                libd::lib_event::EventType::MouseRelease => {
                    self.menubar.select_main.take();
                    let release_position: Point = event.args[0].clone().try_into().unwrap();
                    let frame_release_position = release_position
                        - self.get_titlebar_size().y_axis()
                        - self.get_menubar_size().y_axis();
                    Some(Event::mouse_release(frame_release_position))
                }
                libd::lib_event::EventType::KeyDown => Some(event),
                _ => None,
            },
            DesktopElements::Taskbar(_) => match event.event_type {
                libd::lib_event::EventType::MouseClick => {
                    self.menubar.select_main.take();
                    self.mined = false;
                    None
                }
                _ => None,
            },
            DesktopElements::Menubar(_) => match event.event_type {
                libd::lib_event::EventType::MouseClick => {
                    let position: Point = event.args[0].clone().try_into().unwrap();
                    let index = (position.x as u32 / MENUBAR_ITEM_WIDTH) as usize;
                    println!("main item index:{:?}", index);
                    if index < self.menubar.main_items.len() {
                        self.menubar.select_main = Some(index);
                    } else {
                        self.menubar.select_main.take();
                    }
                    None
                }
                _ => None,
            },
            DesktopElements::Submenu(_) => match event.event_type {
                libd::lib_event::EventType::MouseClick => {
                    let position: Point = event.args[0].clone().try_into().unwrap();
                    let offset = position.y
                        - self.get_menubar_size().height as i32
                        - self.get_titlebar_size().height as i32;
                    let index = (offset as u32 / MENUBAR_HEIGHT) as usize;
                    println!("sub menu index:{:?}", index);
                    let main_index = self.menubar.select_main.take().unwrap();
                    let sub_item_id = self.menubar.get_sub_item_id(main_index, index);
                    Some(Event::menu_item(sub_item_id as u32))
                }
                _ => None,
            },
        }
    }
}

struct Cursor {
    position: Point,
    press_on: Option<DesktopElements>,
    moved: bool, // for click event
}
impl Cursor {
    pub fn move_cursor(&mut self, event: Mouse) {
        let mut new_position = self.position;
        match event {
            Mouse::X(shift) => new_position += Point::new(shift as i32, 0),
            Mouse::Y(shift) => new_position += Point::new(0, shift as i32),
            _ => {}
        }

        self.position = new_position
            .component_max(Point::zero())
            .component_min(Point::new(VIRTGPU_XRES as i32, VIRTGPU_YRES as i32));
    }
    pub fn draw(&self, target: &mut Display) {
        Rectangle::new(self.position, Size::new(5, 5))
            .into_styled(
                PrimitiveStyleBuilder::new()
                    .stroke_width(0)
                    .fill_color(Rgb888::RED)
                    .build(),
            )
            .draw(target)
            .unwrap();
    }
}
#[derive(Debug, Clone, TryInto)]
enum DesktopElements {
    Titlebar(usize),    // window_id
    WindowFrame(usize), // window_id
    Taskbar(usize),     // window_id
    Menubar(usize),     // window_id
    Submenu(usize),     /* window_id
                         * Icon, */
}
struct WindowManager {
    window_map: BTreeMap<usize, Window>,
    window_order: Vec<usize>,
    cursor: Cursor,
    popup_requester: Option<usize>,
    pending_events: VecDeque<(DesktopElements, Event)>,
}
impl WindowManager {
    pub fn new() -> Self {
        Self {
            window_map: BTreeMap::new(),
            window_order: vec![],
            cursor: Cursor {
                position: Point::new(100, 100),
                press_on: None,
                moved: false,
            },
            popup_requester: None,
            pending_events: VecDeque::new(),
        }
    }
    pub fn add_window(&mut self, window_id: usize, window: Window) {
        self.window_map.insert(window_id, window);
        self.window_order.push(window_id);
    }
    pub fn remove_window(&mut self, window_id: usize) {
        self.window_map.remove(&window_id).unwrap();
        if let Some(index) = self.window_order.iter().position(|&x| x == window_id) {
            self.window_order.remove(index);
        };
    }
    pub fn remove_closed_windows(&mut self) {
        let mut closed_windows: Vec<usize> = vec![];
        for (window_id, window) in &self.window_map {
            if window.closed {
                closed_windows.push(window_id.clone());
            }
        }
        for window_id in closed_windows {
            self.remove_window(window_id);
        }
    }

    pub fn find_window_by_id(&mut self, window_id: usize) -> Option<&mut Window> {
        self.window_map.get_mut(&window_id)
    }
    pub fn set_top_window(&mut self, window_id: usize) {
        let index = match self.window_order.iter().position(|&x| x == window_id) {
            Some(index) => index,
            None => panic!(),
        };
        self.window_order.remove(index);
        self.window_order.push(window_id);
    }
    pub fn get_top_window_id(&self) -> usize {
        self.window_order.last().unwrap_or(&0).clone()
    }
    // if matches multiple, the toppest should be returned
    // 0 for no match
    // return value: on_titlebar, window_id
    // position is global
    pub fn find_desktop_element_by_position(&mut self, position: Point) -> DesktopElements {
        fn point_in_rect(p: Point, position: Point, size: Size) -> bool {
            p.x >= position.x
                && p.y >= position.y
                && p.x <= position.x + size.width as i32
                && p.y <= position.y + size.height as i32
        }
        fn get_size_from_bound(start: Point, end: Point) -> Size {
            Size::new((end.x - start.x) as u32, (end.y - start.y) as u32)
        }
        // on taskbar
        {
            let mut tab_position = Point::new(0, (VIRTGPU_YRES - TASKBAR_HEIGHT) as i32);
            let tab_size = Size::new(VIRTGPU_XRES, TASKBAR_HEIGHT);
            for window_id in self.window_order.iter() {
                if point_in_rect(position, tab_position, tab_size) {
                    return DesktopElements::Taskbar(window_id.clone());
                }
                tab_position += tab_size.x_axis();
            }
        }

        for window_id in self.window_order.iter().rev() {
            let window = self.window_map.get(window_id).unwrap();
            if window.mined {
                continue;
            }
            let window_position = window.get_position();
            let window_size = window.get_size();
            // on title bar
            if point_in_rect(position, window_position, window.get_titlebar_size()) {
                return DesktopElements::Titlebar(window_id.clone());
            }
            // on menubar
            if point_in_rect(
                position,
                window.get_menubar_position(),
                window.get_menubar_size(),
            ) {
                return DesktopElements::Menubar(window_id.clone());
            }
            // on menubar subitem
            if let Some((submenu_position, submenu_size)) = window.menubar.get_submenu_area() {
                if point_in_rect(
                    position,
                    window.get_menubar_position()
                        + window.get_menubar_size().y_axis()
                        + submenu_position,
                    submenu_size,
                ) {
                    return DesktopElements::Submenu(window_id.clone());
                }
            }

            // on frame
            let frame_position = window_position
                + window.get_titlebar_size().y_axis()
                + window.get_menubar_size().y_axis();
            if point_in_rect(
                position,
                frame_position,
                get_size_from_bound(frame_position, window_position + window_size),
            ) {
                return DesktopElements::WindowFrame(window_id.clone());
            }
        }
        // on desktop background
        DesktopElements::WindowFrame(0)
    }
    pub fn get_window_position(&self, window_id: usize) -> Point {
        let window = self.window_map.get(&window_id).unwrap();
        window.get_position()
    }
    pub fn draw_taskbar(&self, target: &mut Display) {
        let mut tab_position = Point::new(0, (VIRTGPU_YRES - TASKBAR_HEIGHT) as i32);
        let mut tab_size = Size::new(VIRTGPU_XRES, TASKBAR_HEIGHT);
        Rectangle::new(tab_position, tab_size)
            .into_styled(
                PrimitiveStyleBuilder::new()
                    .fill_color(Rgb888::CSS_GRAY)
                    .build(),
            )
            .draw(target)
            .unwrap();

        if self.window_order.len() > 0 {
            let tab_width = VIRTGPU_XRES / self.window_order.len() as u32;
            tab_size = Size::new(tab_width, TASKBAR_HEIGHT);
            let tab_style = PrimitiveStyleBuilder::new()
                .fill_color(Rgb888::CSS_GRAY)
                .build();
            let focus_tab_style = PrimitiveStyleBuilder::new()
                .fill_color(Rgb888::CSS_CORNFLOWER_BLUE)
                .build();
            for (window_id, window) in &self.window_map {
                if window_id == self.window_order.last().unwrap_or(&0) {
                    Rectangle::new(tab_position, tab_size)
                        .into_styled(focus_tab_style)
                        .draw(target)
                        .unwrap();
                } else {
                    Rectangle::new(tab_position, tab_size)
                        .into_styled(tab_style)
                        .draw(target)
                        .unwrap();
                }
                let title = window.get_title();
                let style = MonoTextStyle::new(&FONT_6X12, Rgb888::BLACK);
                let font_offset = Point::new(1, 10);
                Text::with_alignment(
                    title.as_str(),
                    tab_position + font_offset,
                    style,
                    Alignment::Left,
                )
                .draw(target)
                .unwrap();

                tab_position += tab_size.x_axis();
            }
        }
    }
    pub fn draw(&self, target: &mut Display) {
        // draw desktop
        Rectangle::new(Point::zero(), Size::new(VIRTGPU_XRES, VIRTGPU_YRES))
            .into_styled(
                PrimitiveStyleBuilder::new()
                    .fill_color(Rgb888::CSS_CYAN)
                    .build(),
            )
            .draw(target)
            .unwrap();

        // draw windows in order
        let top_window_id = self.window_order.last().unwrap_or(&0usize);
        for window_id in &self.window_order {
            let window = self.window_map.get(window_id).unwrap();
            if window.mined {
                continue;
            }
            window.draw(window_id == top_window_id, target);
        }
        // for w in self.window_map.values() {
        //     w.draw(target);
        // }
        self.draw_taskbar(target);
        // draw cursor
        self.cursor.draw(target);
    }

    pub fn process_raw_events(&mut self) {
        while let Some(event) = event_get() {
            let input = event.decode().unwrap();
            // mouse event click,drag; key event
            match input {
                DecodeType::Key(key, keytype) => {
                    match key {
                        Key::MouseLeft => {
                            match keytype {
                                KeyType::Press => {
                                    self.cursor.moved = false;
                                    let element =
                                        self.find_desktop_element_by_position(self.cursor.position);
                                    let window_id: usize = element.clone().try_into().unwrap();
                                    let position = if window_id == 0 {
                                        Point::zero()
                                    } else {
                                        self.get_window_position(window_id)
                                    };
                                    let relative_position = self.cursor.position - position;
                                    println!("press on:{:?}", element);
                                    self.cursor.press_on = Some(element.clone());
                                    self.pending_events.push_back((
                                        element,
                                        Event::mouse_press(relative_position),
                                    ));
                                }
                                KeyType::Release => {
                                    if let Some(press_on) = self.cursor.press_on.take() {
                                        let window_id: usize = press_on.clone().try_into().unwrap();
                                        let position = if window_id == 0 {
                                            Point::zero()
                                        } else {
                                            self.get_window_position(window_id)
                                        };
                                        let relative_position = self.cursor.position - position;
                                        self.pending_events.push_back((
                                            press_on.clone(),
                                            Event::mouse_release(relative_position),
                                        ));

                                        if !self.cursor.moved {
                                            // click event on window frame
                                            self.pending_events.push_back((
                                                press_on,
                                                Event::mouse_click(relative_position),
                                            ));
                                        }
                                    }
                                }
                            }
                        }
                        _ => {
                            match keytype {
                                // keyboard key down
                                KeyType::Press => {
                                    let key_code = key as u32;
                                    if key_code <= 58 {
                                        self.pending_events.push_back((
                                            DesktopElements::WindowFrame(self.get_top_window_id()),
                                            Event::key_down(key_code),
                                        ));
                                    } else {
                                    }
                                }
                                KeyType::Release => {}
                            }
                        }
                    }
                }
                // move mouse
                DecodeType::Mouse(mouse_event) => {
                    let old_position = self.cursor.position;
                    self.cursor.move_cursor(mouse_event);
                    let shift = self.cursor.position - old_position;
                    if shift != Point::zero() {
                        self.cursor.moved = true;
                    }
                    // TODO scroll event
                    // drag event
                    if let Some(press_on) = &self.cursor.press_on {
                        self.pending_events
                            .push_back((press_on.clone(), Event::mouse_drag(shift)));
                    } else {
                    }
                }
            }
        }
    }
    // pub fn move_window_relative(&mut self, window_id: usize, shift: Point) {
    //     let window = self.window_map.get_mut(&window_id).unwrap();
    //     window.move_relative(shift);
    // }
}
const FRAME_TIME: usize = 1000 / 30;

impl DrawTarget for Display {
    type Color = Rgb888;

    type Error = core::convert::Infallible;

    fn draw_iter<I>(&mut self, pixels: I) -> Result<(), Self::Error>
    where
        I: IntoIterator<Item = embedded_graphics::Pixel<Self::Color>>,
    {
        pixels.into_iter().for_each(|px| {
            if px.0.x >= 0
                && px.0.x < VIRTGPU_XRES as i32
                && px.0.y >= 0
                && px.0.y < VIRTGPU_YRES as i32
            {
                let idx = (px.0.y * VIRTGPU_XRES as i32 + px.0.x) as usize * 4;
                if idx + 2 >= self.fb.len() {
                    return;
                }
                self.fb[idx] = px.1.b();
                self.fb[idx + 1] = px.1.g();
                self.fb[idx + 2] = px.1.r();
            }
        });
        Ok(())
    }
}

const SERVER_NAME: &str = "server\0";
pub struct Connection {
    name: String,
    request_receiver: RequestReceiver,
    event_sender: EventSender,
}
lazy_static! {
    static ref CONNECTION_MAP: Mutex<BTreeMap<usize, Connection>> = Mutex::new(BTreeMap::new());
}

pub fn on_request(window_id: usize, request: Request) -> Option<Event> {
    println!("window:{:?} get request:{:?}", window_id, request);
    if window_id > 0 {
        let mut window_manager = WINDOW_MANAGER.lock();
        let window = window_manager.find_window_by_id(window_id);
        // request to exited window
        if window.is_none() {
            return None;
        }
    }
    match request.request_type {
        libd::lib_request::RequestType::NewWindow => {
            assert!(window_id == 0);
            let args = request.args;
            let title: String = args[0].clone().try_into().unwrap();
            let have_menubar: bool = args[1].clone().try_into().unwrap();
            let new_window_id = allocate_window_id();
            let client_name = format!("CLIENT_{:0>3}\0", new_window_id);
            let fd = listen(client_name.as_str()) as usize;
            let connection = Connection {
                name: client_name.to_string(),
                request_receiver: RequestReceiver::new(fd),
                event_sender: EventSender::new(fd),
            };
            let mut connection_map = CONNECTION_MAP.lock();
            connection_map.insert(new_window_id, connection);
            let mut window_manager = WINDOW_MANAGER.lock();
            let window = Window::new(
                Point::new(30, 30),
                DEFAULT_WINDOW_SIZE,
                title,
                !have_menubar,
            );
            let window_frame_size = window.get_framesize();
            window_manager.add_window(new_window_id, window);
            Some(Event::new_window(new_window_id as u32, window_frame_size))
        }
        libd::lib_request::RequestType::NewFrame => {
            let mut window_manager = WINDOW_MANAGER.lock();
            let window = window_manager.find_window_by_id(window_id).unwrap();
            println!("{:?},clear elements", window_id);
            window.flush_elements();
            None
        }
        libd::lib_request::RequestType::DrawLine => {
            let args = request.args;
            let start: Point = args[0].clone().try_into().unwrap();
            let end: Point = args[1].clone().try_into().unwrap();
            let stoke_width: u32 = args[2].clone().try_into().unwrap();
            let stoke_color: Rgb888 = args[3].clone().try_into().unwrap();
            let mut window_manager = WINDOW_MANAGER.lock();
            let window = window_manager.find_window_by_id(window_id).unwrap();
            let line = DrawElementLine {
                start,
                end,
                stoke_width,
                stoke_color,
            };
            window.add_element(Box::new(line));
            None
        }
        libd::lib_request::RequestType::DrawRect => {
            let args = request.args;
            let start: Point = args[0].clone().try_into().unwrap();
            let size: Size = args[1].clone().try_into().unwrap();
            let stoke_width: u32 = args[2].clone().try_into().unwrap();
            let stoke_color: Rgb888 = args[3].clone().try_into().unwrap();
            let fill_color: Rgb888 = args[4].clone().try_into().unwrap();
            let mut window_manager = WINDOW_MANAGER.lock();
            let window = window_manager.find_window_by_id(window_id).unwrap();
            let rect = DrawElementRect {
                start,
                size,
                stoke_width,
                stoke_color,
                fill_color,
            };
            window.add_element(Box::new(rect));
            None
        }
        libd::lib_request::RequestType::DrawText => {
            let args = request.args;
            let text: String = args[0].clone().try_into().unwrap();
            let position: Point = args[1].clone().try_into().unwrap();
            let centered: bool = args[2].clone().try_into().unwrap();
            let color: Rgb888 = args[3].clone().try_into().unwrap();
            let mut window_manager = WINDOW_MANAGER.lock();
            let window = window_manager.find_window_by_id(window_id).unwrap();
            let text_element = DrawElementText {
                text,
                position,
                centered,
                color,
            };
            window.add_element(Box::new(text_element));
            None
        }
        libd::lib_request::RequestType::AddMenuItem => {
            let args = request.args;
            let name: String = args[0].clone().try_into().unwrap();
            let mut window_manager = WINDOW_MANAGER.lock();
            let window = window_manager.find_window_by_id(window_id).unwrap();
            window.add_menu_item(name);
            None
        }
        libd::lib_request::RequestType::AddSubMenuItem => {
            let args = request.args;
            let main_item: u32 = args[0].clone().try_into().unwrap();
            let name: String = args[1].clone().try_into().unwrap();
            let mut window_manager = WINDOW_MANAGER.lock();
            let window = window_manager.find_window_by_id(window_id).unwrap();
            window.add_sub_menu_item(main_item, name);
            None
        }
        libd::lib_request::RequestType::PopupRequest => {
            let mut window_manager = WINDOW_MANAGER.lock();
            window_manager.popup_requester = Some(window_id);
            let args = request.args;
            let exec_name: String = args[0].clone().try_into().unwrap();

            let pid = fork();
            if pid == 0 {
                // exit(0);
                execve(
                    &exec_name,
                    &[core::ptr::null::<u8>()],
                    &[core::ptr::null::<u8>()],
                );
            }
            None
        }
        libd::lib_request::RequestType::PopupResponse => {
            let args = request.args;
            let text: String = args[0].clone().try_into().unwrap();
            println!("window_manager popup:{:?}", text);
            Some(Event::popup_response(text))
        }
        libd::lib_request::RequestType::CloseWindow => {
            let mut window_manager = WINDOW_MANAGER.lock();
            let window = window_manager.find_window_by_id(window_id).unwrap();
            window.closed = true;
            None
        }
        libd::lib_request::RequestType::Shutdown => Some(Event::shutdown()),
    }
}
lazy_static! {
    static ref WINDOW_MANAGER: Mutex<WindowManager> = Mutex::new(WindowManager::new());
}
static WINDOW_ID_ALLOCATOR: AtomicUsize = AtomicUsize::new(2);
pub fn allocate_window_id() -> usize {
    WINDOW_ID_ALLOCATOR.fetch_add(1, core::sync::atomic::Ordering::Relaxed)
}

#[no_mangle]
pub fn main() -> i32 {
    {
        let fd = open("/\0", OpenFlags::O_RDONLY);
        if fd > 0 {
            let mut buf = [0u8; 512];
            let vec_string = getdents(fd as usize, buf.as_mut_slice());
            println!("vec:{:?}", vec_string);
        }
    }
    let mut disp = Display::new(Size::new(VIRTGPU_XRES, VIRTGPU_YRES));
    let fd = listen(SERVER_NAME) as usize;
    let mut server_connection = Connection {
        name: SERVER_NAME.to_string(),
        request_receiver: RequestReceiver::new(fd),
        event_sender: EventSender::new(fd),
    };
    println!("server start");
    let pid = fork();
    if pid == 0 {
        execve(
            "shell\0",
            &[core::ptr::null::<u8>()],
            &[core::ptr::null::<u8>()],
        );
    }

    println!("server fork done");

    let mut last_frame_time = get_time() as usize;
    let mut shutdown: bool = false;
    loop {
        if let Some(request) = server_connection.request_receiver.receive() {
            match request.request_type {
                RequestType::NewWindow => {
                    let event = on_request(0, request).unwrap();
                    server_connection.event_sender.send(event);
                    server_connection.event_sender.flush();
                }
                _ => panic!("not a new window request"),
            }
        }
        let mut popup_response: Option<Event> = None;
        let mut connection_map = CONNECTION_MAP.lock();
        for (window_id, connection) in connection_map.iter_mut() {
            while let Some(request) = connection.request_receiver.receive() {
                if let Some(event) = on_request(window_id.clone(), request) {
                    match event.event_type {
                        EventType::PopupReponse => {
                            popup_response = Some(event);
                        }
                        EventType::Shutdown => {
                            shutdown = true;
                        }
                        _ => {
                            connection.event_sender.send(event);
                        }
                    }
                }
            }
        }
        if let Some(event) = popup_response.take() {
            let window_manager = WINDOW_MANAGER.lock();
            let window_id = window_manager.popup_requester.unwrap();
            let connection = connection_map.get_mut(&window_id).unwrap();
            connection.event_sender.send(event);
        }
        drop(connection_map);
        {
            let mut window_manager = WINDOW_MANAGER.lock();
            window_manager.process_raw_events();
            while let Some((target, event)) = window_manager.pending_events.pop_front() {
                let window_id: usize = target.clone().try_into().unwrap();
                // TODO desktop event
                if window_id > 0 {
                    println!("{:?},{:?}", target, event);
                    window_manager.set_top_window(window_id);
                    let window = window_manager.find_window_by_id(window_id).unwrap();
                    if let Some(event) = window.on_event(target, event) {
                        let mut connection_map = CONNECTION_MAP.lock();
                        let connection = connection_map.get_mut(&window_id).unwrap();
                        connection.event_sender.send(event);
                    }
                }
            }
        }

        let current_time = get_time() as usize;
        if current_time - last_frame_time >= FRAME_TIME {
            last_frame_time = current_time;
            let mut window_manager = WINDOW_MANAGER.lock();
            window_manager.remove_closed_windows();
            window_manager.draw(&mut disp);
            disp.flush();
        }
        if shutdown {
            let mut connection_map = CONNECTION_MAP.lock();
            for (_, connection) in connection_map.iter_mut() {
                let event = Event::shutdown();
                connection.event_sender.send(event);
            }
            break;
        }
        {
            let mut connection_map = CONNECTION_MAP.lock();
            for (_, connection) in connection_map.iter_mut() {
                connection.event_sender.flush();
            }
        }
    }
    println!("SHUTDOWN");
    0
}
