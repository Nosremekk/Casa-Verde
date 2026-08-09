if (estado == ESTADO.INTRO) 
{
    if (mouse_check_button_pressed(mb_left)) 
    {
        if (typist_intro.get_state() < 1) 
        {
            typist_intro.skip(); 
        } 
        else 
        {
            estado = ESTADO.JOGANDO; 
        }
    }
}
else if (estado == ESTADO.JOGANDO) 
{
    if (not global.arrastando_algo) 
    {
        var _docs_na_tela = [];
        with (obj_documento) array_push(_docs_na_tela, id);
        
        array_sort(_docs_na_tela, function(a, b) 
        {
            return a.y - b.y;
        });
        
        var _ordem_perfeita = true;
        for (var i = 0; i < array_length(_docs_na_tela); i++) 
        {
            if (_docs_na_tela[i].ordem_correta != (i + 1)) 
            {
                _ordem_perfeita = false;
                break; 
            }
        }
        
        if (_ordem_perfeita) 
        {
            estado = ESTADO.FIM;
            with(obj_documento) cor_borda = c_green;
                
            global.credibilidade += 10;
            array_push(global.alertas_dia, "[#529658]Mesa organizada com sucesso. A coroa elogiou a eficiência da Casa Verde (+10 Credibilidade).[/c]");
            
            alarm[0] = 90; 
        }
    }
}