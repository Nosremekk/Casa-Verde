texto_motivo = global.motivo_game_over;

typist = scribble_typist();
typist.in(0.5, 0);

var _texto_morte = "[fa_center][fa_middle][scale, 2][c_red]O EXPEDIENTE FOI ENCERRADO[/c]\n\n";
_texto_morte += "[scale, 1.2][c_silver]" + texto_motivo;

elemento_morte = scribble(_texto_morte).wrap(900);
elemento_reiniciar = scribble("[fa_center][fa_middle]Clique para tentar novamente");