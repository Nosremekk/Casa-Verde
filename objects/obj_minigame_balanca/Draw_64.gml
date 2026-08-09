if (estado == ESTADO.INTRO) 
{
    draw_set_color(#080504);
    draw_set_alpha(0.85); 
    draw_rectangle(0, 0, TELA_W, TELA_H, false);
    draw_set_alpha(1); 
    draw_set_color(c_white);
    
    elemento_intro.draw(MEIO_X, MEIO_Y, typist_intro);
    
    if (typist_intro.get_state() >= 1) 
    {
        elemento_continuar.draw(MEIO_X, 650);
    }
} 
else if (estado == ESTADO.JOGANDO or estado == ESTADO.AGUARDANDO_SAIDA) 
{
    elemento_hud.draw(MEIO_X, 50);
}