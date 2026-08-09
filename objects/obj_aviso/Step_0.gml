if (mouse_check_button_pressed(mb_left)) 
{
    if (typist_aviso.get_state() < 1) 
    {
        typist_aviso.skip();
    } 
    else 
    {
        efeito_sonoro(sfx_clique_botao, 1, 0.1, 0);
        IniciarTransicao(rm_menu); 
    }
}