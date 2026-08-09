global.arrastando_algo = false; 

estado = ESTADO.INTRO; 
texto_intro = "Não posso tocar um projeto tão ambicioso sem organização. Antes de iniciar a triagem de hoje, devo impor a cronologia aos fatos desse caso.";

var _formatacao = "[fa_center][fa_middle][scale, 1.2][c_silver]";
elemento_intro = scribble(_formatacao + texto_intro).wrap(800);
typist_intro = scribble_typist();
typist_intro.in(0.4, 0);

var _dados_documentos = [
    { txt: "[c_yellow]1878:[/c] Relato inicial de melancolia grave.", correta: 1 },
    { txt: "[c_yellow]1880:[/c] Tentativa de agressão com talheres.", correta: 2 },
    { txt: "[c_yellow]1881:[/c] Paciente afirma ser o Imperador do Brasil.", correta: 3 },
    { txt: "[c_yellow]1882:[/c] Agressão a um guarda municipal. Prisão decretada.", correta: 4 }
];

var _tamanho = array_length(_dados_documentos);

var _slots_y = [180, 290, 400, 510];
var _indices = [0, 1, 2, 3];

var _embaralhamento_valido = false;

while (not _embaralhamento_valido) 
{
    _indices = array_shuffle(_indices);
    _embaralhamento_valido = true;
    
    for (var i = 0; i < _tamanho; i++) 
    {
        if (_indices[i] == i) 
        {
            _embaralhamento_valido = false;
            break;
        }
    }
}

for (var i = 0; i < _tamanho; i++) 
{
    var _slot_sorteado = _indices[i];
    var _pos_y = _slots_y[_slot_sorteado];
    
    var _pos_x = random_range(400, 880); 
    
    var _doc = instance_create_layer(_pos_x, _pos_y, "Instances", obj_documento);
    
    _doc.texto = _dados_documentos[i].txt;
    _doc.ordem_correta = _dados_documentos[i].correta;
    _doc.depth = -_pos_y; 
}

elemento_continuar = scribble("[fa_center][fa_middle][c_dkgray]Clique para organizar a mesa[/c]");
elemento_hud = scribble("[fa_center][scale, 1.5]Ordene os prontuários cronologicamente (de cima para baixo).[/c]");