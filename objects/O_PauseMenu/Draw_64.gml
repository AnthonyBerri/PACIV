draw_set_alpha(0.8);
draw_rectangle_color(0, 0, GUI_W, GUI_H, c_black, c_black, c_black, c_black, false);
draw_set_alpha(1);

var _bg = make_color_rgb(16, 28, 36);
var _cyan = make_color_rgb(38, 206, 224);
draw_roundrect_color_ext(440, 110, 1160, 770, 20, 20, _bg, _bg, false);
draw_roundrect_color_ext(440, 110, 1160, 770, 20, 20, _cyan, _cyan, true);

draw_set_halign(fa_center);
draw_text_transformed_color(800, 142, "PAUSA & CONFIGURACOES", 2.6, 2.6, 0, c_white, c_white, c_white, c_white, 1);

var _sfx_pct = string(round(global.sfx_volume * 100)) + "%";
var _bgm_pct = string(round(global.bgm_volume * 100)) + "%";

var _labels = [
	"CONTINUAR [ESC]",
	"TUTORIAL: " + (global.tutorial_enabled ? "SIM" : "NAO"),
	"VOLUME SFX: " + _sfx_pct + "  (A / D)",
	"VOLUME MUSICA: " + _bgm_pct + "  (A / D)",
	"REINICIAR PARTIDA",
	"VOLTAR AO MENU"
];

for (var i = 0; i < 6; i++) {
	var _by = 225 + (i * 80);
	var _sel = (selected_option == i);
	var _bbg = _sel ? make_color_rgb(26, 62, 78) : make_color_rgb(20, 38, 48);
	var _bbd = _sel ? _cyan : make_color_rgb(45, 72, 84);

	draw_roundrect_color_ext(520, _by, 1080, _by + 62, 10, 10, _bbg, _bbg, false);
	draw_roundrect_color_ext(520, _by, 1080, _by + 62, 10, 10, _bbd, _bbd, true);

	var _tc = _sel ? c_white : c_ltgray;
	draw_text_transformed_color(800, _by + 18, _labels[i], 1.65, 1.65, 0, _tc, _tc, _tc, _tc, 1);
}

draw_text_transformed_color(800, 725, "W/S para navegar  |  A/D ou Clique para ajustar", 1.25, 1.25, 0, c_gray, c_gray, c_gray, c_gray, 1);
draw_set_halign(fa_left);
