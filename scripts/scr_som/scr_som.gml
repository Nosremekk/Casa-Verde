function init_sistema_musica()
{
    global.master_volume = 1.0;
    global.music_volume = 0.7; 
    global.sfx_volume = 1.0;   
    global.mute_on_focus_lost = true; 
}

function efeito_sonoro(_sound_id, _priority, _pitch_var = 0, _gain_var = 0) 
{
    if (global.sfx_volume <= 0)
    {
        return noone;
    }

    var _sound_instance = audio_play_sound(_sound_id, _priority, false); 
    var _final_gain = 1.0 * global.sfx_volume;

    if (_gain_var > 0)
    {
        var _random_factor = random_range(1.0 - _gain_var, 1.0 + _gain_var);
        _final_gain *= _random_factor; 
        _final_gain = clamp(_final_gain, 0, 1);
    }
    
    audio_sound_gain(_sound_instance, _final_gain, 0);

    if (_pitch_var > 0)
    {
        var _pitch = 1.0 + random_range(-_pitch_var, _pitch_var);
        audio_sound_pitch(_sound_instance, _pitch);
    }

    return _sound_instance;
}