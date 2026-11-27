var _cfg = GetDifficultyConfig();

slots = [
	{ type: RAIL_TYPE.STRAIGHT, sprite: S_StraightRail, count: _cfg.start_straight, unlocked: true },
	{ type: RAIL_TYPE.TURN,     sprite: S_TurnRail,     count: _cfg.start_turn,     unlocked: true },
	{ type: RAIL_TYPE.CROSS,    sprite: S_StraightRail, count: 0,                   unlocked: false }
];

inventory_size = array_length(slots);
selected_slot = 0;
