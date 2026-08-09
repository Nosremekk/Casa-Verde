var _cor_atual = hover ? cor_hover : cor_base;

draw_sprite_ext(sprite_index, 0, x, y, 1, 1, 0, _cor_atual, 1);

if (elemento_texto == undefined and texto != "")
{
    elemento_texto = scribble("[fa_center][fa_middle][b]" + texto);
}

if (elemento_texto != undefined)
{
    elemento_texto.draw(x, y);
}