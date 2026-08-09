
global.flag_barao_internado = false;
global.flag_barao_poupado = false;
global.flag_esposa_internada = false;
global.flag_esposa_poupada = false;

global.pacientes_atendidos = 0; 

if (global.dia_atual == 10) 
{
    global.meta_diaria = 1;
    global.pacientes_maximos = 1;
}
else 
{
    global.meta_diaria = 5;
    global.pacientes_maximos = 5;
}

if (global.dia_atual == 0 or global.dia_atual == 10) 
{
    instance_create_layer(0, 0, "Instances", obj_paciente_ui);
} 
else 
{
    instance_create_layer(0, 0, "Instances", obj_administracao);
}