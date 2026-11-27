// --- Renderizacao do Mundo Vivo (320x180 pixel-art) ---
var _t = current_time * 0.002;
var _grass_a = make_color_rgb(88, 156, 76);
var _grass_b = make_color_rgb(82, 148, 70);
var _grass_tuft = make_color_rgb(112, 182, 94);
var _tree_shadow = make_color_rgb(56, 106, 50);
var _tree_trunk = make_color_rgb(115, 76, 48);
var _tree_dark = make_color_rgb(46, 112, 54);
var _tree_light = make_color_rgb(72, 148, 68);
var _flower_y = make_color_rgb(250, 225, 85);
var _flower_w = make_color_rgb(245, 245, 250);
var _rock_col = make_color_rgb(130, 140, 145);

// Fundo base de campina
draw_rectangle_color(0, 0, room_width, room_height, _grass_a, _grass_a, _grass_a, _grass_a, false);

// Tabuleiro suave do grid + vegetacao viva nas celulas livres
for (var _gx = 0; _gx < GRID_W; _gx++) {
	for (var _gy = 0; _gy < GRID_H; _gy++) {
		var _wx = _gx * TILE_SIZE;
		var _wy = _gy * TILE_SIZE;

		// Variacao sutil de tom entre tiles para facilitar leitura do grid sem poluir
		if (((_gx + _gy) % 2) == 0) {
			draw_rectangle_color(_wx, _wy, _wx + 7, _wy + 7, _grass_b, _grass_b, _grass_b, _grass_b, false);
		}

		var _cell = global.grid[_gx][_gy];
		if (_cell.rail != noone || _cell.station != noone || _cell.blocked) {
			// Cascalho/lastro sob os trilhos construidos
			if (_cell.rail != noone) {
				var _ballast = make_color_rgb(92, 86, 82);
				draw_rectangle_color(_wx + 1, _wy + 1, _wx + 6, _wy + 6, _ballast, _ballast, _ballast, _ballast, false);
			}
			continue;
		}

		// Hash deterministico por coordenada para espalhar arvores, flores e arbustos
		var _hash = ((_gx * 73) ^ (_gy * 151) ^ (_gx * _gy * 19)) & 255;
		var _sway = round(sin(_t + (_gx * 0.7) + (_gy * 0.5)) * 0.75);

		if (_hash < 18 && _gy > 1 && _gy < GRID_H - 2) {
			// Arvore pixel-art balancando suavemente com o vento
			var _cx = _wx + 4;
			var _cy = _wy + 4;
			draw_rectangle_color(_cx - 2, _cy + 1, _cx + 2, _cy + 3, _tree_shadow, _tree_shadow, _tree_shadow, _tree_shadow, false);
			draw_rectangle_color(_cx - 1, _cy, _cx, _cy + 2, _tree_trunk, _tree_trunk, _tree_trunk, _tree_trunk, false);
			draw_circle_color(_cx + _sway, _cy - 2, 2.5, _tree_dark, _tree_dark, false);
			draw_circle_color(_cx - 1 + _sway, _cy - 3, 1.5, _tree_light, _tree_light, false);
		} else if (_hash >= 18 && _hash < 42) {
			// Tufos de grama animados
			draw_line_color(_wx + 2 + _sway, _wy + 5, _wx + 2, _wy + 6, _grass_tuft, _grass_tuft);
			draw_line_color(_wx + 5 + _sway, _wy + 3, _wx + 5, _wy + 4, _grass_tuft, _grass_tuft);
		} else if (_hash >= 42 && _hash < 54) {
			// Florzinhas do campo
			var _fc = ((_hash % 2) == 0) ? _flower_y : _flower_w;
			draw_point_color(_wx + 3 + _sway, _wy + 4, _fc);
			draw_point_color(_wx + 5, _wy + 2, _grass_tuft);
		} else if (_hash == 60) {
			// Pedrinha decorativa
			draw_rectangle_color(_wx + 3, _wy + 4, _wx + 5, _wy + 5, _rock_col, _rock_col, _rock_col, _rock_col, false);
		}
	}
}

// Sombras suaves de nuvens passando pelo vale
draw_set_alpha(0.11);
for (var _c = 0; _c < 3; _c++) {
	var _cloud_x = ((current_time * 0.008) + (_c * 130)) % 420 - 50;
	var _cloud_y = 35 + (_c * 48);
	draw_ellipse_color(_cloud_x, _cloud_y, _cloud_x + 68, _cloud_y + 24, c_black, c_black, false);
	draw_ellipse_color(_cloud_x + 18, _cloud_y - 8, _cloud_x + 56, _cloud_y + 18, c_black, c_black, false);
}
draw_set_alpha(1);

// Fumaca animada saindo das locomotivas em movimento
with (O_Train) {
	if (state != "idle" && !global.game_paused) {
		var _p1 = (current_time * 0.015) % 8;
		var _p2 = ((current_time * 0.015) + 4) % 8;
		draw_set_alpha(clamp(1 - (_p1 / 8), 0, 0.65));
		draw_circle_color(x, y - 4 - _p1, 1 + (_p1 * 0.2), c_ltgray, c_white, false);
		draw_set_alpha(clamp(1 - (_p2 / 8), 0, 0.65));
		draw_circle_color(x, y - 4 - _p2, 1 + (_p2 * 0.2), c_ltgray, c_white, false);
		draw_set_alpha(1);
	}
}
