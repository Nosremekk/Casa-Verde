draw_set_color(#0a0a0a);
draw_rectangle(0, 0, TELA_W, TELA_H, false);
draw_set_color(c_white);

elemento_morte.draw(MEIO_X, 300, typist);

if (typist.get_state() >= 1) 
{
    elemento_reiniciar.draw(MEIO_X, 600);
}