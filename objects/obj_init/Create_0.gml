randomize();
scribble_font_set_default("fnt_principal");

init_globais();
init_sistema_musica();
carregar_banco_json();

var _mus = instance_create_layer(x, y, layer, obj_controla_musica);
var _trans = instance_create_layer(x, y, layer, obj_transicao);
var _sec = instance_create_layer(x, y, layer, obj_efeito);
_sec.persistent = true;

IniciarTransicao(rm_aviso);