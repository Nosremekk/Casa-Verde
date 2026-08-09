x_destino = room_width / 2;
y_destino = room_height / 2;

x = x_destino;
y = room_height + 400;

alpha_ui = 0;
alpha_destino = 1;

hud_caixa = global.dinheiro_casa_verde;
hud_ocupacao = global.ocupacao_casa_verde;
hud_credibilidade = global.credibilidade;

fila_de_hoje = carregar_fila_diaria(global.dia_atual);
global.pacientes_maximos = array_length(fila_de_hoje);
paciente_atual = fila_de_hoje[global.pacientes_atendidos];

var _regra_hoje = global.regras_dias[global.dia_atual];
var _texto_criterio = "[fa_center][fa_top][scale, 1.4][c_white]" + _regra_hoje.dia_nome + "[/c]\n[scale, 1.05][c_silver]" + _regra_hoje.descricao + "[/c]";
elemento_criterio = scribble(_texto_criterio).wrap(950); 

tempo_maximo = max(30, 60 - (global.dia_atual * 3)) + global.bonus_tempo; 
tempo_restante = tempo_maximo;
estado_ui = "ficha"; 

anim_y_offset = 400; 
anim_alpha = 0;      

typist_apelo = scribble_typist();
typist_apelo.in(0.5, 0);

aplicar_taxas_diarias = function()
{
    var _custo_base = 10; 
    var _custo_pacientes = global.ocupacao_casa_verde * 2; 
    var _custo_total = _custo_base + _custo_pacientes;
    
    global.dinheiro_casa_verde -= _custo_total;

    var _desgaste_cred = 5 + global.dia_atual; 
    global.credibilidade -= _desgaste_cred;
    
    array_push(global.alertas_dia, "[#8b7355]Custos de operação da Casa Verde deduzidos: [#8a1212]-$" + string(_custo_total) + "[/c].[/c]");
    array_push(global.alertas_dia, "[#8b7355]O povo de Itaguaí murmura contra o asilo. Desgaste de reputação: [#8a1212]-" + string(_desgaste_cred) + " Credibilidade[/c].[/c]");
}

atualizar_textos = function()
{
    var _classe_formatada = "";
    switch (paciente_atual.classe_social)
    {
        case "nobre": _classe_formatada = "Nobreza"; break;
        case "medio": _classe_formatada = "Classe Média"; break;
        case "pobre": _classe_formatada = "Classe Baixa"; break;
        default: _classe_formatada = "Desconhecida"; break;
    }

    var _texto = "[fa_center][fa_top][scale, 1.8][#2b1d0f]" + paciente_atual.nome + "[/c][/scale]\n";
    _texto += "[scale, 0.8][#5c4a3d] --- PRONTUÁRIO OFICIAL ---[/c][/scale]\n";
    _texto += "[scale, 0.9][#8b7355]Origem: " + _classe_formatada + "[/c][/scale]\n\n";
    _texto += "[scale, 1.2][#591e1e]MOTIVO DA APREENSÃO:[/c][/scale]\n[#2b1d0f]" + paciente_atual.denuncia + "[/c]";
    
    elemento_ficha = scribble(_texto).wrap(540);
}

atualizar_textos();

ouvir_apelo = function()
{
    estado_ui = "apelo";
    
    anim_y_offset = 400;
    anim_alpha = 0;
    
    var _pergunta = paciente_atual.falas_interrogatorio[0].pergunta;
    var _resposta = paciente_atual.falas_interrogatorio[0].resposta;
    
    var _texto_dialogo = "[fa_center][fa_top][#591e1e]Dr. Bacamarte:[/c]\n[#2b1d0f]" + _pergunta + "[/c]\n\n";
    _texto_dialogo += "[#4a3b2c]" + paciente_atual.nome + ":[/c]\n[shake][#2b1d0f]" + _resposta + "[/c][/shake]";
    
    elemento_ficha = scribble(_texto_dialogo).wrap(540);
    
    instance_destroy(obj_carimbo);
}

gerar_botoes = function()
{
    instance_destroy(obj_carimbo);
    var _pos_y = TELA_H - 100;
    
    if (global.dia_atual == 10) 
    {
        criar_botao(MEIO_X, _pos_y, "INTERNAR", true, #b87777, #965252);
    }
    else 
    {
        criar_botao(MEIO_X - 300, _pos_y, "LIBERAR", false, #77b87c, #529658);
        criar_botao(MEIO_X, _pos_y, "OUVIR O PACIENTE", "ouvir", #e3b04b, #c29336);
        criar_botao(MEIO_X + 300, _pos_y, "INTERNAR", true, #b87777, #965252);
    }
}

gerar_botoes();

avancar_fila = function()
{
    global.pacientes_atendidos++;
    
    if (global.pacientes_atendidos >= global.pacientes_maximos)
    {
        aplicar_taxas_diarias(); 
        if (global.dia_atual != 10) 
        {
            instance_create_layer(0, 0, layer, obj_relatorio);
        }
        else 
        {
            IniciarTransicao(rm_epilogo);    
        }
        
        instance_destroy(obj_carimbo);
        instance_destroy();
    }
    else
    {
        paciente_atual = fila_de_hoje[global.pacientes_atendidos];
        estado_ui = "ficha";
        typist_apelo.reset();
        
        anim_y_offset = 400;
        anim_alpha = 0;
        
        atualizar_textos();
        gerar_botoes();
    }
}