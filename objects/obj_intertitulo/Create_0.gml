var _regra = global.regras_dias[global.dia_atual]; 

var _texto = "[fa_center][fa_middle][scale, 2]" + _regra.dia_nome + "\n\n[scale, 1.2][c_gray]" + _regra.descricao + "[/c]";
elemento_texto = scribble(_texto).wrap(800);

estado = ESTADO.ENTRANDO; 
alpha_texto = 0;
tempo_espera = 120;