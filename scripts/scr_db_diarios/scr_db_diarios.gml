function obter_diario(_dia)
{
    var _texto = "";
    var _velocidade = 0.3;
    
    switch (_dia)
    {
        case 1:
            _texto = "Hoje começa a minha revolução, pela primeira vez na história um povo será livre da loucura.";
            _velocidade = 0.3;
            break;
            
        case 2:
            //primeira caso
            if (global.flag_borboleta_internado)
            {
                _texto = "Rubião já está internado. A família chama isso de prisão. É a primeira vez que ouço essa palavra aplicada à Casa Verde. Não será a última.";
            }
            else
            {
                _texto = "Liberei Rubião ontem. Hoje seus panfletos correm a cidade, contra mim. Talvez minha indulgência tenha sido o primeiro erro.";
            }
            
            _velocidade = 0.35;
            break;
            
        case 3:
            _texto = "Reli as fichas da semana antes de dormir. Alguns nomes eu já nem lembrava o rosto, isso não deveria me incomodar tanto quanto incomoda.";
            _velocidade = 0.38;
            break;
            
        case 4:
            //segundo caso
            if (global.flag_barao_internado)
            {
                _texto = "O Barão não paga mais nada este mês. A Câmara reclama dos cofres vazios. Prefiro os cofres vazios a admitir que o método cede diante de dinheiro.";
            }
            else
            {
                _texto = "O ouro do Barão ainda sustenta estas paredes. Poupei um homem que só fala de si mesmo. Não sei dizer se foi ciência ou conveniência.";
            }
            
            _velocidade = .42;
            break;
            
        case 5:
            if (global.flag_borboleta_internado)
            {
                _texto = "Soube que Rubião ainda escreve, de dentro dos muros, cartas que ninguém lê. Aparentemente ele tem feito amizades com outros enlouquecidos em sua internação.";
            }
            else
            {
                _texto = "Rubião tem inflamado o povo contra meu projeto iluminista, tenho que resistir.";
            }
            
            _velocidade = .45;
            break;
            
        case 6:
            //tercerio e ultimo
            if (global.flag_esposa_internada)
            {
                _texto = "Internei a esposa do Prefeito. Ele grita pelos corredores da Câmara, promete fechar a Casa Verde até semana que vem.";
            }
            else
            {
                _texto = "Cedi ao Prefeito e liberei a esposa dele, acredito que tenha apenas evitado um problema maior.";
            }
            
            _velocidade = .5;
            break;
            
        case 7:
            _texto = "Não durmo direito há alguns dias. Sigo escrevendo os relatórios, a cada dia de trabalho tudo faz mais sentido";
            _velocidade = .5;
            break;
            
        case 8:
            _texto = "As famílias nobres conspiram contra os cofres. Os pobres conspiram contra minha ciência. Os internados já são " + string(global.ocupacao_casa_verde) + ".Não sei mais se estou tratando Itaguaí ou só contando quantos ainda restam soltos.";
            _velocidade = .6;
            break;
            
        case 9:
            _texto = "Esta cidade esta doente, preciso curar este povo, urgentemente, a propria opressão dessa vida, desse sol, tem os enlouquecido.";
            _velocidade = .7;
            break;
            
        case 10:
            var _texto_base = "Reli, um por um, os registros dos dez dias. ";

            if (global.flag_borboleta_internado)
            {
                _texto_base += "Rubião segue trancado, a família ainda me evita na rua, e suas palavras se espalham pelo povo como uma doença. ";
            }
            else
            {
                _texto_base += "Rubião segue solto, e os panfletos dele já não cabem nas paredes de Itaguaí. Ouço gente repetindo as frases dele nas esquinas, e já não sei se é sedição ou se ele só disse em voz alta o que todos pensavam. ";
            }

            if (global.flag_barao_internado)
            {
                _texto_base += "Os cofres da Casa Verde secaram desde que internei o Barão, a Câmara já fala em cortar os fundos até o fim do mês. ";
            }
            else
            {
                _texto_base += "O ouro do Barão ainda sustenta estas paredes, e ninguém na Câmara pergunta de onde vem, talvez seja mais fácil não perguntar também. ";
            }

            if (global.flag_esposa_internada)
            {
                _texto_base += "O Prefeito não me recebe mais desde que internei a esposa dele, ouvi dizer que já procura assinaturas para fechar a Casa Verde. ";
            }
            else
            {
                _texto_base += "Libertei a esposa do Prefeito pra evitar a briga, e a cidade chama isso de bom senso, eu ainda não decidi se concordo. ";
            }

            _texto_base += "Trai minha ciência, trai ao que acredito, portanto, preciso passar pelo jugo que creio. Amanhã presto contas de tudo isso. Não sei mais o que vou dizer.";

            _texto = _texto_base;
            _velocidade = .55;
            break;

        default:
            _texto = "";
            break;
    }
    
    return {
        texto: _texto,
        velocidade_typist: _velocidade
    };
}