draw_set_alpha(0.9);
draw_set_color(#291512); 
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(1.0);

var _py_c = y_cima + anim_y_offset;
var _py_b = y_baixo + anim_y_offset;

if (estado == ESTADO.INTRO) 
{
    draw_set_color(#080504);
    draw_set_alpha(0.85); 
    draw_rectangle(0, 0, TELA_W, TELA_H, false);
    draw_set_alpha(1); 
    
    elemento_intro.draw(MEIO_X, MEIO_Y, typist_intro);
    
    if (typist_intro.get_state() >= 1) 
    {
        elemento_continuar.draw(MEIO_X, 650);
    }
}
else 
{
    var _cor_papel_cima = #b59b72; 
    var _cor_papel_baixo = #a68a61; 
    var _cor_borda = #665236;

    draw_set_alpha(0.4);
    draw_set_color(c_black);
    draw_rectangle(x_cima + 10, _py_c + 10, x_cima + w_cima + 10, _py_c + h_cima + 10, false);
    draw_rectangle(x_baixo + 10, _py_b + 10, x_baixo + w_baixo + 10, _py_b + h_baixo + 10, false);
    draw_set_alpha(1.0);

    draw_set_color(_cor_papel_cima);
    draw_rectangle(x_cima, _py_c, x_cima + w_cima, _py_c + h_cima, false);
    draw_set_color(_cor_papel_baixo);
    draw_rectangle(x_baixo, _py_b, x_baixo + w_baixo, _py_b + h_baixo, false);

    draw_set_color(_cor_borda);
    draw_rectangle(x_cima, _py_c, x_cima + w_cima, _py_c + h_cima, true);
    draw_rectangle(x_cima + 4, _py_c + 4, x_cima + w_cima - 4, _py_c + h_cima - 4, true);
    
    draw_rectangle(x_baixo, _py_b, x_baixo + w_baixo, _py_b + h_baixo, true);
    draw_rectangle(x_baixo + 4, _py_b + 4, x_baixo + w_baixo - 4, _py_b + h_baixo - 4, true);

    elem_cima.draw(x_cima + 40, _py_c + 20);
    elem_baixo.draw(x_baixo + 40, _py_b + 30);

    if (estado == ESTADO.JOGANDO or estado == ESTADO.AGUARDANDO_SAIDA)
    {
        var _largura_barra = 600;
        var _px = MEIO_X - (_largura_barra / 2);
        var _py_barra = 650 + anim_y_offset;
        
        var _pct = tempo_atual / tempo_maximo;
        var _cor_barra = (_pct > 0.3) ? #8f7756 : #8a1212; 
        
        draw_set_color(#1a0e0c);
        draw_rectangle(_px, _py_barra, _px + _largura_barra, _py_barra + 15, false);
        draw_set_color(_cor_barra);
        draw_rectangle(_px, _py_barra, _px + (_largura_barra * _pct), _py_barra + 15, false);
        
        draw_set_color(#e6d5b8);
        elemento_tempo_titulo.draw(MEIO_X, _py_barra - 20);
        
        var _txt_hud = string(array_length(alvos_encontrados)) + "/3 Inconsistências  |  Erros: ";
        var _txt_erros = "";
        
        for (var e = 0; e < erros_limite; e++) 
        {
            if (e < erros_cometidos) 
            {
                _txt_erros += "[#8a1212]X [/c]";
            }
            else 
            {
                _txt_erros += "[#5c4a3d]O [/c]";
            }
        }
        
        scribble("[fa_center][scale, 0.9]" + _txt_hud + _txt_erros).draw(MEIO_X, 30);
    }

    if (regiao_hover != undefined and estado == ESTADO.JOGANDO) 
    {
        window_set_cursor(cr_handpoint);
    }
    else 
    {
        window_set_cursor(cr_default);
    }

    draw_set_color(#8a1212); 
    for (var i = 0; i < array_length(marcas_sucesso); i++) 
    {
        var _mx = marcas_sucesso[i][0];
        var _my = marcas_sucesso[i][1];
        draw_line_width(_mx - 40, _my + 8, _mx + 40, _my - 8, 6);
        draw_line_width(_mx - 30, _my + 4, _mx + 35, _my - 2, 3);
    }
    draw_set_color(c_white);

    for (var i = 0; i < array_length(linhas_erro); i++) 
    {
        var _e = linhas_erro[i];
        var _alpha = _e[2];
        
        draw_set_alpha(_alpha);
        draw_set_color(#451b1b);
        
        var _tremor = 5 * _alpha; 
        var _x = _e[0] + random_range(-_tremor, _tremor);
        var _y = _e[1] + random_range(-_tremor, _tremor);
        
        draw_line_width(_x - 15, _y - 15, _x + 15, _y + 15, 4);
        draw_line_width(_x - 15, _y + 15, _x + 15, _y - 15, 4);
        
        draw_set_alpha(1);
        draw_set_color(c_white);
    }
}