var _dados = obter_diario(global.dia_atual);

estado = ESTADO.ENTRANDO;

var _formatacao = "[fa_center][fa_middle][c_silver][scale, 1.2]";
elemento_texto = scribble(_formatacao + _dados.texto).wrap(800);

typist = scribble_typist();
typist.in(_dados.velocidade_typist, 0);

elemento_continuar = scribble("[fa_center][fa_middle][c_dkgray]Clique para fechar as anotações[/c]");

timer_auto = 0;
if (global.dia_atual >= 9) tempo_limite = 60 * 14;
    else tempo_limite = 60*5;