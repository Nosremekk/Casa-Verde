draw_set_color(#1a1a1a);
draw_rectangle(0, 0, TELA_W, TELA_H, false);
draw_set_color(c_white);

menu_y = 380; 
menu_x = MEIO_X;

elemento_titulo.draw(MEIO_X, 200);

for (var i = 0; i < quantidade_opcoes; i++)
{
    var _bx = menu_x;
    var _by = menu_y + (i * espacamento_y);
    
    if (estado_menu == "configuracoes" and (i == 0 or i == 1 or i == 2))
    {
        var _titulo_slider = "";
        var _valor_atual = 0;
        
        if (i == 0) 
        { 
            _titulo_slider = "VOLUME GERAL"; 
            _valor_atual = global.master_volume; 
        }
        if (i == 1) 
        { 
            _titulo_slider = "VOLUME DA MÚSICA"; 
            _valor_atual = global.music_volume; 
        }
        if (i == 2) 
        { 
            _titulo_slider = "EFEITOS SONOROS"; 
            _valor_atual = global.sfx_volume; 
        }
        
        var _texto_final = (opcao_hover == i) ? "[c_white]" + _titulo_slider + "[/c]" : "[c_gray]" + _titulo_slider + "[/c]";
        
        scribble("[fa_center][fa_middle]" + _texto_final).draw(_bx, _by - 20);
        
        var _esq_sl = _bx - (largura_slider / 2);
        var _dir_sl = _bx + (largura_slider / 2);
        
        var _preenchimento_x = _esq_sl + (largura_slider * _valor_atual);
        var _y_sl = _by + 10;
        
        draw_set_color(c_dkgray);
        draw_roundrect(_esq_sl, _y_sl - 4, _dir_sl, _y_sl + 4, false);
        
        draw_set_color(c_white);
        draw_roundrect(_esq_sl, _y_sl - 4, _preenchimento_x, _y_sl + 4, false);
        
        draw_circle(_preenchimento_x, _y_sl, 8, false);
    }
    else
    {
        var _texto_base = "";
        
        if (estado_menu == "principal") _texto_base = opcoes_principal[i];
        else if (estado_menu == "suporte") _texto_base = opcoes_suporte[i];
        else if (estado_menu == "configuracoes") _texto_base = "VOLTAR";
        
        var _texto_final = "";
        if (opcao_hover == i)
        {
            _texto_final = "[c_white][scale, 1.2]> " + _texto_base + " <[/c]";
        }
        else
        {
            _texto_final = "[c_gray]" + _texto_base + "[/c]";
        }
        
        scribble("[fa_center][fa_middle]" + _texto_final).draw(_bx, _by);
    }
}