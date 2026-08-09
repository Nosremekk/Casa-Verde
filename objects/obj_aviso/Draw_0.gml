draw_set_color(#050505);
draw_rectangle(0, 0, TELA_W, TELA_H, false);
draw_set_color(c_white);

elemento_aviso.draw(MEIO_X, MEIO_Y, typist_aviso);

if (typist_aviso.get_state() >= 1) 
{
    elemento_continuar.draw(MEIO_X, 650);
}