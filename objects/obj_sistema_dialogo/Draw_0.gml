draw_set_alpha(0.85);
draw_set_color(#050505);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(1);

var _margem_x = 80;
var _margem_y = 50 + anim_y_offset; 
var _largura = room_width - (_margem_x * 2);
var _altura_caixa = 260; 

draw_set_color(#120808); 
draw_rectangle(_margem_x, _margem_y, _margem_x + _largura, _margem_y + _altura_caixa, false);

draw_set_color(#8c2b2b); 
draw_rectangle(_margem_x, _margem_y, _margem_x + _largura, _margem_y + _altura_caixa, true);
draw_set_color(c_silver);
draw_rectangle(_margem_x - 2, _margem_y - 2, _margem_x + _largura + 2, _margem_y + _altura_caixa + 2, true);

draw_set_color(c_white);
scribble("[fa_left][scale, 1.2]" + autoridade_atual + " EXIGE RESPOSTAS").draw(_margem_x + 30, _margem_y + 20);

draw_set_color(c_dkgray);
draw_line(_margem_x + 20, _margem_y + 65, _margem_x + _largura - 20, _margem_y + 65);

elemento_fala.draw(_margem_x + 30, _margem_y + 90, typist);

if (typist.get_state() >= 1 and estado_dialogo == "falando" and estado_animacao == ESTADO.PARADO)
{
    var _y_chamada = _margem_y + _altura_caixa + 40;
    scribble("[fa_center][c_aqua]FORMULE SUA DEFESA, BACAMARTE[/c]").draw(room_width / 2, _y_chamada);
}