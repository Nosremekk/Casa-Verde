var _txt = "[fa_center][fa_middle][scale, 1.5][#e6d5b8]AVISO E CRÉDITOS DE TERCEIROS[/c][/scale]\n\n";
_txt += "[scale, 1.1][c_silver]Este jogo é uma adaptação interativa da obra 'O Alienista', de Machado de Assis.\n\n";
_txt += "[#a68a61]ÁUDIO E MÚSICA (Domínio Público):[/c]\n";
_txt += "- Efeitos Sonoros retirados da plataforma Freesound.org\n";
_txt += "- Trilha Sonora: Sonata No. 1 in G minor - BWV 1001 complete (J.S. Bach)\n";
_txt += "Disponibilizado via jsbach.net/midi/midi_solo_violin.html[/c][/scale]";

elemento_aviso = scribble(_txt).wrap(900);
typist_aviso = scribble_typist();
typist_aviso.in(0.4, 0);

elemento_continuar = scribble("[fa_center][fa_middle][c_dkgray]Clique para continuar[/c]");