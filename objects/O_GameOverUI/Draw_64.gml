draw_set_alpha(0.82);
draw_rectangle_color(0, 0, GUI_W, GUI_H, c_black, c_black, c_black, c_black, false);
draw_set_alpha(1);

// Caixa central (1600x900)
draw_rectangle_color(275, 160, 1325, 720, make_color_rgb(24, 24, 34), make_color_rgb(24, 24, 34), make_color_rgb(24, 24, 34), make_color_rgb(24, 24, 34), false);
draw_rectangle_color(275, 160, 1325, 720, c_red, c_red, c_red, c_red, true);

draw_set_halign(fa_center);
draw_text_transformed_color(800, 210, "FIM DE JOGO", 3.8, 3.8, 0, c_red, c_red, c_red, c_red, 1);
draw_text_transformed_color(800, 310, "Uma estacao ficou sobrecarregada!", 1.8, 1.8, 0, c_ltgray, c_ltgray, c_ltgray, c_ltgray, 1);

draw_text_transformed_color(800, 390, "Pontuacao Final: " + string(global.player_score), 2.3, 2.3, 0, c_white, c_white, c_white, c_white, 1);
draw_text_transformed_color(800, 460, "Semanas Completas: " + string(max(0, global.week_num - 1)), 2.0, 2.0, 0, c_aqua, c_aqua, c_aqua, c_aqua, 1);

var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);

// Botao REINICIAR [ENTER]
var _hov1 = (_mx >= 350 && _mx <= 775 && _my >= 560 && _my <= 660);
var _bg1 = _hov1 ? make_color_rgb(70, 140, 80) : make_color_rgb(45, 95, 55);
var _bd1 = _hov1 ? c_lime : c_white;
draw_rectangle_color(350, 560, 775, 660, _bg1, _bg1, _bg1, _bg1, false);
draw_rectangle_color(350, 560, 775, 660, _bd1, _bd1, _bd1, _bd1, true);
draw_text_transformed_color(562.5, 592, "REINICIAR [ENTER]", 1.75, 1.75, 0, c_white, c_white, c_white, c_white, 1);

// Botao MENU [ESC]
var _hov2 = (_mx >= 825 && _mx <= 1250 && _my >= 560 && _my <= 660);
var _bg2 = _hov2 ? make_color_rgb(75, 115, 175) : make_color_rgb(45, 65, 105);
var _bd2 = _hov2 ? c_yellow : c_white;
draw_rectangle_color(825, 560, 1250, 660, _bg2, _bg2, _bg2, _bg2, false);
draw_rectangle_color(825, 560, 1250, 660, _bd2, _bd2, _bd2, _bd2, true);
draw_text_transformed_color(1037.5, 592, "MENU [ESC]", 1.75, 1.75, 0, c_white, c_white, c_white, c_white, 1);

draw_set_halign(fa_left);
