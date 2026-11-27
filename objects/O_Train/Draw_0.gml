// Desenha o trem com sua arte original (sem tingir o sprite todo)
draw_self();

// Pequeno emblema da cor da linha na cabine do trem
var _col = GetLineColorValue(line_color);
var _bx = x + lengthdir_x(-2 * image_xscale, image_angle);
var _by = y + lengthdir_y(-2 * image_xscale, image_angle) - 1;
draw_rectangle_color(_bx - 1, _by - 1, _bx + 1, _by + 1, _col, _col, _col, _col, false);
