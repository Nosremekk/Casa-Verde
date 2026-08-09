draw_set_color(#1a1a1a);
draw_rectangle(0, 0, TELA_W, TELA_H, false);
draw_set_color(c_white);

elemento_intro.draw(MEIO_X, 320, typist_intro);

if (estado == ESTADO.PARADO) 
{
    elemento_continuar.draw(MEIO_X, 650);
}