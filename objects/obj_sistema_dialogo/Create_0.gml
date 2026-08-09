timer_som_texto = 0; 

typist = scribble_typist();
typist.in(0.5, 0); 

var _tipo_autoridade = "prefeito";
autoridade_atual = "[#48d1cc]Prefeito[/c]"; 

if (global.dia_atual >= 3 and global.dia_atual <= 5) 
{
    _tipo_autoridade = "conselho";
    autoridade_atual = "[#48d1cc]Conselho Médico[/c]";
}
else if (global.dia_atual >= 6 and global.dia_atual <= 8) 
{
    _tipo_autoridade = "multidao";
    autoridade_atual = "[#d18a48]A Multidão[/c]";
}
else if (global.dia_atual >= 9) 
{
    _tipo_autoridade = "imperador";
    autoridade_atual = "[#d1c548]Sua Majestade, o Imperador[/c]";
}

registro_alvo = undefined;
texto_fala = "";
estado_dialogo = "falando";

anim_y_offset = room_height; 
estado_animacao = ESTADO.ENTRANDO;
proxima_sala = noone;

var _tamanho_registro = array_length(global.registro_decisoes);
var _acertos_dia_array = [];

for (var i = 0; i < _tamanho_registro; i++) 
{
    if (global.registro_decisoes[i].seguiu_regra == false) 
    {
        registro_alvo = global.registro_decisoes[i];
        break; 
    }
    else
    {
        array_push(_acertos_dia_array, global.registro_decisoes[i]);
    }
}

var _is_falso_testemunho = false;

if (registro_alvo != undefined) 
{
    var _internado = registro_alvo.foi_internado;
    var _nome = "[#e3b04b]" + registro_alvo.nome + "[/c]";
    
    texto_fala = "[scale, 1.5]" + autoridade_atual + ":\n";
    
    switch (_tipo_autoridade) 
    {
        case "prefeito":
            if (_internado) texto_fala += "A paz pública exige explicações! Por que o senhor [#8a1212]trancafiou[/c] o(a) " + _nome + "?";
            else texto_fala += "Sua negligência é um perigo! Por que o senhor [#8a1212]deixou solto(a)[/c] o(a) " + _nome + "?";
            break;
        case "conselho":
            if (_internado) texto_fala += "Colega, seus métodos carecem de rigor empírico. A internação de " + _nome + " é um absurdo.";
            else texto_fala += "Colega, sua complacência nos envergonha. A liberação de " + _nome + " foi um erro grotesco.";
            break;
        case "multidao":
            if (_internado) texto_fala += "Tirano! Nós queremos respostas! Você [#8a1212]prendeu[/c] o(a) " + _nome + " sem piedade!\nEsse seu asilo é uma prisão disfarçada!";
            else texto_fala += "Carniceiro incompetente! Você [#8a1212]soltou[/c] o(a) " + _nome + " nas nossas ruas!"
            break;
        case "imperador":
            if (_internado) texto_fala += "Doutor, a Coroa observa. Sua ousadia em [#8a1212]isolar[/c] o(a) " + _nome + " me intriga.\nJustifique essa tirania médica de imediato.";
            else texto_fala += "A Coroa não tolera negligência. O fato de você [#8a1212]isentar[/c] o(a) " + _nome + " é inaceitável.";
            break;
    }
} 
else if (array_length(_acertos_dia_array) > 0)
{
    _is_falso_testemunho = true;
    registro_alvo = _acertos_dia_array[irandom(array_length(_acertos_dia_array) - 1)];
    
    var _internado = registro_alvo.foi_internado;
    var _nome = "[#e3b04b]" + registro_alvo.nome + "[/c]";
    
    texto_fala = "[scale, 1.5]" + autoridade_atual + ":\n";
    
    switch (_tipo_autoridade) 
    {
        case "prefeito":
            texto_fala += "Há boatos na cidade... Dizem que a sua decisão sobre o(a) " + _nome + " foi totalmente enviesada.\nAfirmam que a avaliação clínica foi forjada!";
            break;
        case "conselho":
            texto_fala += "Revisamos seus laudos recentes. Parece haver fraude no caso de " + _nome + ".\nTemos fortes suspeitas de que o diagnóstico é ilegítimo.";
            break;
        case "multidao":
            texto_fala += "Vocês viram a decisão sobre o(a) " + _nome + "?!\nTudo que acontece nesse lugar é uma grande mentira!";
            break;
        case "imperador":
            texto_fala += "Meus homens sugerem que você mentiu descaradamente no prontuário de " + _nome;
            break;
    }
}

argumentos_debate = [];

