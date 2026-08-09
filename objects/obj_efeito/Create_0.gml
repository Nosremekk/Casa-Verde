application_surface_draw_enable(false);

uni_time = shader_get_uniform(shd_seculo19, "u_time");
uni_tensao = shader_get_uniform(shd_seculo19, "u_tensao");
tempo = 0;
global.tensao_narrativa = 0.0; 
tensao_suavizada = 0.0;

sys_particulas = part_system_create();
part_system_depth(sys_particulas, -100); 

tipo_poeira = part_type_create();
part_type_shape(tipo_poeira, pt_shape_pixel); 
part_type_size(tipo_poeira, 1, 2, 0, 0); 
part_type_color2(tipo_poeira, #e6d5b8, #8c724e); 
part_type_alpha3(tipo_poeira, 0, 0.6, 0); 
part_type_speed(tipo_poeira, 0.1, 0.3, 0, 0); 
part_type_direction(tipo_poeira, 60, 120, 0, 2); 
part_type_life(tipo_poeira, 180, 400); 

repeat(60) 
{
    part_particles_create(sys_particulas, random(TELA_W), random(TELA_H), tipo_poeira, 1);
}

luz_flicker = 1.0;
luz_alvo = 1.0;

tipo_tinta_vermelha = part_type_create();
part_type_shape(tipo_tinta_vermelha, pt_shape_disk); 
part_type_size(tipo_tinta_vermelha, 0.04, 0.08, -0.001, 0); 
part_type_color2(tipo_tinta_vermelha, #8a1212, #451b1b); 
part_type_alpha3(tipo_tinta_vermelha, 1, 0.8, 0);
part_type_speed(tipo_tinta_vermelha, 4, 8, -0.3, 0); 
part_type_direction(tipo_tinta_vermelha, 40, 140, 0, 0);
part_type_gravity(tipo_tinta_vermelha, 0.5, 270);
part_type_life(tipo_tinta_vermelha, 20, 40);

tipo_tinta_verde = part_type_create();
part_type_shape(tipo_tinta_verde, pt_shape_disk);
part_type_size(tipo_tinta_verde, 0.03, 0.06, -0.001, 0); 
part_type_color2(tipo_tinta_verde, #529658, #2a5230);
part_type_alpha3(tipo_tinta_verde, 1, 0.8, 0);
part_type_speed(tipo_tinta_verde, 3, 7, -0.3, 0);
part_type_direction(tipo_tinta_verde, 40, 140, 0, 0);
part_type_gravity(tipo_tinta_verde, 0.5, 270);
part_type_life(tipo_tinta_verde, 20, 40);

tipo_tinta_amarela = part_type_create();
part_type_shape(tipo_tinta_amarela, pt_shape_disk);
part_type_size(tipo_tinta_amarela, 0.03, 0.05, -0.001, 0);
part_type_color2(tipo_tinta_amarela, #e3b04b, #c29336); 
part_type_alpha3(tipo_tinta_amarela, 1, 0.8, 0);
part_type_speed(tipo_tinta_amarela, 2, 5, -0.2, 0); 
part_type_direction(tipo_tinta_amarela, 60, 120, 0, 0); 
part_type_gravity(tipo_tinta_amarela, 0.4, 270);
part_type_life(tipo_tinta_amarela, 20, 40);