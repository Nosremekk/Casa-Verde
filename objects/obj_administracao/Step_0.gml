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
    
    if (anim_y_offset > room_height - 10) 
    {
        instance_create_layer(0, 0, "Instances", obj_paciente_ui);
        instance_destroy(); 
    }
}

hover_atual = "";

if (estado_animacao == ESTADO.PARADO) 
{
    var _py = papel_y + anim_y_offset;
    
    var _hover_loja = elemento_loja.region_detect(papel_x + 60, _py + 120, mouse_x, mouse_y);
    var _hover_inicio = elemento_inicio.region_detect(MEIO_X, _py + papel_h - 70, mouse_x, mouse_y);
    
    if (_hover_loja != undefined) 
    {
        hover_atual = _hover_loja;
    }
    else if (_hover_inicio != undefined) 
    {
        hover_atual = _hover_inicio;
    }
    
    if (hover_atual != "") 
    {
        window_set_cursor(cr_handpoint);
        
        if (mouse_check_button_pressed(mb_left)) 
        {
            if (hover_atual == "up_camas" and global.dinheiro_casa_verde >= 100) 
            {
                global.dinheiro_casa_verde -= 100;
                global.ocupacao_limiar += 5;
                efeito_sonoro(sfx_assinar_relatorio, 1, 0.1, 0);
                atualizar_loja();
            }
            else if (hover_atual == "up_rep" and global.dinheiro_casa_verde >= 60) 
            {
                global.dinheiro_casa_verde -= 60;
                global.credibilidade = clamp(global.credibilidade + 15, -999, 100);
                efeito_sonoro(sfx_assinar_relatorio, 1, 0.1, 0);
                atualizar_loja();
            }
            else if (hover_atual == "up_tempo" and global.dinheiro_casa_verde >= 40) 
            {
                global.dinheiro_casa_verde -= 40;
                global.bonus_tempo += 15;
                efeito_sonoro(sfx_assinar_relatorio, 1, 0.1, 0);
                atualizar_loja();
            }
            else if (hover_atual == "iniciar") 
            {
                efeito_sonoro(sfx_papel_desliza, 1, 0.1, 0);
                estado_animacao = ESTADO.SAINDO;
                window_set_cursor(cr_default);
            }
        }
    } 
    else 
    {
        window_set_cursor(cr_default);
    }
}