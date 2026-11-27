// Textos do mundo renderizados na camada GUI 1600x900 para nitidez total
draw_set_halign(fa_center);
with (O_Station) {
	if (station_role == "depot") {
		var _col = GetLineColorValue(line_color);
		draw_text_transformed_color(x * GUI_SCALE, (y - 13) * GUI_SCALE, "DEP", 1.5, 1.5, 0, _col, _col, _col, _col, 1);
	}
}

if (variable_global_exists("debug_overlay") && global.debug_overlay) {
	with (O_Train) {
		var _dbg = state + " (" + string(route_index) + "/" + string(array_length(route)) + ")";
		draw_text_transformed_color(x * GUI_SCALE, (y - 12) * GUI_SCALE, _dbg, 1.3, 1.3, 0, c_yellow, c_yellow, c_yellow, c_yellow, 1);
	}
}
draw_set_halign(fa_left);

// Barra superior semitransparente (1600 x 75)
draw_set_alpha(0.55);
draw_rectangle_color(0, 0, GUI_W, 75, c_black, c_black, c_black, c_black, false);
draw_set_alpha(1);

// Esquerda: Pontuacao
draw_text_transformed_color(30, 16, "PTS: " + string(global.player_score), 2.2, 2.2, 0, c_white, c_white, c_white, c_white, 1);

// Centro: Controles de velocidade [||] [1x] [2x] e botao de menu/pausa [=]
var _btns = [
	{ x1: 630, x2: 720, label: "||", active: global.game_paused && !global.in_pause_menu },
	{ x1: 735, x2: 825, label: "1x", active: (!global.game_paused && global.game_speed == 1) },
	{ x1: 840, x2: 930, label: "2x", active: (!global.game_paused && global.game_speed == 2) }
];

draw_set_halign(fa_center);
for (var i = 0; i < array_length(_btns); i++) {
	var _b = _btns[i];
	var _bg = _b.active ? make_color_rgb(70, 130, 190) : make_color_rgb(36, 40, 52);
	var _bd = _b.active ? c_white : c_gray;
	draw_roundrect_color_ext(_b.x1, 10, _b.x2, 65, 8, 8, _bg, _bg, false);
	draw_roundrect_color_ext(_b.x1, 10, _b.x2, 65, 8, 8, _bd, _bd, true);
	draw_text_transformed_color((_b.x1 + _b.x2) * 0.5, 22, _b.label, 1.7, 1.7, 0, c_white, c_white, c_white, c_white, 1);
}
draw_set_halign(fa_left);

// Botao padrao de Menu/Pausa (icone de 3 barras horizontais) ao lado dos controles
var _mbg = global.in_pause_menu ? make_color_rgb(70, 130, 190) : make_color_rgb(36, 40, 52);
var _mbd = global.in_pause_menu ? c_white : c_gray;
draw_roundrect_color_ext(950, 10, 1015, 65, 8, 8, _mbg, _mbg, false);
draw_roundrect_color_ext(950, 10, 1015, 65, 8, 8, _mbd, _mbd, true);
for (var _bar = 0; _bar < 3; _bar++) {
	var _by = 25 + (_bar * 12);
	draw_line_width_color(966, _by, 999, _by, 4, c_white, c_white);
}

// Direita: Semana, Dia e barra de progresso do dia
var _day_str = "SEM " + string(global.week_num) + " - " + global.day_names[global.week_day];
if (variable_global_exists("tutorial_lock_clock") && global.tutorial_lock_clock) {
	_day_str = "TUTORIAL";
}
draw_set_halign(fa_right);
draw_text_transformed_color(1570, 12, _day_str, 1.9, 1.9, 0, c_white, c_white, c_white, c_white, 1);
draw_set_halign(fa_left);

var _prog = clamp(global.day_timer / DAY_DURATION_SECONDS, 0, 1);
draw_rectangle_color(1250, 54, 1570, 64, c_dkgray, c_dkgray, c_dkgray, c_dkgray, false);
draw_rectangle_color(1250, 54, 1250 + (320 * _prog), 64, c_aqua, c_aqua, c_aqua, c_aqua, false);
