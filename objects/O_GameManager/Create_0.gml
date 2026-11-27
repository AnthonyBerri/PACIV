randomize();
depth = 190; // Desenha o mundo vivo atras dos trilhos (depth 100), estacoes e trens (depth 0)

window_set_size(GUI_W, GUI_H);
display_set_gui_size(GUI_W, GUI_H);
surface_resize(application_surface, 320, 180);

global.game_paused = false;
global.in_pause_menu = false;
global.game_over = false;
global.game_speed = 1;
global.overload_station = noone;
global.rails = [];
global.debug_info = "";
global.debug_last_cell = "none";
global.debug_overlay = false;
global.tutorial_lock_clock = false;

DifficultyInit();
AudioInit();
GridInit();
ScoreInit();
TimeInit();
PerkInit();
SpawnInitialStations();
TutorialInit();
