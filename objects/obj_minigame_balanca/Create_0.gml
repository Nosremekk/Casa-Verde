depth = -500;

estado = ESTADO.ENTRANDO; 
anim_y_offset = room_height; 

texto_intro = "Prontuário de João da Silva. O sujeito alega sanidade inabalável, mas não podemos simplesmente acreditar em um possivel insano. Cruze seus delírios com os dados do relatórios.";
elemento_intro = scribble("[fa_center][fa_middle][scale, 1.2][#e6d5b8]" + texto_intro).wrap(800);
typist_intro = scribble_typist();
typist_intro.in(0.4, 0);

linha_arrastando = false;
zona_inicio = -1; 
pos_inicio_x = 0;
pos_inicio_y = 0;

conexoes_feitas = 0; 
conexoes_necessarias = 5; 
pares_encontrados = [];    

zonas_texto = [
    [1, 60, 160, 500, 85, "Jamais saio de minha residência após o toque de recolher municipal."],
    [2, 60, 255, 500, 85, "Minha fortuna é incalculável, distribuo ouro aos pobres diariamente."],
    [3, 60, 350, 500, 85, "Sou um homem de paz, incapaz de levantar a mão contra qualquer criatura."],
    [4, 60, 445, 500, 85, "O próprio Imperador me confidencia segredos de Estado em cartas criptografadas."],
    [5, 60, 540, 500, 85, "Minha mente é um templo de silêncio, ordem e disciplina absoluta."],
    
    [10, 720, 160, 500, 85, "Encontrado cantando hinos profanos ininterruptamente há três dias e noites."],
    [6,  720, 255, 500, 85, "Visto perambulando pela praça da matriz, discursando às duas da madrugada."],
    [9,  720, 350, 500, 85, "Flagrado gritando com os cães de rua, chamando-os de 'Vossos Ministros'."],
    [7,  720, 445, 500, 85, "Tentou pagar o estalajadeiro com uma sacola cheia de cascalho e folhas secas."],
    [8,  720, 540, 500, 85, "Ameaçou o padeiro com um forcado enferrujado por 'envenenar o trigo'."]
];

gabarito = [
    [1, 6], 
    [2, 7], 
    [3, 8], 
    [4, 9], 
    [5, 10] 
];

linhas_descobertas = [];
linhas_erro = [];

elemento_continuar = scribble("[fa_center][fa_middle][#a68a61]Clique para calibrar a balança[/c]");
elemento_hud = scribble("[fa_center][scale, 1.2][#e6d5b8]Ligue as Inconsistências[/c]");