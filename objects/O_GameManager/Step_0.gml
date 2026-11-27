if (keyboard_check_pressed(vk_f3)) {
	global.debug_overlay = !global.debug_overlay;
}

if (global.game_over || global.week_pending_reward || global.in_pause_menu) {
	exit;
}

// Abrir Menu de Pausa real com ESC
if (keyboard_check_pressed(vk_escape)) {
	instance_create_layer(0, 0, "Instances", O_PauseMenu);
	exit;
}

// Se uma dica modal do tutorial estiver pausando o jogo, aguarda ela fechar
if (variable_global_exists("tutorial_modal_pause") && global.tutorial_modal_pause) {
	exit;
}

// Atalho de Pausa com Espaco
if (keyboard_check_pressed(vk_space)) {
	global.game_paused = !global.game_paused;
	PlaySFX(global.snd_click, 1.0);
}

// Cliques nos botoes de velocidade e menu de pausa no HUD superior (1600x900 -> y: 10..65)
if (mouse_check_button_pressed(mb_left)) {
	var _mx = device_mouse_x_to_gui(0);
	var _my = device_mouse_y_to_gui(0);
	if (_my >= 10 && _my <= 65) {
		if (_mx >= 630 && _mx <= 720) {
			global.game_paused = !global.game_paused;
			PlaySFX(global.snd_click, 1.0);
		} else if (_mx >= 735 && _mx <= 825) {
			global.game_paused = false;
			global.game_speed = 1;
			PlaySFX(global.snd_click, 1.0);
		} else if (_mx >= 840 && _mx <= 930) {
			global.game_paused = false;
			global.game_speed = 2;
			PlaySFX(global.snd_click, 1.1);
		} else if (_mx >= 950 && _mx <= 1015) {
			instance_create_layer(0, 0, "Instances", O_PauseMenu);
			exit;
		}
	}
}

TimeUpdate(delta_time / 1000000);
