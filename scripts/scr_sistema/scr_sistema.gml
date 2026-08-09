#macro TELA_W 1280
#macro TELA_H 720
#macro MEIO_X 640
#macro MEIO_Y 360

function init_globais()
{
    global.credibilidade = 100;
    
    global.dinheiro_casa_verde = 0;
    global.ocupacao_casa_verde = 0;
    global.ocupacao_limiar = 30; 
    
    global.registro_decisoes = [];
    global.dia_atual = 0; 
    global.bonus_tempo = 0;
    
    global.regras_dias = [
        {
            dia_nome: "Tutorial", 
            descricao: "Apenas um teste. Internar quem apresenta quadro de [c_aqua]tristeza[/c].", 
            traco_alvo: "triste" 
        },
        {
            dia_nome: "Agitação", 
            descricao: "A loucura está na perda de controle. Internar pacientes com comportamento [c_orange]agressivo[/c].", 
            traco_alvo: "agressivo" 
        },
        {
            dia_nome: "Apatia", 
            descricao: "A verdadeira loucura é a falta de paixão. Internar temperamento [c_aqua]melancólico[/c].", 
            traco_alvo: "melancolico" 
        },
        {
            dia_nome: "Vaidade", 
            descricao: "O apego excessivo à própria imagem é um desvio da alma. Internar os [c_fuchsia]vaidosos[/c].", 
            traco_alvo: "vaidoso" 
        },
        {
            dia_nome: "Medo", 
            descricao: "O terror infundado corrompe a sociedade. Internar qualquer pessoa [c_silver]assustada[/c].", 
            traco_alvo: "assustado" 
        },
        {
            dia_nome: "Excentricidade", 
            descricao: "O desvio dos costumes é uma praga. Internar qualquer comportamento [c_orange]excêntrico[/c].", 
            traco_alvo: "excentrico" 
        },
        {
            dia_nome: "Alegria", 
            descricao: "Rir sem motivo diante do abismo da existência é insanidade pura. Internar os [c_yellow]alegres[/c].", 
            traco_alvo: "alegre" 
        },
        {
            dia_nome: "Modéstia", 
            descricao: "Ninguém é verdadeiramente humilde. A modéstia é uma farsa de mentes perigosas. Internar os [c_teal]modestos[/c].", 
            traco_alvo: "modesto" 
        },
        {
            dia_nome: "Dúvida", 
            descricao: "Questionar a ciência da Casa Verde é o sintoma final. Internar os [c_red]rebeldes[/c].", 
            traco_alvo: "rebelde" 
        },
        {
            dia_nome: "Razão Absoluta", 
            descricao: "A ciência avançou. Quase todos estão loucos. Internar apenas quem jura ser perfeitamente [c_lime]normal[/c].", 
            traco_alvo: "normal" 
        },
        {
            dia_nome: "O Espelho", 
            descricao: "Se toda a cidade de Itaguaí está louca, o único homem perfeito e inabalável deve ser a verdadeira anomalia. Internar [c_fuchsia]o gênio[/c].", 
            traco_alvo: "genio" 
        }
    ];
    
    global.pacientes_atendidos = 0;
    global.meta_diaria = 5; 

    global.acertos_dia = 0;
    global.erros_dia = 0;
    
    global.alertas_dia = [];
    
    global.flag_barao_internado = false;
    global.flag_barao_poupado = false;
    global.flag_esposa_internada = false;
    global.flag_esposa_poupada = false;
    global.flag_borboleta_internado = false;
}

function avaliar_carimbo(_paciente, _decisao_internar)
{
    if (not variable_global_exists("registro_decisoes"))
    {
        global.registro_decisoes = [];
    }
    
    if (not variable_global_exists("acertos_dia"))
    {
        global.acertos_dia = 0;
    }
    
    if (not variable_global_exists("erros_dia"))
    {
        global.erros_dia = 0;
    }

    var _regra_hoje = global.regras_dias[global.dia_atual];
    var _padrao_alvo = _regra_hoje.traco_alvo;

    var _is_especial = false;
    
    if (_paciente.id_unico == "paciente_borboleta")
    {
        global.flag_borboleta_internado = _decisao_internar;
        _is_especial = true;
    }
    else if (_paciente.id_unico == "dilema_barao")
    {
        global.flag_barao_internado = _decisao_internar;
        _is_especial = true;
    }
    else if (_paciente.id_unico == "dilema_esposa")
    {
        global.flag_esposa_internada = _decisao_internar;
        _is_especial = true;
    }
    else if (_paciente.id_unico == "simao_bacamarte")
    {
        _is_especial = true;
    }
    
    var _deveria_internar = (_paciente._padrao_interno == _padrao_alvo);
    var _acertou = (_decisao_internar == _deveria_internar);

    if (not _is_especial)
    {
        if (_acertou)
        {
            global.acertos_dia += 1;
        }
        else
        {
            global.erros_dia += 1;
        }
    }

    array_push(global.registro_decisoes, {
        nome: _paciente.nome,
        caracteristica_julgada: _paciente._padrao_interno,
        foi_internado: _decisao_internar,
        seguiu_regra: _acertou,
        is_especial: _is_especial
    });
}

function processar_economia(_struct_paciente, _decisao_internar)
{
    if (_decisao_internar == true)
    {
        global.ocupacao_casa_verde += 1;
        
        var _valor = 0;
        
        switch (_struct_paciente.classe_social)
        {
            case "nobre": _valor = 35; break;
            case "medio": _valor = 20; break;
            case "pobre": _valor = 5;  break;
            default: _valor = 5;       break;
        }
        
        global.dinheiro_casa_verde += _valor;
    }
}