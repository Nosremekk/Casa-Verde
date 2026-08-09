var _w = (largura / 2) * escala;
var _h = (altura / 2) * escala;

if (sombra_offset > 0)
{
    draw_set_alpha(0.3);
    draw_set_color(c_black);
    draw_rectangle(x - _w + sombra_offset, y - _h + sombra_offset, x + _w + sombra_offset, y + _h + sombra_offset, false);
    draw_set_alpha(1.0);
}

draw_set_color(cor_fundo);
draw_rectangle(x - _w, y - _h, x + _w, y + _h, false);

draw_set_color(cor_borda);
draw_rectangle(x - _w, y - _h, x + _w, y + _h, true);

draw_set_color(c_white);

if (elemento_texto != undefined) 
{
    elemento_texto.transform(escala, escala, 0).draw(x, y);
}