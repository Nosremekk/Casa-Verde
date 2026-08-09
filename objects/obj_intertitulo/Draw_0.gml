draw_set_color(c_black);
draw_rectangle(0, 0, TELA_W, TELA_H, false);
draw_set_color(c_white);

elemento_texto.blend(c_white, alpha_texto).draw(MEIO_X, MEIO_Y);