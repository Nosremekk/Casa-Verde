if (mouse_check_button_pressed(mb_left)) 
{
    if (typist.get_state() < 1) 
    {
        typist.skip();
    } 
    else 
    {
        IniciarTransicao(rm_creditos); 
    }
}