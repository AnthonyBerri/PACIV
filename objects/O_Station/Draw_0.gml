var _col = GetLineColorValue(line_color);
var _ex = GridToWorldX(entry_gx) + (TILE_SIZE * 0.5);
var _ey = GridToWorldY(entry_gy) + (TILE_SIZE * 0.5);

// Marcador da celula de entrada/conexao ferroviaria
draw_set_alpha(0.8);
draw_rectangle_color(_ex - 3, _ey - 3, _ex + 3, _ey + 3, _col, _col, _col, _col, true);
draw_set_alpha(1);

if (station_role == "depot") {
	// Arte exclusiva da garagem/deposito sem tingir a sprite inteira
	draw_sprite(S_Depot, 0, x, y);

	// Faixa de identificacao da cor da linha no topo do telhado do deposito
	draw_rectangle_color(x - 3, y - 7, x + 3, y - 6, _col, _col, _col, _col, false);
} else {
	// Estacao Destino com suas cores originais (sem RGB por cima da arte toda)
	draw_sprite(S_TrainStation, 0, x, y);

	// Placa/toldo colorido na fachada da estacao para identificar a linha com elegancia
	draw_rectangle_color(x - 8, y + 10, x + 8, y + 12, _col, _col, _col, _col, false);
	draw_rectangle_color(x - 9, y + 9, x + 9, y + 13, c_black, c_black, c_black, c_black, true);

	// Pins de requerimento acima da estacao
	var _pin_spacing = 5;
	var _start_px = x - ((demand_count - 1) * _pin_spacing * 0.5);
	var _py = y - 19;

	for (var i = 0; i < demand_count; i++) {
		var _px = _start_px + (i * _pin_spacing);
		draw_rectangle_color(_px - 2, _py - 2, _px + 2, _py + 2, _col, _col, _col, _col, false);
		draw_rectangle_color(_px - 2, _py - 2, _px + 2, _py + 2, c_white, c_white, c_white, c_white, true);
	}

	// Barra de alerta de sobrecarga quando atingir max_demand
	if (demand_count >= max_demand) {
		var _ratio = clamp(overload_timer / overload_max, 0, 1);
		var _bar_w = 24;
		var _bx = x - (_bar_w * 0.5);
		var _by = y - 26;
		draw_rectangle_color(_bx, _by, _bx + _bar_w, _by + 3, c_black, c_black, c_black, c_black, false);
		draw_rectangle_color(_bx, _by, _bx + (_bar_w * _ratio), _by + 3, c_red, c_red, c_red, c_red, false);
		draw_rectangle_color(_bx, _by, _bx + _bar_w, _by + 3, c_white, c_white, c_white, c_white, true);
	}
}
