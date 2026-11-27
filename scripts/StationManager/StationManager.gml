enum LINE_COLOR {
	RED = 0,
	BLUE = 1,
	YELLOW = 2,
	GREEN = 3
}

function GetLineColorValue(_color_id) {
	switch (_color_id) {
		case LINE_COLOR.RED:    return make_color_rgb(230, 65, 65);
		case LINE_COLOR.BLUE:   return make_color_rgb(65, 145, 255);
		case LINE_COLOR.YELLOW: return make_color_rgb(250, 210, 55);
		case LINE_COLOR.GREEN:  return make_color_rgb(70, 205, 110);
	}
	return c_white;
}

function GetLineColorName(_color_id) {
	switch (_color_id) {
		case LINE_COLOR.RED:    return "VERMELHA";
		case LINE_COLOR.BLUE:   return "AZUL";
		case LINE_COLOR.YELLOW: return "AMARELA";
		case LINE_COLOR.GREEN:  return "VERDE";
	}
	return "";
}

function CanPlaceStationAt(_gx, _gy, _w, _h, _entry_gx, _entry_gy) {
	// Margem para caber na tela e nao colidir com o HUD inferior (gy < 19)
	if (_gx < 1 || _gy < 2 || _gx + _w > GRID_W - 1 || _gy + _h > GRID_H - 3) {
		return false;
	}
	if (!GridInBounds(_entry_gx, _entry_gy)) {
		return false;
	}

	for (var _ix = _gx; _ix < _gx + _w; _ix++) {
		for (var _iy = _gy; _iy < _gy + _h; _iy++) {
			var _c = GridGetCell(_ix, _iy);
			if (_c == undefined || _c.blocked || _c.station != noone || _c.rail != noone) {
				return false;
			}
		}
	}

	var _ec = GridGetCell(_entry_gx, _entry_gy);
	if (_ec == undefined || _ec.blocked || _ec.station != noone) {
		return false;
	}

	// Distancia minima de outras estacoes
	with (O_Station) {
		var _dist = point_distance(_gx, _gy, gx, gy);
		if (_dist < 7) {
			return false;
		}
	}

	return true;
}

function FindRandomStationSpot(_role, _min_x, _max_x, _min_y, _max_y) {
	var _w = (_role == "depot") ? 2 : 4;
	var _h = (_role == "depot") ? 2 : 4;
	var _x1 = max(2, _min_x);
	var _x2 = min(GRID_W - _w - 2, _max_x);
	var _y1 = max(2, _min_y);
	var _y2 = min(GRID_H - _h - 4, _max_y);

	if (_x1 > _x2 || _y1 > _y2) return undefined;

	for (var _try = 0; _try < 120; _try++) {
		var _gx = irandom_range(_x1, _x2);
		var _gy = irandom_range(_y1, _y2);
		var _entry_gx = _gx + floor(_w * 0.5);
		var _entry_gy = _gy + _h;

		if (CanPlaceStationAt(_gx, _gy, _w, _h, _entry_gx, _entry_gy)) {
			return { gx: _gx, gy: _gy };
		}
	}
	return undefined;
}

function CreateStation(_gx, _gy, _role, _color) {
	var _w = (_role == "depot") ? 2 : 4;
	var _h = (_role == "depot") ? 2 : 4;
	var _entry_gx = _gx + floor(_w * 0.5);
	var _entry_gy = _gy + _h;

	var _cx = GridToWorldX(_gx) + (_w * TILE_SIZE * 0.5);
	var _cy = GridToWorldY(_gy) + (_h * TILE_SIZE * 0.5);

	var _st = instance_create_layer(_cx, _cy, "Instances", O_Station);
	_st.station_role = _role;
	_st.line_color = _color;
	_st.gx = _gx;
	_st.gy = _gy;
	_st.w_tiles = _w;
	_st.h_tiles = _h;
	_st.entry_gx = _entry_gx;
	_st.entry_gy = _entry_gy;

	// Marca celulas ocupadas no grid como bloqueadas para trilhos
	for (var _ix = _gx; _ix < _gx + _w; _ix++) {
		for (var _iy = _gy; _iy < _gy + _h; _iy++) {
			var _cell = GridGetCell(_ix, _iy);
			if (_cell != undefined) {
				_cell.station = _st;
				_cell.blocked = true;
			}
		}
	}

	// Se for deposito, spawna o trem inicial estacionado na entrada
	if (_role == "depot") {
		SpawnTrainForDepot(_st);
	}

	return _st;
}

