shader_set(shd_seculo19);

shader_set_uniform_f(uni_time, tempo);
shader_set_uniform_f(uni_tensao, tensao_suavizada);

draw_surface(application_surface, 0, 0);

shader_reset();