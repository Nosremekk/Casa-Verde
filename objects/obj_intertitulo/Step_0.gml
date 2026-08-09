switch (estado) 
{
    case ESTADO.ENTRANDO:
        if (not instance_exists(obj_transicao)) 
        {
            estado = ESTADO.PARADO; 
        }
        break;

    case ESTADO.PARADO:
        alpha_texto += 0.02; 
        
        if (alpha_texto >= 1) 
        {
            alpha_texto = 1;
            estado = ESTADO.JOGANDO; 
        }
        break;
        
    case ESTADO.JOGANDO:
        tempo_espera--;
        
        if (tempo_espera <= 0) 
        {
            estado = ESTADO.SAINDO;
        }
        break;
        
    case ESTADO.SAINDO:
        alpha_texto -= 0.02;
        
        if (alpha_texto <= 0) 
        {
            alpha_texto = 0;
            estado = ESTADO.FIM;

            var _proxima_sala = rm_jogo;

            switch (global.dia_atual) 
            {
                case 2:
                    _proxima_sala = rm_minigame_ordenar;
                    break;
                case 4:
                    _proxima_sala = rm_minigame_inconsistencia;
                    break;
                case 7: 
                    _proxima_sala = rm_minigame_balanca;
                    break;
            }

            IniciarTransicao(_proxima_sala);
        }
        break;
}