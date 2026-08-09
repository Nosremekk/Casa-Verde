if (tempo_restante > 0)
{
    tempo_restante -= delta_time / 1000000;
}
        
if (tempo_restante <= 0)
{
    tempo_restante = 0;
    
    var _pacientes_perdidos = global.pacientes_maximos - global.pacientes_atendidos;
    if (_pacientes_perdidos > 0)
    {
        var _perda_cred = _pacientes_perdidos * 5;
        global.credibilidade -= _perda_cred;
        array_push(global.alertas_dia, "[#8a1212]O expediente acabou! " + string(_pacientes_perdidos) + " pacientes não foram avaliados (-" + string(_perda_cred) + " Credibilidade).[/c]");
    }
    
    aplicar_taxas_diarias(); 
    
    instance_create_layer(0, 0, layer, obj_relatorio);
    instance_destroy(obj_carimbo);
    instance_destroy();
}

anim_y_offset = lerp(anim_y_offset, 0, 0.15); 
anim_alpha = lerp(anim_alpha, 1, 0.15);       

if (estado_ui == "apelo" and typist_apelo.get_state() == 1)
{
    if (not instance_exists(obj_carimbo))
    {
        var _pos_y = 620;
        
        var _btn_liberar = instance_create_layer(MEIO_X - 300, _pos_y, "Instances", obj_carimbo);
        _btn_liberar.texto = "LIBERAR";
        _btn_liberar.decisao = false;
        _btn_liberar.cor_base = #77b87c;
        _btn_liberar.cor_hover = #529658;
        
        var _btn_internar = instance_create_layer(MEIO_X + 300, _pos_y, "Instances", obj_carimbo);
        _btn_internar.texto = "INTERNAR";
        _btn_internar.decisao = true;
        _btn_internar.cor_base = #b87777;
        _btn_internar.cor_hover = #965252;
    }
}

y = lerp(y, y_destino, 0.1);
alpha_ui = lerp(alpha_ui, alpha_destino, 0.1);

hud_caixa = lerp(hud_caixa, global.dinheiro_casa_verde, 0.1);
hud_ocupacao = lerp(hud_ocupacao, global.ocupacao_casa_verde, 0.1);
hud_credibilidade = lerp(hud_credibilidade, global.credibilidade, 0.1);