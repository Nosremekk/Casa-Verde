var _texto_terminou = (typist.get_state() >= 1);

if (estado == ESTADO.ENTRANDO and _texto_terminou) 
{
    estado = ESTADO.AGUARDANDO_CLIQUE;
}

if (mouse_check_button_pressed(mb_left) or keyboard_check_pressed(vk_space)) 
{
    if (estado == ESTADO.ENTRANDO) 
    {
        typist.skip(); 
    } 
    else if (estado == ESTADO.AGUARDANDO_CLIQUE) 
    {
        estado = ESTADO.SAINDO;
        IniciarTransicao(rm_intertitulo);
    }
}

if (estado == ESTADO.AGUARDANDO_CLIQUE) 
{
    timer_auto++;
    
    if (timer_auto >= tempo_limite) 
    {
        estado = ESTADO.SAINDO;
        IniciarTransicao(rm_intertitulo);
    }
}