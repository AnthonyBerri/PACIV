if (variable_global_exists("in_pause_menu") && global.in_pause_menu) exit;
if (variable_global_exists("game_over") && global.game_over) exit;
if (variable_global_exists("week_pending_reward") && global.week_pending_reward) exit;

DrawInventory(self);
