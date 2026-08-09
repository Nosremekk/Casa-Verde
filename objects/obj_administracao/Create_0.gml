depth = -200;
anim_y_offset = room_height;
estado_animacao = ESTADO.ENTRANDO;

papel_w = 700;
papel_h = 550;
papel_x = MEIO_X - (papel_w / 2);
papel_y = MEIO_Y - (papel_h / 2);

efeito_sonoro(sfx_papel_desliza, 1, 0.1, 0);

global.bonus_tempo = 0; 

atualizar_loja = function() 
{
    var _txt_cab = "[fa_center][scale, 1.5][#2b1d0f]DESPACHOS DA ADMINISTRAÇÃO[/c][/scale]\n";
    _txt_cab += "[scale, 0.9][#5c4a3d]Fundo Atual: [#38543d]$" + string(global.dinheiro_casa_verde) + "[/c] | Ocupação: [#5c4a3d]" + string(global.ocupacao_casa_verde) + "/" + string(global.ocupacao_limiar) + "[/c][/scale]";
    
    elemento_cabecalho = scribble(_txt_cab).wrap(papel_w - 40);

    var _txt_loja = "[fa_left][scale, 1.1][#2b1d0f]1. Expansão das Alas (Custo: $100)[/c][/scale]\n";
    _txt_loja += "[#5c4a3d]Solicitar construção de novos leitos (+5 Limite de Ocupação).[/c]\n";
    
    if (global.dinheiro_casa_verde >= 100) 
    {
        _txt_loja += "[#38543d][region,up_camas] AUTORIZAR ORDEM [/region][/c]\n\n";
    }
    else 
    {
        _txt_loja += "[#8a1212][ VERBA INSUFICIENTE ][/c]\n\n";
    }

    _txt_loja += "[scale, 1.1][#2b1d0f]2. Relações Públicas (Custo: $60)[/c][/scale]\n";
    _txt_loja += "[#5c4a3d]Financiar jornais para acalmar o povo (+15 Credibilidade).[/c]\n";
    
    if (global.dinheiro_casa_verde >= 60 and global.credibilidade < 100) 
    {
        _txt_loja += "[#38543d][region,up_rep] AUTORIZAR ORDEM [/region][/c]\n\n";
    }
    else if (global.credibilidade >= 100) 
    {
        _txt_loja += "[#2b1d0f][ REPUTAÇÃO MÁXIMA ][/c]\n\n"; 
    }
    else 
    {
        _txt_loja += "[#8a1212][ VERBA INSUFICIENTE ][/c]\n\n";
    }

    _txt_loja += "[scale, 1.1][#2b1d0f]3. Guardas Extras (Custo: $40)[/c][/scale]\n";
    _txt_loja += "[#5c4a3d]Pagar extras para conterem a fila (+15s no relógio de hoje).[/c]\n";
    
    if (global.dinheiro_casa_verde >= 40) 
    {
        _txt_loja += "[#38543d][region,up_tempo] AUTORIZAR ORDEM [/region][/c]\n\n";
    }
    else 
    {
        _txt_loja += "[#8a1212][ VERBA INSUFICIENTE ][/c]\n\n";
    }
    
    elemento_loja = scribble(_txt_loja).wrap(papel_w - 80);
    
    var _txt_inicio = "[fa_center][scale, 1.1][#2b1d0f]_______________________________________\n[region,iniciar]Assinar e Iniciar Triagens[/region][/c][/scale]";
    elemento_inicio = scribble(_txt_inicio);
}

atualizar_loja();
hover_atual = "";


