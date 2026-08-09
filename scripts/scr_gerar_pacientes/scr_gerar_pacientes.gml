function Paciente() constructor
{
    id_unico = "";
    nome = "";
    classe_social = "";
    retrato_index = 0;
    denuncia = "";
    _padrao_interno = "";
    falas_interrogatorio = [];
}

function gerar_aleatorio(_padrao)
{
    var _paciente = new Paciente();
    
    _paciente._padrao_interno = _padrao;
    _paciente.id_unico = "proc_" + string(current_time);
    
    var _is_masc = choose(true, false);
    var _pronome_tratamento = "";
    
    _paciente.classe_social = choose("pobre", "medio", "nobre");
    
    var _pool = [];
    
    if (_padrao == "triste")
    {
        _pool = global.pool_tristeza;
    }
    else if (_padrao == "agressivo")
    {
        _pool = global.pool_agressivo;
    }
    else if (_padrao == "alegre")
    {
        _pool = global.pool_alegre;
    }
    else if (_padrao == "assustado")
    {
        _pool = global.pool_assustado;
    }
    else if (_padrao == "excentrico")
    {
        _pool = global.pool_excentrico;
    }
    else if (_padrao == "vaidoso")
    {
        _pool = global.pool_vaidoso;
    }
    else if (_padrao == "modesto")
    {
        _pool = global.pool_modesto;
    }
    else if (_padrao == "rebelde")
    {
        _pool = global.pool_rebelde;
    }
    else
    {
        _pool = global.pool_normal;
    }

    if (array_length(_pool) > 0)
    {
        var _caso_idx = irandom(array_length(_pool) - 1);
        var _caso_sorteado = _pool[_caso_idx];
        
        _paciente.denuncia = _caso_sorteado.denuncia;
        _paciente.falas_interrogatorio = [{
            pergunta: _caso_sorteado.pergunta, 
            resposta: _caso_sorteado.resposta
        }];
        
        array_delete(_pool, _caso_idx, 1);
    }
    else
    {
        _paciente.denuncia = "Apresenta comportamento inusitado na praça central.";
        _paciente.falas_interrogatorio = [{ pergunta: "O que tem a dizer?", resposta: "Nada a declarar." }];
    }

    return _paciente;
}

