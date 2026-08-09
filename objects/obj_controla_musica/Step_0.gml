if (audio_exists(fade_out_musica)) 
{
    var _gain = audio_sound_get_gain(fade_out_musica);
    _gain -= fade_speed;
    
    if (_gain <= 0) 
    {
        audio_stop_sound(fade_out_musica);
        fade_out_musica = noone;
    } 
    else 
    {
        audio_sound_gain(fade_out_musica, _gain, 0);
    }
}

if (audio_exists(musica_atual)) 
{
    var _current_gain = audio_sound_get_gain(musica_atual);
    var _target_gain = global.music_volume; 

    if (_current_gain < _target_gain) 
    {
        _current_gain += fade_speed;
        
        if (_current_gain > _target_gain) 
        {
            _current_gain = _target_gain;
        }
    } 
    else if (_current_gain > _target_gain) 
    {
        _current_gain -= fade_speed;
        
        if (_current_gain < _target_gain) 
        {
            _current_gain = _target_gain;
        }
    }
    
    audio_sound_gain(musica_atual, _current_gain, 0);
}

if (global.mute_on_focus_lost) 
{
    if (os_is_paused() or not window_has_focus()) 
    {
        audio_master_gain(0);
    }
    else 
    {
        audio_master_gain(global.master_volume);
    }
} 
else 
{
    audio_master_gain(global.master_volume);
}