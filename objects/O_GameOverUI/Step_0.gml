var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

var _restart_hover = (_mx >= 350 && _mx <= 775 && _my >= 560 && _my <= 660);
var _menu_hover = (_mx >= 825 && _mx <= 1250 && _my >= 560 && _my <= 660);

if (keyboard_check_pressed(vk_enter) || (_restart_hover && mouse_check_button_pressed(mb_left))) {
	room_restart();
}

if (keyboard_check_pressed(vk_escape) || (_menu_hover && mouse_check_button_pressed(mb_left))) {
	room_goto(RoomMenu);
}
