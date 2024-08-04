#![no_std]
#![no_main]

#[macro_use]
extern crate alloc;

use alloc::{
    borrow::ToOwned,
    boxed::Box,
    collections::{BTreeMap, VecDeque},
    string::{String, ToString},
    vec::{self, Vec},
};
use core::{
    alloc::Layout, any::Any, borrow::Borrow, cell::RefCell, cmp::max, convert::TryInto,
    panic::PanicInfo, str,
};

use embedded_graphics::{pixelcolor::Rgb888, prelude::*};
use lazy_static::lazy_static;
use libd::{
    lib_client::Client,
    lib_event::{Event, EventArgType, EventReceiver, EventType},
    lib_request::{self, Request, RequestSender},
    lib_widget::{
        LayoutDirection, State, Widget, WidgetBox, WidgetButton, WidgetFileSelect, WidgetInputArea,
        WidgetPaint, WidgetTextBox,
    },
    syscall::exit,
};
use serde_derive::{Deserialize, Serialize};
use spin::Mutex;

// o--> x
// |
// |
// v
//
// y
#[derive(Serialize, Deserialize)]
struct test_struct {
    a: u32,
    b: u32,
}
#[no_mangle]
pub fn main() -> i32 {
    let mut client = Client::init("Paint".to_string(), true);
    let mut widget_paint = WidgetPaint::new(Size::new(200, 200));
    client.add_menu_item("File".to_string());
    client.add_sub_menu_item(0, "Open".to_string()); // id 0
    client.add_sub_menu_item(0, "Save".to_string()); // id 1
    client.add_menu_item("Edit".to_string());
    client.add_sub_menu_item(1, "Undo".to_string()); // id 2
    client.add_sub_menu_item(1, "Clear".to_string()); // id 3
    client.add_menu_item("Tool".to_string());
    client.add_sub_menu_item(2, "Move".to_string()); // id 4
    client.add_sub_menu_item(2, "Rect".to_string()); // id 5
    client.add_sub_menu_item(2, "Line".to_string()); // id 6
    client.add_sub_menu_item(2, "Text".to_string()); // id 7
    client.register_menu_handler(
        0,
        |pending_requests: &mut VecDeque<Request>,
         popup_request: &mut Option<String>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            let request = Request::popupp_request("FILE_SELECT\0".to_string());
            *popup_request = Some("open_file".to_string());
            pending_requests.push_back(request);
        },
    );

    client.register_menu_handler(
        1,
        |pending_requests: &mut VecDeque<Request>,
         popup_request: &mut Option<String>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            let request = Request::popupp_request("FILE_SELECT\0".to_string());
            *popup_request = Some("save_file".to_string());
            pending_requests.push_back(request);
        },
    );

    client.register_menu_handler(
        2,
        |pending_requests: &mut VecDeque<Request>,
         popup_request: &mut Option<String>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            pending_actions.push_back("undo".to_string());
        },
    );

    client.register_menu_handler(
        3,
        |pending_requests: &mut VecDeque<Request>,
         popup_request: &mut Option<String>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            pending_actions.push_back("clear".to_string());
        },
    );

    client.register_menu_handler(
        4,
        |pending_requests: &mut VecDeque<Request>,
         popup_request: &mut Option<String>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            state.data.insert("tool".to_string(), "Move".to_string());
            pending_actions.push_back("update_tool".to_string());
        },
    );
    client.register_menu_handler(
        5,
        |pending_requests: &mut VecDeque<Request>,
         popup_request: &mut Option<String>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            state.data.insert("tool".to_string(), "Rect".to_string());
            pending_actions.push_back("update_tool".to_string());
        },
    );
    client.register_menu_handler(
        6,
        |pending_requests: &mut VecDeque<Request>,
         popup_request: &mut Option<String>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            state.data.insert("tool".to_string(), "Line".to_string());
            pending_actions.push_back("update_tool".to_string());
        },
    );
    client.register_menu_handler(
        7,
        |pending_requests: &mut VecDeque<Request>,
         popup_request: &mut Option<String>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            state.data.insert("tool".to_string(), "Text".to_string());
            pending_actions.push_back("update_tool".to_string());
        },
    );
    client.register_popup_handler(
        "open_file".to_string(),
        |popup_result: String,
         pending_requests: &mut VecDeque<Request>,
         popup_request: &mut Option<String>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            if state.data.get("file_name").is_none() {
                state.data.insert("file_name".to_string(), String::new());
            }
            let data = state.data.get_mut("file_name").unwrap();
            data.clear();
            data.push_str(&popup_result);
            pending_actions.push_back("open_file".to_string());
        },
    );
    client.register_popup_handler(
        "save_file".to_string(),
        |popup_result: String,
         pending_requests: &mut VecDeque<Request>,
         popup_request: &mut Option<String>,
         pending_actions: &mut VecDeque<String>,
         state: &mut State| {
            if state.data.get("file_name").is_none() {
                state.data.insert("file_name".to_string(), String::new());
            }
            let data = state.data.get_mut("file_name").unwrap();
            data.clear();
            data.push_str(&popup_result);
            pending_actions.push_back("save_file".to_string());
        },
    );

    widget_paint.register_action(
        "undo".to_string(),
        |widget: &mut WidgetPaint, state: &mut State| {
            widget.undo();
        },
    );
    widget_paint.register_action(
        "clear".to_string(),
        |widget: &mut WidgetPaint, state: &mut State| {
            widget.clear();
        },
    );
    widget_paint.register_action(
        "update_tool".to_string(),
        |widget: &mut WidgetPaint, state: &mut State| {
            if let Some(new_tool) = state.data.get("tool") {
                widget.update_tool(new_tool);
            }
        },
    );
    widget_paint.register_action(
        "save_file".to_string(),
        |widget: &mut WidgetPaint, state: &mut State| {
            if let Some(file_name) = state.data.get("file_name") {
                widget.save_file(file_name.to_string());
            }
        },
    );
    widget_paint.register_action(
        "open_file".to_string(),
        |widget: &mut WidgetPaint, state: &mut State| {
            if let Some(file_name) = state.data.get("file_name") {
                widget.open_file(file_name.to_string());
            }
        },
    );

    let widget_paint_id = client.attach_root_widget(Box::new(widget_paint));
    client.register_action("undo".to_string(), widget_paint_id);
    client.register_action("clear".to_string(), widget_paint_id);
    client.register_action("update_tool".to_string(), widget_paint_id);
    client.register_action("save_file".to_string(), widget_paint_id);
    client.register_action("open_file".to_string(), widget_paint_id);
    loop {
        if client.closed {
            exit(0);
        }
        if client.need_update {
            client.draw();
        }
        client.on_event();
        client.on_action();
        client.flush();
    }
    0
}
