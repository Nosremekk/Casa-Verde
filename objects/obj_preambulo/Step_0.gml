if (estado == ESTADO.ENTRANDO) 
{
    if (mouse_check_button_pressed(mb_left)) 
    {
        if (typist_intro.get_state() < 1) 
        {
            typist_intro.skip();
        }
    }
    
    if (typist_intro.get_state() >= 1) 
    {
        estado = ESTADO.PARADO; 
    }
} 
else if (estado == ESTADO.PARADO) 
{
    if (mouse_check_button_pressed(mb_left)) 
    {
        IniciarTransicao(rm_jogo); 
    }
}