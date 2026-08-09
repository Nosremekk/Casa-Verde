enum ESTADO 
{
    INTRO,
    ENTRANDO,
    PARADO,
    JOGANDO,
    AGUARDANDO_CLIQUE,
    AGUARDANDO_SAIDA,
    SAINDO,
    FIM
}

function IniciarTransicao(_sala_destino = noone, _funcao_callback = undefined)
{
    var _obj = instance_find(obj_transicao, 0);
    
    if (not instance_exists(_obj)) 
    {
        _obj = instance_create_depth(0, 0, -9999, obj_transicao);
        _obj.persistent = true; 
    }
    
    if (_obj.mode == "idle")
    {
        with (_obj)
        {
            mode = "fade_out";
            room_destino = _sala_destino;
            acao_callback = _funcao_callback;
            alpha = 0; 
        }
        
        return true; 
    }
    
    return false;
}

function aplicar_shake(_forca, _tempo)
{
    var _shake = instance_create_depth(0, 0, -9999, obj_shake);
    _shake.forca = _forca;
    _shake.tempo = _tempo;
}

function criar_botao(_x, _y, _texto, _decisao, _cor_b, _cor_h)
{
    var _btn = instance_create_layer(_x, _y, "Instances", obj_carimbo);
    _btn.texto = _texto;
    _btn.decisao = _decisao;
    _btn.cor_base = _cor_b;
    _btn.cor_hover = _cor_h;
    
    return _btn;
}