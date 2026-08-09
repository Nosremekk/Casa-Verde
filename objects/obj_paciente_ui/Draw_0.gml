draw_set_color(#141210);
draw_rectangle(0, 0, TELA_W, TELA_H, false);
draw_set_color(c_white);

draw_set_alpha(alpha_ui);
draw_set_alpha(1);

var _y_header = 110;
var _y_texto = 45;
var _y_barra = 65;
var _altura_barra = 12;

var _txt_caixa = "[scale, 1.2][c_silver]CAIXA:[/c] [c_yellow]$" + string(round(hud_caixa)) + "[/c]";
scribble(_txt_caixa).align(fa_left, fa_middle).draw(60, _y_texto + 10);

var _largura_barra_oc = 250;
var _esq_oc = MEIO_X - (_largura_barra_oc / 2);
var _dir_oc = MEIO_X + (_largura_barra_oc / 2);

var _pct_oc = clamp(hud_ocupacao / global.ocupacao_limiar, 0, 1);

var _txt_oc = "[scale, 1.2][c_silver]OCUPAÇÃO:[/c] " + string(round(hud_ocupacao)) + " / " + string(global.ocupacao_limiar);
if (_pct_oc > 0.8) 
{
    _txt_oc = "[shake][c_red]" + _txt_oc + "[/c][/shake]"; 
}
scribble(_txt_oc).align(fa_center, fa_bottom).draw(MEIO_X, _y_texto);

draw_set_color(c_dkgray);
draw_rectangle(_esq_oc, _y_barra, _dir_oc, _y_barra + _altura_barra, false);

var _cor_oc = merge_color(c_white, c_red, _pct_oc);
draw_set_color(_cor_oc);
draw_rectangle(_esq_oc, _y_barra, _esq_oc + (_largura_barra_oc * _pct_oc), _y_barra + _altura_barra, false);
draw_set_color(c_white);

var _largura_barra_cred = 200;
var _esq_cred = TELA_W - 330;
var _dir_cred = _esq_cred + _largura_barra_cred;

var _pct_cred = clamp(hud_credibilidade / 100, 0, 1);

var _txt_cred = "[scale, 1.2][c_silver]CREDIBILIDADE[/c]";
if (_pct_cred < 0.3) 
{
    _txt_cred = "[pulse][c_red]" + _txt_cred + "[/c][/pulse]"; 
}
scribble(_txt_cred).align(fa_center, fa_bottom).draw(_esq_cred + (_largura_barra_cred / 2), _y_texto);

draw_set_color(c_dkgray);
draw_rectangle(_esq_cred, _y_barra, _dir_cred, _y_barra + _altura_barra, false);

var _cor_cred = merge_color(c_red, c_lime, _pct_cred);
draw_set_color(_cor_cred);
draw_rectangle(_esq_cred, _y_barra, _esq_cred + (_largura_barra_cred * _pct_cred), _y_barra + _altura_barra, false);
draw_set_color(c_white);

var _raio = 24;
var _cx = TELA_W - 60;
var _cy = _y_header / 2;
var _pct = tempo_restante / tempo_maximo;

draw_set_color(c_dkgray);
draw_circle(_cx, _cy, _raio, false);

if (_pct > 0)
{
    if (tempo_restante > 15)
    {
        draw_set_color(c_white);
    }
    else
    {
        draw_set_color(c_red);
    }
    
    draw_primitive_begin(pr_trianglefan);
    draw_vertex(_cx, _cy);
    
    var _passos = 32;
    
    for (var i = 0; i <= _passos; i++)
    {
        var _f = i / _passos;
        var _ang = 90 - (360 * _pct * _f);
        draw_vertex(_cx + lengthdir_x(_raio, _ang), _cy + lengthdir_y(_raio, _ang));
    }
    
    draw_primitive_end();
}

draw_set_color(c_silver);
draw_circle(_cx, _cy, _raio + 2, true);
draw_set_color(c_white);

draw_set_color(c_dkgray);
draw_line(40, _y_header, TELA_W - 40, _y_header);
draw_set_color(c_white);

elemento_criterio.draw(MEIO_X, 135);

var _pos_y_ficha = 380 + anim_y_offset; 

draw_set_alpha(anim_alpha * 0.4);
draw_set_color(c_black);
draw_rectangle(MEIO_X - 310, _pos_y_ficha - 160, MEIO_X + 310, _pos_y_ficha + 160, false);

draw_set_alpha(anim_alpha);
draw_set_color(#a68a61);
draw_rectangle(MEIO_X - 300, _pos_y_ficha - 150, MEIO_X + 300, _pos_y_ficha + 150, false);

draw_set_color(#665236); 
draw_rectangle(MEIO_X - 300, _pos_y_ficha - 150, MEIO_X + 300, _pos_y_ficha + 150, true);
draw_set_color(c_white);

var _y_texto_inicio = _pos_y_ficha - 130; 

if (estado_ui == "ficha")
{
    elemento_ficha.blend(c_white, anim_alpha).draw(MEIO_X, _y_texto_inicio);
}
else if (estado_ui == "apelo")
{
    elemento_ficha.blend(c_white, anim_alpha).draw(MEIO_X, _y_texto_inicio, typist_apelo);
}

draw_set_alpha(1);