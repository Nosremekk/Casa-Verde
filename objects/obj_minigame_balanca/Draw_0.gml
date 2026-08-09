draw_set_alpha(0.9);
draw_set_color(#291512); 
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(1.0);

var _py = anim_y_offset;

var _cor_papel = #a68a61;
var _cor_borda = #665236;

draw_set_alpha(0.4); 
draw_set_color(c_black);
draw_rectangle(30, 90 + _py, 590, 670 + _py, false); 
draw_rectangle(690, 90 + _py, 1250, 670 + _py, false); 
draw_set_alpha(1.0);

draw_set_color(_cor_papel);
draw_rectangle(40, 80 + _py, 580, 660 + _py, false);
draw_rectangle(700, 80 + _py, 1240, 660 + _py, false);

draw_set_color(_cor_borda);
draw_rectangle(40, 80 + _py, 580, 660 + _py, true);
draw_rectangle(700, 80 + _py, 1240, 660 + _py, true);

scribble("[fa_center][scale, 1.1][#2b1d0f]DEPOIMENTO DO PACIENTE[/c]").draw(310, 110 + _py);
scribble("[fa_center][scale, 1.1][#2b1d0f]BOLETIM OFICIAL[/c]").draw(970, 110 + _py);

for (var i = 0; i < array_length(zonas_texto); i++) 
{
    var _z = zonas_texto[i];
    
    var _largura_maxima = _z[3] - 40; 
    
    var _texto_base = "[fa_left][fa_top][scale, 0.8][#2b1d0f]" + _z[5];
    
    scribble(_texto_base).wrap(_largura_maxima).draw(_z[1] + 20, (_z[2] + _py) + 10);
    
    if (i != 4 and i != 9) 
    {
        draw_set_color(#8c724e);
        draw_set_alpha(0.3);
        draw_line(_z[1] + 20, (_z[2] + _z[4] + _py) - 5, _z[1] + _z[3] - 20, (_z[2] + _z[4] + _py) - 5);
        draw_set_alpha(1.0);
    }
}

draw_set_color(#8a1212); 
for (var i = 0; i < array_length(linhas_descobertas); i++) 
{
    var _l = linhas_descobertas[i];
    draw_line_width(_l[0], _l[1] + _py, _l[2], _l[3] + _py, 5);
}

if (linha_arrastando) 
{
    draw_line_width(pos_inicio_x, pos_inicio_y + _py, mouse_x, mouse_y, 4);
}

for (var i = 0; i < array_length(linhas_erro); i++) 
{
    var _e = linhas_erro[i];
    var _alpha_erro = _e[4];
    
    draw_set_alpha(_alpha_erro);
    draw_set_color(#451b1b);
    
    var _tremor = 4 * _alpha_erro; 
    var _x1 = _e[0] + random_range(-_tremor, _tremor);
    var _y1 = _e[1] + _py + random_range(-_tremor, _tremor);
    var _x2 = _e[2] + random_range(-_tremor, _tremor);
    var _y2 = _e[3] + _py + random_range(-_tremor, _tremor);
    
    draw_line_width(_x1, _y1, _x2, _y2, 4);
    draw_set_alpha(1); 
    draw_set_color(c_white);
}