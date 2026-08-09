if (estado_animacao == ESTADO.ENTRANDO) 
{
    anim_y_offset = lerp(anim_y_offset, 0, 0.08); 
    if (anim_y_offset < 1) 
    {
        anim_y_offset = 0;
        estado_animacao = ESTADO.PARADO;
    }
} 
else if (estado_animacao == ESTADO.SAINDO) 
{
    anim_y_offset = lerp(anim_y_offset, room_height, 0.1);
    global.music_volume = lerp(global.music_volume, mus_vol, .15);
    
    if (anim_y_offset > room_height - 10) 
    {
        global.alertas_dia = []; 
        instance_create_layer(0, 0, "Instances", obj_sistema_dialogo);
        instance_destroy(); 
        global.music_volume = mus_vol;
    }
}

var _py_ass = papel_y + anim_y_offset + papel_h - 70; 
hover_assinatura = false;

if (estado_animacao == ESTADO.PARADO) 
{
    if (typist_cab.get_state() < 1)
    {
        if (mouse_check_button_pressed(mb_left))
        {
            efeito_sonoro(sfx_clique_botao, 1, 0.1, 0); 
            typist_cab.skip();
            typist_dados.skip();
            typist_obs.skip();
        }
    }
    else 
    {
        var _regiao_hover = elemento_assinatura.region_detect(MEIO_X, _py_ass, mouse_x, mouse_y);
        
        if (_regiao_hover == "assinar") 
        {
            hover_assinatura = true;
            window_set_cursor(cr_handpoint);
            
            if (mouse_check_button_pressed(mb_left)) 
            {
                efeito_sonoro(sfx_assinar_relatorio, 2, 0.05, 0);
                efeito_sonoro(sfx_papel_desliza, 1, 0.1, 0);
                
                estado_animacao = ESTADO.SAINDO;
                window_set_cursor(cr_default); 
            }
        } 
        else 
        {
            window_set_cursor(cr_default);
        }
    }
}

global.music_volume = lerp(global.music_volume, 0, .05);