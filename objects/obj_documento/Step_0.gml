if (instance_exists(obj_minigame_ordenar))
{
    if (obj_minigame_ordenar.estado != ESTADO.JOGANDO) 
    {
        exit;
    }
}

escala = lerp(escala, escala_alvo, 0.2);

var _esq = x - (largura / 2);
var _dir = x + (largura / 2);
var _cima = y - (altura / 2);
var _baixo = y + (altura / 2);
var _mouse_sobre = point_in_rectangle(mouse_x, mouse_y, _esq, _cima, _dir, _baixo);

if (_mouse_sobre and not arrastando and not global.arrastando_algo)
{
    cor_borda = c_ltgray;
    escala_alvo = 1.02; 
}
else if (not arrastando)
{
    cor_borda = c_dkgray;
    escala_alvo = 1.0;
}

if (mouse_check_button_pressed(mb_left) and _mouse_sobre)
{
    if (not global.arrastando_algo)
    {
        var _sou_topo = true;
        
        with (obj_documento)
        {
            if (id != other.id and point_in_rectangle(mouse_x, mouse_y, x - (largura / 2), y - (altura / 2), x + (largura / 2), y + (altura / 2)))
            {
                if (depth < other.depth)
                {
                    _sou_topo = false;
                }
            }
        }
        
        if (_sou_topo)
        {
            arrastando = true;
            global.arrastando_algo = true;
            
            offset_x = x - mouse_x;
            offset_y = y - mouse_y;
            
            depth = -1000;
            
            efeito_sonoro(sfx_papel_desliza, 1.2, 0.1, 0); 
            escala_alvo = 1.1; 
            sombra_offset = 12; 
        }
    }
}

if (arrastando)
{
    x = mouse_x + offset_x;
    y = mouse_y + offset_y;
    
    cor_borda = c_white;
    
    if (mouse_check_button_released(mb_left))
    {
        arrastando = false;
        global.arrastando_algo = false;
        cor_borda = c_dkgray;
        
        depth = -y;
        
        efeito_sonoro(sfx_papel_desliza, 0.8, 0.1, 0); 
        escala_alvo = 1.0;
        sombra_offset = 0;
    }
}

if (elemento_texto == undefined and texto != "")
{
    elemento_texto = scribble("[fa_center][fa_middle]" + texto).wrap(largura - 20);
}