enum DIFFICULTY {
	EASY = 0,
	NORMAL = 1,
	HARD = 2
}

function DifficultyInit() {
	if (!variable_global_exists("difficulty")) {
		global.difficulty = DIFFICULTY.NORMAL;
	}
}

function GetDifficultyConfig() {
	DifficultyInit();
	switch (global.difficulty) {
		case DIFFICULTY.EASY:
			return {
				name: "FACIL",
				demand_interval: 12.0,
				overload_max: 26.0,
				train_speed: 30,
				start_straight: 45,
				start_turn: 20,
				start_trains: 2
			};
		case DIFFICULTY.HARD:
			return {
				name: "DIFICIL",
				demand_interval: 6.5,
				overload_max: 16.0,
				train_speed: 24,
				start_straight: 30,
				start_turn: 12,
				start_trains: 1
			};
	}
	return {
		name: "NORMAL",
		demand_interval: 9.5,
		overload_max: 22.0,
		train_speed: 28,
		start_straight: 35,
		start_turn: 15,
		start_trains: 1
	};
}
