var _cfg = GetDifficultyConfig();

home_depot = noone;
target_station = noone;
line_color = LINE_COLOR.RED;

state = "idle"; // "idle", "to_dest", "to_depot"
route = [];
route_index = 0;
base_speed = _cfg.train_speed;

image_speed = 0;
