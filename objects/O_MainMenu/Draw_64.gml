// Moldura externa escura e painel principal em azul-petroleo escuro (estilo Trackflow)
var _frame_col = make_color_rgb(18, 19, 22);
var _bg_col = make_color_rgb(12, 24, 29);
draw_rectangle_color(0, 0, GUI_W, GUI_H, _frame_col, _frame_col, _frame_col, _frame_col, false);
draw_roundrect_color_ext(28, 28, GUI_W - 28, GUI_H - 28, 28, 28, _bg_col, _bg_col, false);

var _line_dim = make_color_rgb(32, 54, 62);
var _cyan = make_color_rgb(38, 206, 224);
var _orange = make_color_rgb(228, 124, 48);
var _dot_col = make_color_rgb(82, 148, 156);

// --- Linhas esquematicas de metro ao fundo ---
// Esquerda superior
draw_line_width_color(28, 165, 210, 165, 2, _line_dim, _line_dim);
draw_line_width_color(210, 165, 305, 260, 2, _line_dim, _line_dim);
draw_line_width_color(305, 260, 485, 260, 2, _line_dim, _line_dim);
draw_line_width_color(485, 260, 485, 395, 2, _line_dim, _line_dim);
draw_line_width_color(485, 395, 555, 465, 2, _line_dim, _line_dim);

// Topo esquerdo vertical
draw_line_width_color(348, 28, 348, 138, 2, _line_dim, _line_dim);
draw_line_width_color(348, 138, 418, 208, 2, _line_dim, _line_dim);

// Esquerda meio
draw_line_width_color(28, 375, 165, 375, 2, _line_dim, _line_dim);
draw_line_width_color(165, 375, 255, 465, 2, _line_dim, _line_dim);
draw_line_width_color(255, 465, 415, 465, 2, _line_dim, _line_dim);

// Esquerda inferior + destaque ciano
draw_line_width_color(28, 695, 235, 695, 2, _line_dim, _line_dim);
draw_line_width_color(235, 695, 325, 785, 2, _line_dim, _line_dim);
draw_line_width_color(325, 785, 535, 785, 2, _line_dim, _line_dim);
draw_line_width_color(535, 785, 535, 872, 2, _line_dim, _line_dim);
draw_line_width_color(168, 872, 168, 775, 2, _line_dim, _line_dim);
draw_line_width_color(168, 775, 235, 718, 2, _line_dim, _line_dim);

// Linha ciano brilhante no canto inferior esquerdo
draw_line_width_color(28, 785, 145, 785, 4, _cyan, _cyan);
draw_line_width_color(145, 785, 212, 738, 4, _cyan, _cyan);
draw_line_width_color(212, 738, 212, 655, 4, _cyan, _cyan);

// Direita superior + destaques laranja
draw_line_width_color(1225, 28, 1225, 118, 2, _line_dim, _line_dim);
draw_line_width_color(1225, 118, 1295, 185, 2, _line_dim, _line_dim);
draw_line_width_color(1295, 185, 1572, 185, 2, _line_dim, _line_dim);
draw_line_width_color(1410, 185, 1318, 275, 2, _line_dim, _line_dim);
draw_line_width_color(1318, 275, 1180, 275, 2, _line_dim, _line_dim);
draw_line_width_color(1180, 275, 1180, 415, 2, _line_dim, _line_dim);

draw_line_width_color(545, 42, 595, 82, 4, _orange, _orange);
draw_line_width_color(1318, 185, 1378, 142, 4, _orange, _orange);
draw_line_width_color(1378, 142, 1498, 142, 4, _orange, _orange);

// Direita meio e inferior
draw_line_width_color(1272, 505, 1385, 505, 2, _line_dim, _line_dim);
draw_line_width_color(1385, 505, 1458, 442, 2, _line_dim, _line_dim);
draw_line_width_color(1458, 442, 1572, 442, 2, _line_dim, _line_dim);

draw_line_width_color(1112, 872, 1112, 810, 2, _line_dim, _line_dim);
draw_line_width_color(1112, 810, 1318, 810, 2, _line_dim, _line_dim);
draw_line_width_color(1318, 810, 1412, 718, 2, _line_dim, _line_dim);
draw_line_width_color(1412, 718, 1572, 718, 2, _line_dim, _line_dim);
draw_line_width_color(1456, 872, 1456, 758, 2, _line_dim, _line_dim);
draw_line_width_color(1456, 758, 1522, 695, 2, _line_dim, _line_dim);

draw_line_width_color(1410, 760, 1456, 730, 3, _orange, _orange);
draw_line_width_color(1456, 730, 1545, 730, 3, _orange, _orange);

