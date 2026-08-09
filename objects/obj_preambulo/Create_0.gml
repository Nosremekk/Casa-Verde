var _historia = "[scale, 1.5]ITAGUAÍ, 1880[/c]\n\n" +
                "[scale, 1.2]Simão Bacamarte, médico, formado nas melhores escolas da Europa, fundou a Casa Verde para mapear a loucura humana em toda a sua extensão.\n\n" +
                "Esse homem é você.\n\n" +
                "Todos os dias, cidadãos de Itaguaí chegam à sua porta: denunciados, suspeitos, encaminhados por vizinhos. Cabe a você ouvir, avaliar e carimbar: internar ou liberar.\n\n" +
                "O expediente vai começar.";

elemento_intro = scribble(_historia).wrap(900).align(fa_center, fa_middle);
typist_intro = scribble_typist();
typist_intro.in(0.3, 0); 

estado = ESTADO.ENTRANDO; 

elemento_continuar = scribble("[fa_center][fa_middle]Clique para iniciar o seu expediente");