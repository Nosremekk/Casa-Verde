y = lerp(y, y_alvo, 0.15);

var _mouse_em_cima = position_meeting(mouse_x, mouse_y, id);

if (_mouse_em_cima and not hover) 
{
    efeito_sonoro(sfx_clique_botao, 1, 0.2, 0); 
    hover = true;
} 
else if (not _mouse_em_cima) 
{
    hover = false;
}