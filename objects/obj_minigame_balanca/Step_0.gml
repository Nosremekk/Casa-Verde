if (estado == ESTADO.ENTRANDO)
{
    anim_y_offset = lerp(anim_y_offset, 0, 0.1);
    
    if (anim_y_offset < 1)
    {
        anim_y_offset = 0;
        estado = ESTADO.INTRO;
        efeito_sonoro(sfx_papel_desliza, 1, 0.1, 0); 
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
else if (estado == ESTADO.INTRO)
{
    if (mouse_check_button_pressed(mb_left))
    {
        if (typist_intro.get_state() < 1)
        {
            typist_intro.skip();
        }
        else
        {
            estado = ESTADO.JOGANDO;
            efeito_sonoro(sfx_clique_botao, 1, 0.1, 0);
        }
    }
}
else if (estado == ESTADO.JOGANDO)
{
    if (mouse_check_button_pressed(mb_left))
    {
        var _tamanho = array_length(zonas_texto);
        
        for (var i = 0; i < _tamanho; i++)
        {
            var _z = zonas_texto[i];
            
            if (point_in_rectangle(mouse_x, mouse_y, _z[1], _z[2] + anim_y_offset, _z[1] + _z[3], _z[2] + _z[4] + anim_y_offset))
            {
                linha_arrastando = true;
                zona_inicio = _z[0];
                
                if (_z[1] < 640) 
                { 
                    pos_inicio_x = _z[1] + _z[3]; 
                } 
                else 
                { 
                    pos_inicio_x = _z[1]; 
                }
                
                pos_inicio_y = _z[2] + (_z[4] / 2);
                efeito_sonoro(sfx_clique_botao, 1.2, 0.1, 0); 
                break;
            }
        }
    }
    
    if (linha_arrastando and mouse_check_button_released(mb_left))
    {
        linha_arrastando = false;
        var _zona_destino = -1;
        var _pos_fim_x = 0;
        var _pos_fim_y = 0;
        
        var _tamanho = array_length(zonas_texto);
        
        for (var i = 0; i < _tamanho; i++)
        {
            var _z = zonas_texto[i];
            
            if (point_in_rectangle(mouse_x, mouse_y, _z[1], _z[2] + anim_y_offset, _z[1] + _z[3], _z[2] + _z[4] + anim_y_offset))
            {
                _zona_destino = _z[0];
                
                if (_z[1] < 640) 
                { 
                    _pos_fim_x = _z[1] + _z[3]; 
                }
                else 
                { 
                    _pos_fim_x = _z[1]; 
                }
                
                _pos_fim_y = _z[2] + (_z[4] / 2);
                break;
            }
        }
        
        if (_zona_destino != -1 and _zona_destino != zona_inicio)
        {
            var _acertou = false;
            var _indice_acerto = -1;
            
            var _tam_gabarito = array_length(gabarito);
            
            for (var j = 0; j < _tam_gabarito; j++)
            {
                var _par = gabarito[j];
                
                if ((_par[0] == zona_inicio and _par[1] == _zona_destino) or (_par[1] == zona_inicio and _par[0] == _zona_destino))
                {
                    _acertou = true;
                    _indice_acerto = j;
                    break;
                }
            }
            
            if (_acertou)
            {
                var _ja_encontrou = array_contains(pares_encontrados, _indice_acerto);
                
                if (not _ja_encontrou)
                {
                    array_push(pares_encontrados, _indice_acerto);
                    conexoes_feitas += 1;
                    array_push(linhas_descobertas, [pos_inicio_x, pos_inicio_y, _pos_fim_x, _pos_fim_y]);
                    
                    efeito_sonoro(sfx_assinar_relatorio, 1.5, 0.1, 0); 
                    efeito_sonoro(sfx_impacto_sucesso, 1, 0.2, 0); 
                }
                else
                {
                    array_push(linhas_erro, [pos_inicio_x, pos_inicio_y, mouse_x, mouse_y, 1.0]);
                    efeito_sonoro(sfx_texto_digita, 2, -0.2, 0);
                }
            }
            else
            {
                array_push(linhas_erro, [pos_inicio_x, pos_inicio_y, mouse_x, mouse_y, 1.0]);
                efeito_sonoro(sfx_texto_digita, 2, -0.2, 0); 
            }
        }
        else
        {
            array_push(linhas_erro, [pos_inicio_x, pos_inicio_y, mouse_x, mouse_y, 1.0]);
            efeito_sonoro(sfx_texto_digita, 2, -0.2, 0);
        }
    }
    
    for (var i = array_length(linhas_erro) - 1; i >= 0; i--)
    {
        linhas_erro[i][4] -= 0.05;
        
        if (linhas_erro[i][4] <= 0) 
        {
            array_delete(linhas_erro, i, 1);
        }
    }
    
    if (conexoes_feitas >= conexoes_necessarias)
    {
        estado = ESTADO.AGUARDANDO_SAIDA;
        
        global.dinheiro_casa_verde += 20;
        array_push(global.alertas_dia, "[#529658]Fraude desmascarada na acareação. Multa aplicada ao paciente mentiroso (+$20 Caixa).[/c]");
        
        efeito_sonoro(sfx_martelo_juiz, 2, 0.1, 0);
        aplicar_shake(6, 15);
        
        call_later(90, time_source_units_frames, function() { estado = ESTADO.SAINDO; });
    }
}