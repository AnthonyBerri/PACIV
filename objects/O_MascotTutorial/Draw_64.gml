if (current_tip == undefined || slide_t <= 0) {
	exit;
}
if (variable_global_exists("in_pause_menu") && global.in_pause_menu) {
	exit;
}
if (variable_global_exists("game_over") && global.game_over) {
	exit;
}

// Painel em alta resolucao (1600x900) abaixo da barra superior
var _y_off = (1 - slide_t) * -190;
var _bx1 = 60;
var _by1 = 82 + _y_off;
var _bx2 = 1540;
var _by2 = 238 + _y_off;

var _bg = make_color_rgb(22, 28, 46);
var _bd = make_color_rgb(255, 205, 55);
draw_set_alpha(0.94);
draw_rectangle_color(_bx1, _by1, _bx2, _by2, _bg, _bg, _bg, _bg, false);
draw_set_alpha(1);
draw_rectangle_color(_bx1, _by1, _bx2, _by2, _bd, _bd, _bd, _bd, true);

// Moldura e Sprite Animado do Mascote (S_Mascot) em escala 6.5x
var _total_len = string_length(current_tip.text);
var _talking = (char_count < _total_len);
var _frame = floor(anim_timer / 8) % sprite_get_number(S_Mascot);
var _bounce = _talking ? (sin(anim_timer * 0.45) * 7) : (sin(anim_timer * 0.12) * 3);
var _sx = _talking ? (6.5 + sin(anim_timer * 0.45) * 0.45) : 6.5;
var _sy = _talking ? (6.5 - sin(anim_timer * 0.45) * 0.45) : 6.5;

draw_rectangle_color(_bx1 + 14, _by1 + 14, _bx1 + 142, _by2 - 14, make_color_rgb(38, 46, 72), make_color_rgb(38, 46, 72), make_color_rgb(38, 46, 72), make_color_rgb(38, 46, 72), false);
draw_rectangle_color(_bx1 + 14, _by1 + 14, _bx1 + 142, _by2 - 14, c_gray, c_gray, c_gray, c_gray, true);
draw_sprite_ext(S_Mascot, _frame, _bx1 + 78, (_by1 + _by2) * 0.5 + _bounce, _sx, _sy, 0, c_white, 1);

// Titulo do passo
draw_text_transformed_color(_bx1 + 162, _by1 + 12, current_tip.title, 1.65, 1.65, 0, c_yellow, c_yellow, c_yellow, c_yellow, 1);

// Texto principal com efeito maquina de escrever em alta resolucao
var _shown_text = string_copy(current_tip.text, 1, floor(char_count));
draw_text_ext_transformed_color(_bx1 + 162, _by1 + 46, _shown_text, 22, 820, 1.5, 1.5, 0, c_white, c_white, c_white, c_white, 1);

// Linha inferior com status da Tarefa ou Barra de Leitura / Botao
var _read_ratio = clamp(read_timer / read_min, 0, 1);
var _read_done = (!_talking && read_timer >= read_min);

if (global.tutorial_step < TUT_STEP.DONE) {
	var _task_txt = TutorialGetTaskStatusText();
	var _task_done = TutorialIsStepTaskDone();
	var _tcol = _task_done ? c_lime : c_aqua;
	draw_text_transformed_color(_bx1 + 162, _by2 - 36, _task_txt, 1.45, 1.45, 0, _tcol, _tcol, _tcol, _tcol, 1);
}

// Indicador de trava de leitura / Botao de avancar no canto inferior direito do balao
if (!_read_done) {
	draw_set_halign(fa_right);
	draw_text_transformed_color(_bx2 - 20, _by2 - 52, "Lendo...", 1.25, 1.25, 0, c_ltgray, c_ltgray, c_ltgray, c_ltgray, 1);
	draw_set_halign(fa_left);
	draw_rectangle_color(_bx2 - 220, _by2 - 28, _bx2 - 20, _by2 - 16, c_dkgray, c_dkgray, c_dkgray, c_dkgray, false);
	draw_rectangle_color(_bx2 - 220, _by2 - 28, _bx2 - 220 + (200 * _read_ratio), _by2 - 16, c_yellow, c_yellow, c_yellow, c_yellow, false);
} else if (current_tip.require_button) {
	var _mx = device_mouse_x_to_gui(0);
	var _my = device_mouse_y_to_gui(0);
	var _hov = (_mx >= 1270 && _mx <= 1525 && _my >= _by2 - 63 && _my <= _by2 - 10);
	var _btn_bg = _hov ? make_color_rgb(70, 150, 85) : make_color_rgb(45, 105, 60);
	draw_rectangle_color(1270, _by2 - 58, 1525, _by2 - 12, _btn_bg, _btn_bg, _btn_bg, _btn_bg, false);
	draw_rectangle_color(1270, _by2 - 58, 1525, _by2 - 12, c_lime, c_lime, c_lime, c_lime, true);
	draw_set_halign(fa_center);
	draw_text_transformed_color(1397.5, _by2 - 46, "CONTINUAR [TAB]", 1.45, 1.45, 0, c_white, c_white, c_white, c_white, 1);
	draw_set_halign(fa_left);
}