if (registro_alvo != undefined) 
{
    var _nome_regra = global.regras_dias[global.dia_atual].dia_nome;
    
    switch (_tipo_autoridade) 
    {
        case "prefeito":
            argumentos_debate = [
                { texto: "Meus laudos seguem estritamente a norma, não dê ouvidos ao povo!", sucesso: true, impacto_cred: +15, impacto_caixa: +20 },
                { texto: "Talvez eu tenha me precipitado na triagem... Pagarei uma indenização ao tesouro.", sucesso: false, impacto_cred: -10, impacto_caixa: -30 },
                { texto: "Meu assistente arruinou a papelada. Prometo mais zelo nas avaliações amanhã.", sucesso: false, impacto_cred: -20, impacto_caixa: 0 }
            ]; break;
        case "conselho":
            argumentos_debate = [
                { texto: "Minha tese sobre o caso justifica a ação empiricamente.", sucesso: true, impacto_cred: +20, impacto_caixa: 0 },
                { texto: "Posso ter interpretado os sintomas e o comportamento equivocadamente.", sucesso: false, impacto_cred: -25, impacto_caixa: 0 },
                { texto: "A fadiga ofuscou meu julgamento.", sucesso: false, impacto_cred: -30, impacto_caixa: 0 }
            ]; break;
        case "multidao":
            argumentos_debate = [
                { texto: "População de Itaguaí! O método foi aplicado apenas para proteger suas famílias do mal!", sucesso: true, impacto_cred: +15, impacto_caixa: 0 },
                { texto: "O córtex frontal do sujeito apresentava anomalias", sucesso: false, impacto_cred: -35, impacto_caixa: 0 },
                { texto: "Acalmem-se! Distribuirei uma parte da verba do asilo para as famílias prejudicadas.", sucesso: false, impacto_cred: +10, impacto_caixa: -40 }
            ]; break;
        case "imperador":
            argumentos_debate = [
                { texto: "Majestade, apliquei o princípio do saber estritamente para purgar as mentes fracas do vosso império.", sucesso: true, impacto_cred: +25, impacto_caixa: +20 },
                { texto: "A culpa não é minha. As mentes dessa cidade são excessivamente complexas para o meu método atual.", sucesso: false, impacto_cred: -25, impacto_caixa: 0 },
                { texto: "Meu instituto de pesquisa ainda carece de graves aperfeiçoamentos.", sucesso: false, impacto_cred: -15, impacto_caixa: -30 }
            ]; break;
    }
    
    if (not _is_falso_testemunho) 
    {
        for (var i = 0; i < array_length(argumentos_debate); i++) 
        {
            if (not argumentos_debate[i].sucesso) 
            {
                argumentos_debate[i].impacto_cred -= 10;
            }
        }
    }
    
    argumentos_debate = array_shuffle(argumentos_debate);
}

elemento_fala = scribble(texto_fala).wrap(800);

resolver_dia = function(_indice_argumento) 
{
    with (obj_botao_resposta) instance_destroy();
    
    if (_indice_argumento != undefined) 
    {
        var _escolha = argumentos_debate[_indice_argumento];
        
        global.credibilidade += _escolha.impacto_cred;
        global.dinheiro_casa_verde += _escolha.impacto_caixa;
        
        if (_escolha.sucesso) 
        {
            efeito_sonoro(sfx_impacto_sucesso, 3, 0.1, 0);
            aplicar_shake(5, 10);
        } 
        else 
        {
            efeito_sonoro(sfx_impacto_erro, 3, 0.1, 0);
            aplicar_shake(15, 20);
        }
    } 
    else 
    {
        efeito_sonoro(sfx_impacto_sucesso, 3, 0.1, 0);
        global.credibilidade += 10;
    }
    
    global.credibilidade = clamp(global.credibilidade, -999, 100);
    var _game_over = false;
    global.motivo_game_over = "";
    
    if (global.dinheiro_casa_verde < 0) 
    {
        _game_over = true;
        global.motivo_game_over = "A Casa Verde faliu.\nSem fundos para operar, a coroa interveio e fechou as portas do asilo.";
    } 
    else if (global.ocupacao_casa_verde > global.ocupacao_limiar) 
    {
        _game_over = true;
        global.motivo_game_over = "Superlotação!\nOs pacientes se rebelaram, tomaram as chaves e incendiaram as alas. A ciência sucumbiu ao caos.";
    } 
    else if (global.credibilidade <= 0) 
    {
        _game_over = true;
        global.motivo_game_over = "Sua credibilidade desapareceu.\nO Prefeito, cedendo à pressão popular, cassou sua licença médica e o expulsou de Itaguaí.";
    }
    
    global.dia_atual += 1;
    global.pacientes_atendidos = 0; 
    global.registro_decisoes = [];
    global.acertos_dia = 0;
    global.erros_dia = 0;
    
    if (_game_over) 
    {
        proxima_sala = rm_game_over;
    } 
    else 
    {
        if (global.dia_atual < array_length(global.regras_dias)) 
        {
            var _dados_diario = obter_diario(global.dia_atual);
            if (_dados_diario.texto != "") proxima_sala = rm_diario;
            else proxima_sala = rm_intertitulo;
        } 
        else 
        {
            proxima_sala = rm_epilogo;
        } 
    }
    
    estado_animacao = ESTADO.SAINDO;
}