function SpawnTrainForDepot(_depot) {
	var _tx = GridToWorldX(_depot.entry_gx) + (TILE_SIZE * 0.5);
	var _ty = GridToWorldY(_depot.entry_gy) + (TILE_SIZE * 0.5);
	var _train = instance_create_layer(_tx, _ty, "Trains", O_Train);
	_train.home_depot = _depot;
	_train.line_color = _depot.line_color;
	array_push(_depot.trains, _train);
	return _train;
}

function CountStationsByColor(_color) {
	var _dep = 0;
	var _dest = 0;
	with (O_Station) {
		if (line_color == _color) {
			if (station_role == "depot") _dep += 1;
			else _dest += 1;
		}
	}
	return { depots: _dep, destinations: _dest };
}

function TrySpawnNewStation(_role, _color) {
	var _spot = FindRandomStationSpot(_role, 2, GRID_W - 6, 2, GRID_H - 6);
	if (_spot != undefined) {
		return CreateStation(_spot.gx, _spot.gy, _role, _color);
	}
	return noone;
}

function TrySpawnStationPair(_color) {
	var _dep_spot = FindRandomStationSpot("depot", 2, GRID_W - 4, 2, GRID_H - 6);
	if (_dep_spot == undefined) return false;

	// Procura destino afastado do deposito escolhido
	var _dest_spot = undefined;
	for (var _try = 0; _try < 120; _try++) {
		var _cand = FindRandomStationSpot("destination", 2, GRID_W - 6, 2, GRID_H - 8);
		if (_cand == undefined) break;
		if (point_distance(_dep_spot.gx, _dep_spot.gy, _cand.gx, _cand.gy) >= 9) {
			_dest_spot = _cand;
			break;
		}
	}

	if (_dest_spot == undefined) return false;

	CreateStation(_dep_spot.gx, _dep_spot.gy, "depot", _color);
	CreateStation(_dest_spot.gx, _dest_spot.gy, "destination", _color);
	return true;
}

function SpawnBalancedStation(_color) {
	var _counts = CountStationsByColor(_color);
	if (_counts.depots == 0 && _counts.destinations == 0) {
		return TrySpawnStationPair(_color);
	}
	if (_counts.depots == 0) {
		return (TrySpawnNewStation("depot", _color) != noone);
	}
	if (_counts.destinations == 0) {
		return (TrySpawnNewStation("destination", _color) != noone);
	}

	// Mantem proporcao saudavel: se ja ha 2+ destinos para 1 deposito, prioriza novo deposito
	var _role = "destination";
	if (_counts.destinations >= _counts.depots * 2) {
		_role = "depot";
	}
	return (TrySpawnNewStation(_role, _color) != noone);
}

function SpawnInitialStations() {
	var _cfg = GetDifficultyConfig();
	// Randomiza posicoes iniciais mantendo distancia alcancavel (14..24 tiles)
	var _dep_gx = irandom_range(4, 10);
	var _dep_gy = irandom_range(5, 13);
	var _dest_gx = irandom_range(24, 30);
	var _dest_gy = irandom_range(4, 11);

	var _dep = CreateStation(_dep_gx, _dep_gy, "depot", LINE_COLOR.RED);
	for (var _t = 1; _t < _cfg.start_trains; _t++) {
		SpawnTrainForDepot(_dep);
	}
	CreateStation(_dest_gx, _dest_gy, "destination", LINE_COLOR.RED);
}
