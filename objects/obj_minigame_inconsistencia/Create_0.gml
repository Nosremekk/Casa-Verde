depth = -500;

estado = ESTADO.INTRO; 
anim_y_offset = room_height; 
timer_som_relogio = 0;

texto_intro = "Falsear exige memorizar, algo que os enlouquecidos não ostentam. Compare a declaração em anexo com o boletim oficial. Sublinhe as 3 contradições no relato da guarda. Três erros e a auditoria é invalidada.";
elemento_intro = scribble("[fa_center][fa_middle][scale, 1.2][#e6d5b8]" + texto_intro).wrap(800);
typist_intro = scribble_typist();
typist_intro.in(0.4, 0);

casos = [
    {
        txt_cima: "[fa_left][scale, 0.9][#4a3320]--- ANEXO: DECLARAÇÃO DO PACIENTE ---[/c][/scale]\n\n[#2b1d0f]'Sou um homem da paz. Fiz um voto sagrado e não falo uma única palavra há dez anos. Sou incapaz de ferir uma mosca, e por compaixão aos animais, só me alimento de grãos. Além disso, repudio a violência, jamais toquei em uma arma em toda a minha vida.'",
        
        txt_baixo: "[fa_left][scale, 0.9][#4a3320]--- DOCUMENTO OFICIAL: BOLETIM DA GUARDA ---[/c][/scale]\n\n[#2b1d0f]O indivíduo foi detido na praça central. Estava aos berros, [region,verdade1]cantando hinos profanos[/region] para a multidão. Ao ser abordado pela patrulha, sacou uma [region,verdade2]garrucha carregada[/region] e disparou contra os oficiais. Durante a revista, encontramos em seus bolsos pedaços de [region,verdade3]carne seca roubada[/region] do mercado municipal.",
        
        gabarito: ["verdade1", "verdade2", "verdade3"] 
    }
];

caso_atual = casos[0]; 
elem_cima = scribble(caso_atual.txt_cima).wrap(640); 
elem_baixo = scribble(caso_atual.txt_baixo).wrap(720); 

w_cima = 680;
h_cima = 180;
x_cima = MEIO_X - (w_cima / 2);
y_cima = 70;

w_baixo = 780;
h_baixo = 260;
x_baixo = MEIO_X - (w_baixo / 2);
y_baixo = 320; 

regiao_hover = undefined;

alvos_encontrados = [];
marcas_sucesso = []; 
linhas_erro = []; 
erros_cometidos = 0;
erros_limite = 3;

tempo_maximo = 35 * 60; 
tempo_atual = tempo_maximo;

elemento_continuar = scribble("[fa_center][fa_middle][#a68a61]Clique para examinar o Dossiê[/c]");
elemento_tempo_titulo = scribble("[fa_center][scale, 0.8]TEMPO DE ANÁLISE RESTANTE");