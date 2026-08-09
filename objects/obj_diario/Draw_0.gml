draw_set_color(#080808); 
draw_rectangle(0, 0, TELA_W, TELA_H, false);
draw_set_color(c_white);

elemento_texto.draw(MEIO_X, MEIO_Y, typist);

if (estado == ESTADO.AGUARDANDO_CLIQUE) 
{
    elemento_continuar.draw(MEIO_X, 650);
}