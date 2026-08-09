var _cor = hover ? cor_hover : cor_base;
draw_sprite_ext(sprite_index, 0, x, y, 1, 1, 0, _cor, 1);

if (elemento_texto == undefined and texto != "")
{
    elemento_texto = scribble("[fa_center][fa_middle]" + texto);
}

if (elemento_texto != undefined)
{
    elemento_texto.draw(x, y);
}