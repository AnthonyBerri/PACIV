if (variable_global_exists("in_pause_menu") && global.in_pause_menu) {
	exit;
}
if (variable_global_exists("game_over") && global.game_over) {
	exit;
}

anim_timer += 1;

if (current_tip == undefined) {
	exit;
}

if (!closing) {
	slide_t = min(1, slide_t + 0.08);
	var _total_len = string_length(current_tip.text);

	// Velocidade de digitacao confortavel e sem pulo durante a escrita
	if (char_count < _total_len) {
		char_count = min(_total_len, char_count + 0.75);
	} else {
		read_timer = min(read_min, read_timer + 1);
	}

	// So permite avancar quando o texto terminou E a trava de leitura de 2s concluiu
	var _read_unlocked = (char_count >= _total_len && read_timer >= read_min);

	if (_read_unlocked) {
		if (current_tip.require_button) {
			var _mx = device_mouse_x_to_gui(0);
			var _my = device_mouse_y_to_gui(0);
			var _btn_click = mouse_check_button_pressed(mb_left) && (_mx >= 1270 && _mx <= 1525 && _my >= 175 && _my <= 228);

			if (keyboard_check_pressed(vk_tab) || _btn_click) {
				closing = true;
			}
		} else {
			// Passo pratico: so avanca quando o jogador cumprir a tarefa pedida pelo mascote
			if (TutorialIsStepTaskDone()) {
				post_task_delay += 1;
				if (post_task_delay >= 35) {
					closing = true;
				}
			}
		}
	}
} else {
	slide_t = max(0, slide_t - 0.12);
	if (slide_t <= 0) {
		var _was_modal = current_tip.is_modal;
		current_tip = undefined;

		if (_was_modal) {
			global.tutorial_modal_pause = false;
			if (!global.week_pending_reward && !global.game_over) {
				global.game_paused = false;
			}
		} else if (global.tutorial_step < TUT_STEP.DONE) {
			TutorialSetStep(global.tutorial_step + 1);
		}
	}
}
