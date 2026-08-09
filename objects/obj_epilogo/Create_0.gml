var _relatorio = "[fa_center][fa_middle][scale, 2]O crepúsculo de um deus[/c]\n\n";
_relatorio += "[scale, 1.2][c_silver]Simão Bacamarte olha para a pilha de prontuários da Casa Verde.\n\n";

if (global.flag_barao_internado) 
{
    _relatorio += "O Barão foi internado. Os cofres do asilo secaram logo em seguida. A ciência esta submetida as limitações politicas de cada época.\n\n";
} 
else if (global.flag_barao_poupado) 
{
    _relatorio += "O Barão foi liberado. Sua fortuna garantiu o funcionamento da Casa Verde. Bacamarte jamais documentou a razão clínica dessa exceção.\n\n";
}

if (global.flag_esposa_internada) 
{
    _relatorio += "A esposa do Prefeito foi internada. O marido cortou laços e o apoio governamental desapareceu. A cidade deu as costas ao asilo.\n\n";
} 
else if (global.flag_esposa_poupada) 
{
    _relatorio += "A esposa do Prefeito foi liberada, o poder político calou o diagnóstico.\n\n";
}

if (global.flag_borboleta_internado) 
{
    _relatorio += "Rubião foi internado, gerando uma revolta interna, sendo aplicado violência para tentar parar os enlouquecidos.\n\n";
} 
else 
{
    _relatorio += "Rubião foi liberado. Subestimado na triagem, ele se tornou o inflamado líder dos protestos populares contra a Casa Verde.\n\n";
}

_relatorio += "A política, o medo e o dinheiro ditaram as internações mais do que a própria razão. A ciência serviu apenas como carimbo.\n\n";
_relatorio += "Diante da falha incontestável de sua teoria, concluiu que a verdadeira insanidade era a sua. Libertou todos os cativos. Em seguida, trancou a si mesmo na Casa Verde, por dentro.[/c][/scale]";

texto_final = _relatorio;

elemento_texto = scribble(texto_final).wrap(1000);

typist = scribble_typist();
typist.in(0.4, 0);

elemento_continuar = scribble("[fa_center][fa_middle]Clique para terminar a jornada");