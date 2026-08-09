tempo += 0.05; 
tensao_suavizada = lerp(tensao_suavizada, global.tensao_narrativa, 0.02);

if (irandom(1) == 0) 
{
    part_particles_create(sys_particulas, random(TELA_W), random_range(600, 750), tipo_poeira, 1);
}

if (irandom(6) == 0) 
{
    luz_alvo = random_range(0.85, 1.0); 
}

luz_flicker = lerp(luz_flicker, luz_alvo, 0.1);