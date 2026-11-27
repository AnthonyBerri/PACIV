#macro DAY_DURATION_SECONDS 12

function TimeInit() {
	global.week_num = 1;
	global.week_day = 0; // 0 = SEG ... 6 = DOM
	global.day_timer = 0;
	global.day_names = ["SEG", "TER", "QUA", "QUI", "SEX", "SAB", "DOM"];
	global.unlocked_colors = [LINE_COLOR.RED];
	global.week_pending_reward = false;
}

function OnDayAdvanced() {
	// A cada 3 dias (QUA e SAB), expande a rede com consistencia de pares (Deposito + Destino)
	if (global.week_day == 2 || global.week_day == 5) {
		var _max_colors = min(4, global.week_num);
		if (array_length(global.unlocked_colors) < _max_colors) {
			var _new_col = array_length(global.unlocked_colors);
			if (TrySpawnStationPair(_new_col)) {
				array_push(global.unlocked_colors, _new_col);
				TutorialTrigger("new_station");
			}
		} else {
			var _pick = global.unlocked_colors[irandom(array_length(global.unlocked_colors) - 1)];
			if (SpawnBalancedStation(_pick)) {
				TutorialTrigger("new_station");
			}
		}
	}
}

function TimeUpdate(_dt) {
	if (global.game_paused) {
		return;
	}
	if (variable_global_exists("tutorial_lock_clock") && global.tutorial_lock_clock) {
		return;
	}

	global.day_timer += _dt * global.game_speed;
	if (global.day_timer >= DAY_DURATION_SECONDS) {
		global.day_timer -= DAY_DURATION_SECONDS;
		global.week_day += 1;

		if (global.week_day >= 7) {
			global.week_day = 0;
			global.week_num += 1;
			global.game_paused = true;
			global.week_pending_reward = true;
			OpenWeekRewardScreen();
		} else {
			OnDayAdvanced();
		}
	}
}