// Pontos luminosos espalhados no fundo
draw_circle_color(120, 95, 4, _dot_col, _dot_col, false);
draw_circle_color(280, 545, 4, _dot_col, _dot_col, false);
draw_circle_color(1110, 90, 4, _dot_col, _dot_col, false);
draw_circle_color(1500, 300, 4, _dot_col, _dot_col, false);
draw_circle_color(1500, 608, 4, _dot_col, _dot_col, false);

// --- Diagrama central superior (4 estacoes conectadas por linha ciano) ---
// Vermelho (600, 185) -> (712, 185) -> sobe p/ Azul (712, 138) -> Laranja (888, 138) -> desce p/ (888, 185) -> Verde (1000, 185)
draw_line_width_color(600, 185, 712, 185, 5, _cyan, _cyan);
draw_line_width_color(712, 185, 712, 138, 5, _cyan, _cyan);
draw_line_width_color(712, 138, 888, 138, 5, _cyan, _cyan);
draw_line_width_color(888, 138, 888, 185, 5, _cyan, _cyan);
draw_line_width_color(888, 185, 1000, 185, 5, _cyan, _cyan);

var _c_red = make_color_rgb(232, 78, 78);
var _c_blue = make_color_rgb(48, 136, 232);
var _c_amber = make_color_rgb(238, 156, 38);
var _c_green = make_color_rgb(104, 166, 46);

draw_roundrect_color_ext(584, 169, 616, 201, 8, 8, _c_red, _c_red, false);
draw_roundrect_color_ext(696, 122, 728, 154, 8, 8, _c_blue, _c_blue, false);
draw_roundrect_color_ext(872, 122, 904, 154, 8, 8, _c_amber, _c_amber, false);
draw_roundrect_color_ext(984, 169, 1016, 201, 8, 8, _c_green, _c_green, false);

// --- Mascotes animados ladeando o diagrama / titulo ---
var _m_frame = floor(anim_timer / 9) % sprite_get_number(S_Mascot);
var _m_bounce1 = sin(anim_timer * 0.12) * 8;
var _m_bounce2 = sin((anim_timer * 0.12) + 3.14) * 8;
draw_sprite_ext(S_Mascot, _m_frame, 480, 168 + _m_bounce1, 5.5, 5.5, 0, c_white, 1);
draw_sprite_ext(S_Mascot, _m_frame, 1120, 168 + _m_bounce2, -5.5, 5.5, 0, c_white, 1);

// --- Titulo principal TRACKFLOW ---
var _title_col = make_color_rgb(232, 238, 240);
draw_set_halign(fa_center);
draw_text_transformed_color(800, 248, "T R A C K F L O W", 5.2, 5.2, 0, _title_col, _title_col, _title_col, _title_col, 1);

// --- Linha divisoria ciano brilhante com no central pulsante ---
var _div_y = 398;
draw_line_width_color(260, _div_y, 800, _div_y, 2, _bg_col, _cyan);
draw_line_width_color(800, _div_y, 1340, _div_y, 2, _cyan, _bg_col);
draw_line_width_color(440, _div_y, 1160, _div_y, 3, _cyan, _cyan);

var _pulse_r = 16 + sin(anim_timer * 0.1) * 3;
draw_set_alpha(0.28);
draw_circle_color(800, _div_y, _pulse_r, _cyan, _cyan, false);
draw_set_alpha(1);
draw_circle_color(800, _div_y, 5, c_white, c_white, false);

// --- Botoes do Menu (no lugar dos subtitulos em ingles) ---
var _diff_cfg = GetDifficultyConfig();
var _labels = [
	"J O G A R",
	"D I F I C U L D A D E :   " + _diff_cfg.name,
	"T U T O R I A L :   " + (global.tutorial_enabled ? "S I M" : "N A O"),
	"S A I R"
];

for (var i = 0; i < 4; i++) {
	var _by = 435 + (i * 88);
	var _sel = (selected_option == i);
	var _btn_bg = _sel ? make_color_rgb(22, 56, 68) : make_color_rgb(16, 34, 42);
	var _btn_bd = _sel ? _cyan : _line_dim;

	draw_roundrect_color_ext(520, _by, 1080, _by + 68, 12, 12, _btn_bg, _btn_bg, false);
	draw_roundrect_color_ext(520, _by, 1080, _by + 68, 12, 12, _btn_bd, _btn_bd, true);

	if (_sel) {
		draw_circle_color(548, _by + 34, 5, _cyan, _cyan, false);
		draw_circle_color(1052, _by + 34, 5, _cyan, _cyan, false);
	}

	var _tc = _sel ? _title_col : make_color_rgb(155, 180, 186);
	draw_text_transformed_color(800, _by + 20, _labels[i], 1.85, 1.85, 0, _tc, _tc, _tc, _tc, 1);
}

draw_text_transformed_color(800, 815, "Use o Mouse ou W/S + ENTER para selecionar", 1.35, 1.35, 0, _dot_col, _dot_col, _dot_col, _dot_col, 1);
draw_set_halign(fa_left);
