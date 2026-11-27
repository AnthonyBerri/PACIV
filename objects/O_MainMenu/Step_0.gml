anim_timer += 1;

if (keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up)) {
	selected_option = (selected_option + 3) % 4;
	PlaySFX(global.snd_click, 1.1);
}
if (keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_down)) {
	selected_option = (selected_option + 1) % 4;
	PlaySFX(global.snd_click, 1.1);
}

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _activate = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);

for (var i = 0; i < 4; i++) {
	var _by = 435 + (i * 88);
	if (_mx >= 520 && _mx <= 1080 && _my >= _by && _my <= _by + 68) {
		selected_option = i;
		if (mouse_check_button_pressed(mb_left)) {
			_activate = true;
		}
	}
}

if (_activate) {
	PlaySFX(global.snd_click, 1.0);
	switch (selected_option) {
		case 0:
			if (global.tutorial_enabled) {
				global.tutorial_reset_requested = true;
			}
			room_goto(Room1);
			break;
		case 1:
			global.difficulty = (global.difficulty + 1) % 3;
			break;
		case 2:
			global.tutorial_enabled = !global.tutorial_enabled;
			break;
		case 3:
			game_end();
			break;
	}
}
