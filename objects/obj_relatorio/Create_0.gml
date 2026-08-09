depth = -200; 

efeito_sonoro(sfx_papel_desliza, 1, 0.1, 0);

anim_y_offset = room_height; 
estado_animacao = ESTADO.ENTRANDO;

typist_cab = scribble_typist();
typist_cab.in(0.5, 0);

typist_dados = scribble_typist();
typist_dados.in(0.5, 0);

typist_obs = scribble_typist();
typist_obs.in(0.5, 0);

papel_w = 700;
papel_h = 640; 
papel_x = MEIO_X - (papel_w / 2);
papel_y = MEIO_Y - (papel_h / 2);

var _txt_cabecalho = "[fa_center][scale, 1.5][#2b1d0f]LIVRO-CAIXA - DIA " + string(global.dia_atual) + "[/c][/scale]\n";
_txt_cabecalho += "[scale, 0.9][#5c4a3d]Asilo de Alienados da Casa Verde[/c][/scale]";
elemento_cabecalho = scribble(_txt_cabecalho).wrap(papel_w - 40);

var _casos_especiais = global.pacientes_atendidos - (global.acertos_dia + global.erros_dia);

var _txt_dados = "[fa_left][#2b1d0f]PACIENTES JULGADOS: " + string(global.pacientes_atendidos) + "[/c]\n";
_txt_dados += "[#2b1d0f]DIAGNÓSTICOS CORRETOS: [#529658]" + string(global.acertos_dia) + "[/c]\n";
_txt_dados += "[#2b1d0f]FALSOS POSITIVOS/NEGATIVOS: [#8a1212]" + string(global.erros_dia) + "[/c]\n";

if (_casos_especiais > 0) 
{
    _txt_dados += "[#2b1d0f]CASOS ESPECIAIS: [c_aqua]" + string(_casos_especiais) + "[/c]\n";
}

_txt_dados += "\n[#2b1d0f]OCUPAÇÃO ATUAL: " + string(global.ocupacao_casa_verde) + " / " + string(global.ocupacao_limiar) + "[/c]\n";
_txt_dados += "[#2b1d0f]SALDO DO TESOURO: [#38543d]$ " + string(global.dinheiro_casa_verde) + "[/c]";

elemento_dados = scribble(_txt_dados).wrap(papel_w - 100);

var _txt_obs = "[fa_center][fa_top]";
if (array_length(global.alertas_dia) > 0) 
{
    _txt_obs += "[scale, 1.2][#2b1d0f]OBSERVAÇÕES DO DIA:[/c][/scale]\n\n";
    for (var i = 0; i < array_length(global.alertas_dia); i++) 
    {
        _txt_obs += "[#5c4a3d]- " + global.alertas_dia[i] + "[/c]\n"; 
    }
} 
else 
{
    _txt_obs += "[#5c4a3d]Nenhum incidente notório reportado pela administração hoje.[/c]";
}
elemento_obs = scribble(_txt_obs).wrap(papel_w - 80);

var _txt_ass = "[fa_center][region,assinar][scale, 1.1][#2b1d0f]_______________________________________\nAssinar: Dr. Simão Bacamarte[/c][/scale][/region]";
elemento_assinatura = scribble(_txt_ass);
hover_assinatura = false;

mus_vol = global.music_volume;