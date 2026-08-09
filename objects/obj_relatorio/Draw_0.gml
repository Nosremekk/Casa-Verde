draw_set_alpha(0.85);
draw_set_color(#0a0a0a);
draw_rectangle(0, 0, TELA_W, TELA_H, false);
draw_set_alpha(1.0);

var _py = papel_y + anim_y_offset; 

draw_set_alpha(0.3);
draw_set_color(c_black);
draw_rectangle(papel_x + 20, _py + 20, papel_x + papel_w + 20, _py + papel_h + 20, false);
draw_set_alpha(1.0);

draw_set_color(#a68a61); 
draw_rectangle(papel_x, _py, papel_x + papel_w, _py + papel_h, false);

draw_set_color(#665236); 
draw_rectangle(papel_x, _py, papel_x + papel_w, _py + papel_h, true);
draw_rectangle(papel_x + 4, _py + 4, papel_x + papel_w - 4, _py + papel_h - 4, true);

draw_line_width(papel_x + 40, _py + 115, papel_x + papel_w - 40, _py + 115, 2);
draw_line_width(papel_x + 100, _py + 340, papel_x + papel_w - 100, _py + 340, 1); 

elemento_cabecalho.draw(MEIO_X, _py + 50, typist_cab);
elemento_dados.draw(papel_x + 100, _py + 140, typist_dados); 
elemento_obs.draw(MEIO_X, _py + 370, typist_obs); 

if (typist_cab.get_state() >= 1) 
{
    var _py_ass = _py + papel_h - 70;
    
    if (hover_assinatura) 
    {
        elemento_assinatura.blend(#8a1212, 1).draw(MEIO_X, _py_ass);
    } 
    else 
    {
        elemento_assinatura.blend(c_white, 1).draw(MEIO_X, _py_ass);
    }
}