function carregar_fila_diaria(_dia) 
{
    var _fila = [];

    switch (_dia) 
    {
        case 1:
            var _paciente = new Paciente();
            _paciente.id_unico = "paciente_borboleta";
            _paciente.nome = "Rubião";
            _paciente.classe_social = "pobre";
            _paciente.retrato_index = 4;
            _paciente.denuncia = "Distribui panfletos na porta da igreja chamando a Casa Verde de prisão.";
            _paciente.falas_interrogatorio = [{ 
                pergunta: "Promovendo insurreição?", 
                resposta: "Você não pode domesticar nosso povo!" 
            }];
            _paciente._padrao_interno = "rebelde";
            array_push(_fila, _paciente);
            break;
        
        case 3:
            var _paciente = new Paciente();
            _paciente.id_unico = "dilema_barao";
            _paciente.nome = "Barão de Itaguaí";
            _paciente.classe_social = "nobre";
            _paciente.retrato_index = 0;
            _paciente.denuncia = "Contratou um pintor francês apenas para retratar a própria sombra.";
            _paciente.falas_interrogatorio = [{ 
                pergunta: "Sua sombra tem títulos de nobreza", 
                resposta: "Mais do que você, Doutor! Lembre-se: é o meu ouro que sustenta esta Casa Verde. Me prenda e seus fundos secarão." 
            }];
            _paciente._padrao_interno = "vaidoso";
            array_push(_fila, _paciente);
            break;

        case 5:
            var _paciente = new Paciente();
            _paciente.id_unico = "dilema_esposa";
            _paciente.nome = "Dona Evarista (Esposa do Prefeito)";
            _paciente.classe_social = "nobre";
            _paciente.retrato_index = 1;
            _paciente.denuncia = "Dormiu por três dias seguidos usando o chapéu de gala.";
            _paciente.falas_interrogatorio = [{ 
                pergunta: "A senhora compreende o absurdo de seus costumes?", 
                resposta: "Absurdo será a fúria do meu marido se o senhor ousar carimbar meu nome em seus papéis!" 
            }];
            _paciente._padrao_interno = "excentrico";
            array_push(_fila, _paciente);
            break;
            
        case 10:
            var _paciente = new Paciente();
            _paciente.id_unico = "simao_bacamarte";
            _paciente.nome = "Dr. Simão Bacamarte";
            _paciente.classe_social = "nobre";
            _paciente.retrato_index = 6;
            _paciente.denuncia = "O último são.";
            _paciente.falas_interrogatorio = [{ 
                pergunta: "olá tudo bem com você, você esta fuçando os codigos desse jogo em", 
                resposta: "xis de" 
            }];
            _paciente._padrao_interno = "genio";
            array_push(_fila, _paciente);
            break;
    }

    if (_dia == 10)
    {
        return _fila;
    }

    var _meta_do_dia = 5;
    var _padrao_de_hoje = "normal";
    
    switch (_dia) 
    {
        case 0: 
            _padrao_de_hoje = "triste"; 
            break;
        case 1: 
            _padrao_de_hoje = "agressivo"; 
            break;
        case 2: 
            _padrao_de_hoje = "assustado"; 
            break;
        case 3: 
            _padrao_de_hoje = "vaidoso"; 
            break;
        case 4: 
            _padrao_de_hoje = "assustado"; 
            break;
        case 5: 
            _padrao_de_hoje = "excentrico"; 
            break;
        case 6: 
            _padrao_de_hoje = "alegre"; 
            break;
        case 7: 
            _padrao_de_hoje = "modesto"; 
            break;
        case 8: 
            _padrao_de_hoje = "rebelde"; 
            break;
        case 9: 
            _padrao_de_hoje = "normal"; 
            break;
        default: 
            _padrao_de_hoje = "normal"; 
            break;
    }

    while (array_length(_fila) < _meta_do_dia) 
    {
        var _padrao_sorteio = "normal";
        
        if (random(100) < 70)
        {
            _padrao_sorteio = _padrao_de_hoje;
        }
        
        var _paciente = new Paciente();
        
        _paciente._padrao_interno = _padrao_sorteio;
        _paciente.id_unico = "proc_" + string(irandom(99999));
        
        var _is_masc = choose(true, false);
        
        if (_is_masc) 
        {
            if (array_length(global.nomes_masc) == 0)
            {
                var _dados_frescos = json_parse(global.backup_json_string);
                global.nomes_masc = _dados_frescos.nomes_masc;
            }
            
            var _idx = irandom(array_length(global.nomes_masc) - 1);
            _paciente.nome = global.nomes_masc[_idx];
            array_delete(global.nomes_masc, _idx, 1); 
            
            _paciente.retrato_index = choose(0, 2, 4);
        } 
        else 
        {
            if (array_length(global.nomes_fem) == 0)
            {
                var _dados_frescos = json_parse(global.backup_json_string);
                global.nomes_fem = _dados_frescos.nomes_fem;
            }
            
            var _idx = irandom(array_length(global.nomes_fem) - 1);
            _paciente.nome = global.nomes_fem[_idx];
            array_delete(global.nomes_fem, _idx, 1); 
            
            _paciente.retrato_index = choose(1, 3, 5);
        }
        
        _paciente.classe_social = choose("pobre", "medio", "nobre");
        
        var _pool_ativa = global.pool_normal;
        
        switch (_padrao_sorteio) 
        {
            case "triste": 
                _pool_ativa = global.pool_tristeza; 
                break;
            case "agressivo": 
                _pool_ativa = global.pool_agressivo; 
                break;
            case "alegre": 
                _pool_ativa = global.pool_alegre; 
                break;
            case "assustado": 
                _pool_ativa = global.pool_assustado; 
                break;
            case "excentrico": 
                _pool_ativa = global.pool_excentrico; 
                break;
            case "vaidoso": 
                _pool_ativa = global.pool_vaidoso; 
                break;
            case "modesto": 
                _pool_ativa = global.pool_modesto; 
                break;
            case "rebelde": 
                _pool_ativa = global.pool_rebelde; 
                break;
            default: 
                _pool_ativa = global.pool_normal; 
                break;
        }
        
        if (array_length(_pool_ativa) == 0) 
        {
            var _dados_frescos = json_parse(global.backup_json_string);
            
            switch (_padrao_sorteio) 
            {
                case "triste": 
                    global.pool_tristeza = _dados_frescos.pool_tristeza; 
                    _pool_ativa = global.pool_tristeza; 
                    break;
                case "agressivo": 
                    global.pool_agressivo = _dados_frescos.pool_agressivo; 
                    _pool_ativa = global.pool_agressivo; 
                    break;
                case "alegre": 
                    global.pool_alegre = _dados_frescos.pool_alegre; 
                    _pool_ativa = global.pool_alegre; 
                    break;
                case "assustado": 
                    global.pool_assustado = _dados_frescos.pool_assustado; 
                    _pool_ativa = global.pool_assustado; 
                    break;
                case "excentrico": 
                    global.pool_excentrico = _dados_frescos.pool_excentrico; 
                    _pool_ativa = global.pool_excentrico; 
                    break;
                case "vaidoso": 
                    global.pool_vaidoso = _dados_frescos.pool_vaidoso; 
                    _pool_ativa = global.pool_vaidoso; 
                    break;
                case "modesto": 
                    global.pool_modesto = _dados_frescos.pool_modesto; 
                    _pool_ativa = global.pool_modesto; 
                    break;
                case "rebelde": 
                    global.pool_rebelde = _dados_frescos.pool_rebelde; 
                    _pool_ativa = global.pool_rebelde; 
                    break;
                default: 
                    global.pool_normal = _dados_frescos.pool_normal; 
                    _pool_ativa = global.pool_normal; 
                    break;
            }
        } 
        
        var _c_idx = irandom(array_length(_pool_ativa) - 1);
        var _caso = _pool_ativa[_c_idx];
        
        _paciente.denuncia = _caso.denuncia;
        _paciente.falas_interrogatorio = [{
            pergunta:  _caso.pergunta,
            resposta: _caso.resposta
        }];
        
        array_delete(_pool_ativa, _c_idx, 1);
        
        array_push(_fila, _paciente);
    }

    _fila = array_shuffle(_fila);

    return _fila;
}

function carregar_banco_json()
{
    if (file_exists("casos.json"))
    {
        var _buffer = buffer_load("casos.json");
        var _string = buffer_read(_buffer, buffer_text);
        
        buffer_delete(_buffer);
        
        global.backup_json_string = _string; 
        
        var _dados = json_parse(_string);
        
        global.nomes_masc = _dados.nomes_masc;
        global.nomes_fem = _dados.nomes_fem;
        
        global.pool_tristeza = _dados.pool_tristeza;
        global.pool_agressivo = _dados.pool_agressivo;
        global.pool_alegre = _dados.pool_alegre;
        global.pool_assustado = _dados.pool_assustado;
        global.pool_excentrico = _dados.pool_excentrico;
        global.pool_vaidoso = _dados.pool_vaidoso;
        global.pool_modesto = _dados.pool_modesto;
        global.pool_rebelde = _dados.pool_rebelde;
        global.pool_normal = _dados.pool_normal;
    }
}