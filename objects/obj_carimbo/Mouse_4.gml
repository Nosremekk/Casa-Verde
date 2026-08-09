if (instance_exists(obj_paciente_ui))
{
    if (decisao == "ouvir")
    {
        efeito_sonoro(sfx_papel_desliza, 1, 0.1, 0);
        part_particles_create(obj_efeito.sys_particulas, mouse_x, mouse_y, obj_efeito.tipo_tinta_amarela, 15);
        
        obj_paciente_ui.ouvir_apelo();
        instance_destroy();
        
        exit;
    }
    
    if (decisao == true)
    {
        efeito_sonoro(sfx_carimbo_internar, 3, 0.05, 0);
        aplicar_shake(8, 10);
        part_particles_create(obj_efeito.sys_particulas, mouse_x, mouse_y, obj_efeito.tipo_tinta_vermelha, 60);
        
        if (global.dia_atual == 10) 
        {
            obj_controla_musica.parar_musicas();
        }
    }
    else
    {
        efeito_sonoro(sfx_martelo_juiz, 2, 0.1, 0);
        part_particles_create(obj_efeito.sys_particulas, mouse_x, mouse_y, obj_efeito.tipo_tinta_verde, 30);
        aplicar_shake(3, 5);
    }
    
    avaliar_carimbo(obj_paciente_ui.paciente_atual, decisao);
    processar_economia(obj_paciente_ui.paciente_atual, decisao);
    
    obj_paciente_ui.avancar_fila();
}