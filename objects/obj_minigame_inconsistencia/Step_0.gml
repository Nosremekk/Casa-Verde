if (estado == ESTADO.INTRO)
{
    if (mouse_check_button_pressed(mb_left))
    {
        if (typist_intro.get_state() < 1) 
        {
            typist_intro.skip();
        }
        else
        {
            estado = ESTADO.ENTRANDO; 
            efeito_sonoro(sfx_papel_desliza, 1, 0.1, 0); 
        }
    }
}
else if (estado == ESTADO.ENTRANDO)
{
    anim_y_offset = lerp(anim_y_offset, 0, 0.1);
    
    if (anim_y_offset < 1) 
    {
        anim_y_offset = 0;
        estado = ESTADO.JOGANDO;
        efeito_sonoro(sfx_clique_botao, 1, 0.1, 0); 
    }
}
else if (estado == ESTADO.SAINDO)
{
    anim_y_offset = lerp(anim_y_offset, room_height + 100, 0.1);
    
    if (anim_y_offset > room_height)
    {
        IniciarTransicao(rm_jogo); 
        instance_destroy();
    }
}
else if (estado == ESTADO.JOGANDO)
{
    tempo_atual -= 1;
    
    timer_som_relogio++;
    var _frequencia_batida = (tempo_atual < 5 * 60) ? 15 : 60; 
    
    if (timer_som_relogio >= _frequencia_batida)
    {
        timer_som_relogio = 0;
        efeito_sonoro(sfx_clique_botao, 0.5, 0.3, 0); 
    }
    
    if (tempo_atual <= 0 or erros_cometidos >= erros_limite)
    {
        estado = ESTADO.AGUARDANDO_SAIDA;
        var _motivo = (tempo_atual <= 0) ? "Tempo esgotado." : "Erros excessivos.";
        
        array_push(global.alertas_dia, "[#8a1212]Falha na auditoria de caso (" + _motivo + ") Documento arquivado com graves erros (-15 Credibilidade).[/c]");
        efeito_sonoro(sfx_impacto_erro, 2, 0.1, 0);
        aplicar_shake(5, 20);
        global.credibilidade -= 15;
        
        call_later(60, time_source_units_frames, function() { estado = ESTADO.SAINDO; });
    }
    
    regiao_hover = elem_baixo.region_detect(x_baixo + 40, y_baixo + anim_y_offset + 30, mouse_x, mouse_y);
    
    if (mouse_check_button_pressed(mb_left))
    {
        if (point_in_rectangle(mouse_x, mouse_y, x_baixo, y_baixo + anim_y_offset, x_baixo + w_baixo, y_baixo + h_baixo + anim_y_offset))
        {
            if (regiao_hover != undefined)
            {
                var _eh_gabarito = array_contains(caso_atual.gabarito, regiao_hover);
                var _ja_encontrou = array_contains(alvos_encontrados, regiao_hover);
                
                if (_eh_gabarito and not _ja_encontrou)
                {
                    array_push(alvos_encontrados, regiao_hover);
                    array_push(marcas_sucesso, [mouse_x, mouse_y]); 
                    
                    efeito_sonoro(sfx_assinar_relatorio, 1.5, 0.1, 0);
                    aplicar_shake(2, 5);
                    
                    if (array_length(alvos_encontrados) >= array_length(caso_atual.gabarito))
                    {
                        estado = ESTADO.AGUARDANDO_SAIDA;
                        efeito_sonoro(sfx_impacto_sucesso, 2, 0.1, 0);
                        aplicar_shake(4, 10);
                        
                        global.credibilidade += 15;
                        array_push(global.alertas_dia, "[#529658]Inconsistência processual evitada! O conselho médico aplaude seu rigor (+15 Credibilidade).[/c]");
                        
                        call_later(90, time_source_units_frames, function() { estado = ESTADO.SAINDO; });
                    }
                }
                else if (not _ja_encontrou)
                {
                    erros_cometidos++;
                    array_push(linhas_erro, [mouse_x, mouse_y, 1.0]);
                    efeito_sonoro(sfx_texto_digita, 2, -0.3, 0); 
                    aplicar_shake(2, 5);
                }
            }
            else
            {
                erros_cometidos++;
                array_push(linhas_erro, [mouse_x, mouse_y, 1.0]);
                efeito_sonoro(sfx_texto_digita, 2, -0.3, 0);
                aplicar_shake(2, 5);
            }
        }
    }
    
    for (var i = array_length(linhas_erro) - 1; i >= 0; i--)
    {
        linhas_erro[i][2] -= 0.05;
        if (linhas_erro[i][2] <= 0) array_delete(linhas_erro, i, 1);
    }
}