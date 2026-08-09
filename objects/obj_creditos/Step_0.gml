if (mouse_check_button_pressed(mb_left)) 
{
    if (typist.get_state() < 1) 
    {
        typist.skip();
    } 
    else 
    {
        efeito_sonoro(sfx_papel_desliza, 1, 0.1, 0);
        IniciarTransicao(rm_menu);
    }
}