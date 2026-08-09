if (mode != "idle") 
{
    if (mode == "fade_out") 
    {
        alpha = clamp(alpha + fade_speed, 0, 1);
        
        if (alpha >= 1) 
        {
            mode = "trocar"; 
        }
    }
    else if (mode == "trocar") 
    {
        if (is_method(acao_callback)) 
        {
            acao_callback();
        }
        
        if (room_exists(room_destino)) 
        {
            room_goto(room_destino);
        } 
        else 
        {
            room_restart(); 
        }
        
        room_destino = noone;
        acao_callback = undefined;
        
        mode = "fade_in";
    }
    else if (mode == "fade_in") 
    {
        alpha = clamp(alpha - fade_speed, 0, 1);
        
        if (alpha <= 0) 
        {
            mode = "idle"; 
            instance_destroy(); 
        }
    }
}