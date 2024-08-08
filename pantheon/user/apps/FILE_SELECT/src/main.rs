#![no_std]
#![no_main]

#[macro_use]
extern crate alloc;

use alloc::{
    boxed::Box,
    collections::{BTreeMap, VecDeque},
    string::{String, ToString},
    vec::{self, Vec},
};
use core::{
    alloc::Layout, any::Any, borrow::Borrow, cell::RefCell, cmp::max, convert::TryInto, str,
};

use embedded_graphics::{pixelcolor::Rgb888, prelude::*};
use lazy_static::lazy_static;
use libd::{
    lib_client::Client,
    lib_event::{Event, EventArgType, EventReceiver, EventType},
    lib_request::{self, Request, RequestSender},
    lib_widget::{
        LayoutDirection, State, Widget, WidgetBox, WidgetButton, WidgetFileSelect, WidgetInputArea,
    },
    syscall::exit,
};
use spin::Mutex;
// o--> x
// |
// |
// v
//
// y
#[no_mangle]
pub fn main() -> i32 {
    let mut client = Client::init("Popup".to_string(), false);
    let mut main_box = WidgetBox::new(LayoutDirection::Vertical, None);
    let mut widget_fileselect = WidgetFileSelect::new();
    widget_fileselect.set_margin(4);
    let func = |widget_fileselect: &mut WidgetFileSelect,
                _: Event,
                _: &mut VecDeque<Request>,
                pending_actions: &mut VecDeque<String>,
                state: &mut State| {
        if let Some(index) = widget_fileselect.select_on {
            state.data.insert(
                "file_select".to_string(),
                widget_fileselect.file_list[index].clone(),
            );
            pending_actions.push_back("file_select".to_string());
        }
    };
    widget_fileselect.register_event_handler(EventType::MouseClick, func);

    let file_name_bar = WidgetBox::new(LayoutDirection::Horizontal, Some(24));
    let mut file_name_input_area = WidgetInputArea::new(true);
    file_name_input_area.set_margin(4);
    let func_update_text = |widget: &mut WidgetInputArea, state: &mut State| {
        if let Some(file_select) = state.data.get("file_select") {
            widget.data.clear();
            widget.data.push(file_select.clone());
            state
                .data
                .insert("file_name".to_string(), file_select.clone());
        }
    };
    file_name_input_area.register_action("file_select".to_string(), func_update_text);
    file_name_input_area.register_event_handler(
        EventType::KeyDown,
        |widget: &mut WidgetInputArea, _, _, _, state: &mut State| {
            let string = widget.data[0].clone();
            state.data.insert("file_name".to_string(), string);
        },
    );

    let mut ok_button = WidgetButton::new("Ok".to_string());
    ok_button.set_margin(4);
    let mut cancel_button = WidgetButton::new("Cancel".to_string());
    cancel_button.set_margin(4);
    let button_ok = |event: Event,
                     pending_requests: &mut VecDeque<Request>,
                     pending_actions: &mut VecDeque<String>,
                     client_state: &mut State| {
        if let Some(file_name) = client_state.data.get(&"file_name".to_string()).cloned() {
            let request = Request::popupp_response(file_name);
            pending_requests.push_back(request);
            let request = Request::close_window();
            pending_requests.push_back(request);
        };
    };
    let button_cancel = |event: Event,
                         pending_requests: &mut VecDeque<Request>,
                         pending_actions: &mut VecDeque<String>,
                         client_state: &mut State| {
        let request = Request::close_window();
        pending_requests.push_back(request);
    };
    ok_button.register_handler(button_ok);
    cancel_button.register_handler(button_cancel);

    let main_box_id = client.attach_root_widget(Box::new(main_box));
    client.add_child_widget(main_box_id, Box::new(widget_fileselect));
    let file_name_bar_id = client.add_child_widget(main_box_id, Box::new(file_name_bar));
    let input_area_id = client.add_child_widget(file_name_bar_id, Box::new(file_name_input_area));
    client.register_action("file_select".to_string(), input_area_id);
    client.add_child_widget(file_name_bar_id, Box::new(ok_button));
    client.add_child_widget(file_name_bar_id, Box::new(cancel_button));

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
