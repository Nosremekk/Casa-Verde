if (!mouse_check_button(mb_left)) 
{
    trava_clique = false;
}

opcao_hover_anterior = opcao_hover; 
opcao_hover = -1; 

var _mouse_clicou = mouse_check_button_pressed(mb_left);
var _mouse_segurando = mouse_check_button(mb_left); 

for (var i = 0; i < quantidade_opcoes; i++) 
{
    var _bx = menu_x;
    var _by = menu_y + (i * espacamento_y);
    
    var _esq = _bx - (largura_hitbox / 2);
    var _dir = _bx + (largura_hitbox / 2);
    var _cima = _by - (altura_hitbox / 2);
    var _baixo = _by + (altura_hitbox / 2);
    
    if (point_in_rectangle(mouse_x, mouse_y, _esq, _cima, _dir, _baixo)) 
    {
        opcao_hover = i; 
        
        if (estado_menu == "configuracoes" and (i == 0 or i == 1 or i == 2)) 
        {
            if (_mouse_segurando and not trava_clique) 
            {
                var _esq_slider = _bx - (largura_slider / 2);
                var _valor_calculado = (mouse_x - _esq_slider) / largura_slider;
                _valor_calculado = clamp(_valor_calculado, 0, 1); 
                
                if (i == 0) global.master_volume = _valor_calculado;
                if (i == 1) global.music_volume = _valor_calculado;
                if (i == 2) global.sfx_volume = _valor_calculado;
            }
        }
        
        if (_mouse_clicou and not trava_clique) 
        { 
            if (estado_menu == "principal") 
            {
                efeito_sonoro(sfx_clique_botao, 1, 0.1, 0); 
                
                switch(i) 
                {
                    case 0:  
                        init_globais(); 
                        IniciarTransicao(rm_preambulo); 
                        break;
                    case 1: 
                        estado_menu = "configuracoes"; 
                        quantidade_opcoes = 4; 
                        trava_clique = true; 
                        break;
                    case 2: 
                        estado_menu = "suporte"; 
                        quantidade_opcoes = array_length(opcoes_suporte); 
                        trava_clique = true; 
                        break;
                    case 3: 
                        game_end(); 
                        break;
                }
            }
            else if (estado_menu == "configuracoes" and i == 3) 
            {
                efeito_sonoro(sfx_clique_botao, 1, 0.1, 0); 
                estado_menu = "principal"; 
                quantidade_opcoes = array_length(opcoes_principal); 
                trava_clique = true; 
            }
            else if (estado_menu == "suporte") 
            {
                efeito_sonoro(sfx_clique_botao, 1, 0.1, 0); 
                
                switch(i) 
                {
                    case 0: url_open("https://github.com/Nosremekk/Casa-Verde"); break;
                    case 1: url_open("https://nosremekk.itch.io/"); break;
                    case 2: url_open("https://itch.io/jam/nonejam-13"); break;
                    case 3: 
                        estado_menu = "principal"; 
                        quantidade_opcoes = array_length(opcoes_principal); 
                        trava_clique = true; 
                        break;
                }
            }
        }
    }
}

if (opcao_hover != -1 and opcao_hover != opcao_hover_anterior and not trava_clique) 
{
    efeito_sonoro(sfx_hover_botao, 1, 0.1, 0); 
}

if (opcao_hover != -1) 
{
    window_set_cursor(cr_handpoint);
}
else 
{
    window_set_cursor(cr_default);
}