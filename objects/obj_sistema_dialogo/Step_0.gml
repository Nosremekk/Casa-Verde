if (estado_animacao == ESTADO.ENTRANDO) 
{
    anim_y_offset = lerp(anim_y_offset, 0, 0.1); 
    if (anim_y_offset < 1) 
    {
        anim_y_offset = 0;
        estado_animacao = ESTADO.PARADO;
        
        efeito_sonoro(sfx_martelo_juiz, 2, 0.05, 0); 
    }
} 
else if (estado_animacao == ESTADO.SAINDO) 
{
    anim_y_offset = lerp(anim_y_offset, room_height, 0.1);
    
    if (anim_y_offset > room_height - 10) 
    {
        instance_destroy();
        IniciarTransicao(proxima_sala);
    }
}

if (estado_animacao == ESTADO.PARADO and typist.get_state() < 1) 
{
    timer_som_texto++;
    if (timer_som_texto mod 4 == 0) 
    {
        efeito_sonoro(sfx_texto_digita, 1, 0.1, 0);
    }
}

if (mouse_check_button_pressed(mb_left) and estado_animacao == ESTADO.PARADO) 
{
    if (typist.get_state() < 1) 
    {
        efeito_sonoro(sfx_clique_botao, 1, 0.1, 0);
        typist.skip();
    } 
    else if (typist.get_state() >= 1 and estado_dialogo == "falando") 
    {
        efeito_sonoro(sfx_clique_botao, 1, 0.1, 0);
        estado_dialogo = "aguardando_resposta";
        
        if (registro_alvo != undefined) 
        {
            var _pos_y_inicial = 420; 
            var _espacamento = 90;
            
            for (var i = 0; i < array_length(argumentos_debate); i++) 
            {
                var _btn = instance_create_layer(MEIO_X, _pos_y_inicial + (i * _espacamento), "Instances", obj_botao_resposta);
                
                _btn.texto = "[scale, 0.8]" + argumentos_debate[i].texto + "[/scale]";
                _btn.indice_argumento = i;
                
                _btn.acao = method(_btn, function() {
                    obj_sistema_dialogo.resolver_dia(indice_argumento);
                });
            }
        } 
        else 
        {
            var _btn_ok = instance_create_layer(MEIO_X, 450, "Instances", obj_botao_resposta);
            _btn_ok.texto = "Minha ciência não erra.\n[c_lime](+10 Credibilidade)[/c]  [c_lime](+20 Caixa)[/c]";
            
            _btn_ok.acao = function() {
                obj_sistema_dialogo.resolver_dia(undefined);
            }
        }
    }
}