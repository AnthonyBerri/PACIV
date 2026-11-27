draw_set_alpha(0.78);
draw_rectangle_color(0, 0, GUI_W, GUI_H, c_black, c_black, c_black, c_black, false);
draw_set_alpha(1);

draw_set_halign(fa_center);
draw_text_transformed_color(800, 80, "SEMANA CONCLUIDA!", 3.2, 3.2, 0, c_yellow, c_yellow, c_yellow, c_yellow, 1);
draw_text_transformed_color(800, 150, "Entregas na semana: " + string(global.deliveries_this_week) + " | Escolha 1 pacote:", 1.8, 1.8, 0, c_ltgray, c_ltgray, c_ltgray, c_ltgray, 1);

for (var i = 0; i < array_length(options); i++) {
	var _opt = options[i];
	var _cx = start_x + (i * card_gap);
	var _cy = card_y;
	var _is_hov = (hovered == i);
	var _bg = _is_hov ? make_color_rgb(45, 55, 78) : make_color_rgb(28, 32, 46);
	var _bd = _is_hov ? c_yellow : c_gray;

	draw_rectangle_color(_cx, _cy, _cx + card_w, _cy + card_h, _bg, _bg, _bg, _bg, false);
	draw_rectangle_color(_cx, _cy, _cx + card_w, _cy + card_h, _bd, _bd, _bd, _bd, true);

	var _mid_x = _cx + (card_w * 0.5);
	draw_text_transformed_color(_mid_x, _cy + 25, "[" + string(i + 1) + "]", 2.0, 2.0, 0, c_yellow, c_yellow, c_yellow, c_yellow, 1);
	draw_text_transformed_color(_mid_x, _cy + 85, _opt.title, 1.9, 1.9, 0, c_white, c_white, c_white, c_white, 1);

	var _rail_txt = "+" + string(_opt.straight) + " Reto   +" + string(_opt.turn) + " Curva";
	if (_opt.cross > 0) {
		_rail_txt += "\n+" + string(_opt.cross) + " Cruzamento";
	}
	draw_text_transformed_color(_mid_x, _cy + 185, _rail_txt, 1.65, 1.65, 0, c_aqua, c_aqua, c_aqua, c_aqua, 1);
	draw_text_transformed_color(_mid_x, _cy + 310, _opt.desc, 1.55, 1.55, 0, c_lime, c_lime, c_lime, c_lime, 1);
}

draw_set_halign(fa_left);
