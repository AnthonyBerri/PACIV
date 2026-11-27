// Fechar com ESC
if (keyboard_check_pressed(vk_escape)) {
	PlaySFX(global.snd_click, 0.9);
	global.game_paused = prev_paused;
	global.in_pause_menu = false;
	instance_destroy();
	exit;
}

if (keyboard_check_pressed(ord("W")) || keyboard_check_pressed(vk_up)) {
	selected_option = (selected_option + 5) % 6;
	PlaySFX(global.snd_click, 1.1);
}
if (keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_down)) {
	selected_option = (selected_option + 1) % 6;
	PlaySFX(global.snd_click, 1.1);
}

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _click = mouse_check_button_pressed(mb_left);
var _activate = keyboard_check_pressed(vk_enter) || keyboard_check_pressed(vk_space);

for (var i = 0; i < 6; i++) {
	var _by = 225 + (i * 80);
	if (_mx >= 520 && _mx <= 1080 && _my >= _by && _my <= _by + 62) {
		selected_option = i;
		if (_click) _activate = true;
	}
}

// Ajuste de volume com A/D ou Setas Esquerda/Direita
var _delta = 0;
if (keyboard_check_pressed(ord("A")) || keyboard_check_pressed(vk_left)) _delta = -0.1;
if (keyboard_check_pressed(ord("D")) || keyboard_check_pressed(vk_right)) _delta = 0.1;

if (_delta != 0) {
	if (selected_option == 2) {
		global.sfx_volume = clamp(global.sfx_volume + _delta, 0, 1);
		PlaySFX(global.snd_click, 1.0);
	} else if (selected_option == 3) {
		global.bgm_volume = clamp(global.bgm_volume + _delta, 0, 1);
		UpdateBGMVolume();
	}
}

if (_activate) {
	switch (selected_option) {
		case 0: // CONTINUAR
			PlaySFX(global.snd_click, 0.9);
			global.game_paused = prev_paused;
			global.in_pause_menu = false;
			instance_destroy();
			break;
		case 1: // TUTORIAL
			global.tutorial_enabled = !global.tutorial_enabled;
			PlaySFX(global.snd_click, 1.0);
			break;
		case 2: // VOLUME SFX (cicla +10% ao clicar)
			global.sfx_volume = (global.sfx_volume >= 0.95) ? 0 : min(1, global.sfx_volume + 0.1);
			PlaySFX(global.snd_click, 1.0);
			break;
		case 3: // VOLUME MUSICA (cicla +10% ao clicar)
			global.bgm_volume = (global.bgm_volume >= 0.95) ? 0 : min(1, global.bgm_volume + 0.1);
			UpdateBGMVolume();
			PlaySFX(global.snd_click, 1.0);
			break;
		case 4: // REINICIAR
			PlaySFX(global.snd_click, 1.0);
			global.in_pause_menu = false;
			room_restart();
			break;
		case 5: // MENU PRINCIPAL
			PlaySFX(global.snd_click, 0.9);
			global.in_pause_menu = false;
			room_goto(RoomMenu);
			break;
	}
}
