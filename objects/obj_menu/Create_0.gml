var _titulo = "";
elemento_titulo = scribble(_titulo);

estado_menu = "principal"; 

opcoes_principal = ["INICIAR", "CONFIGURAÇÕES", "INFORMAÇÕES", "SAIR"];
opcoes_suporte = ["GITHUB", "ITCH.IO", "NONEJAM 13", "VOLTAR"];

quantidade_opcoes = array_length(opcoes_principal);
opcao_hover = -1;
opcao_hover_anterior = -1; 
trava_clique = false; 

menu_x = 640; 
menu_y = 420; 
espacamento_y = 70; 

largura_hitbox = 400; 
altura_hitbox = 45;

largura_slider = 250;

tempo_fundo = 0;