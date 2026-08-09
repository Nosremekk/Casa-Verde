if (instance_number(object_index) > 1) 
{ 
    instance_destroy(); 
    exit; 
}    

musica_atual = noone;    
id_musica_atual = noone;     
fade_out_musica = noone;     

fade_speed = 0.02;

toca_musica = function(_new_music_id, _force_restart = false) 
{
    if (_new_music_id == id_musica_atual and not _force_restart) 
    {
        return;
    }

    if (audio_exists(musica_atual)) 
    {
        if (_new_music_id == id_musica_atual and _force_restart) 
        {
            audio_sound_set_track_position(musica_atual, 0);
            return;
        }
        
        if (audio_exists(fade_out_musica)) 
        {
            audio_stop_sound(fade_out_musica);
        }
        
        fade_out_musica = musica_atual;
    }

    id_musica_atual = _new_music_id;
    
    if (id_musica_atual != noone) 
    {
        musica_atual = audio_play_sound(id_musica_atual, 1000, true); 
        audio_sound_gain(musica_atual, 0, 0);
    } 
    else 
    {
        musica_atual = noone;
    }
}

parar_musicas = function() 
{
    if (audio_exists(musica_atual)) 
    {
        audio_stop_sound(musica_atual);
    }
    
    if (audio_exists(fade_out_musica)) 
    {
        audio_stop_sound(fade_out_musica);
    }
    
    musica_atual = noone;
    fade_out_musica = noone;
    id_musica_atual = noone;
}

mapa_musicas = ds_map_create();

ds_map_add(mapa_musicas, rm_menu, mus_principal); 

atualiza_musica_da_sala = function() 
{
    var _musica_excecao = ds_map_find_value(mapa_musicas, room);

    if (not is_undefined(_musica_excecao)) 
    {
        toca_musica(_musica_excecao);
    }
}