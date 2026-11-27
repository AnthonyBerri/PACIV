window_set_size(GUI_W, GUI_H);
display_set_gui_size(GUI_W, GUI_H);
surface_resize(application_surface, 320, 180);

if (!variable_global_exists("tutorial_enabled")) {
	global.tutorial_enabled = true;
}

DifficultyInit();
AudioInit();

selected_option = 0;
anim_timer = 0;
