IF primer_barrido THEN
    Sistema_on := FALSE;
    t_emisor.ACC := 0;
    t_emisor.EN := FALSE;
    t_emisor.TT := FALSE;
    t_emisor.DN := FALSE;
    pulso_sensor := TRUE;
    pulso_desvio := TRUE;
    contador_platos.CU := TRUE;
    primer_barrido := FALSE;
END_IF;

Sistema_on := stop_OK AND Auto_mode AND (start_PB OR Sistema_on);

motor_entrada := Sistema_on;

st_timer_enable := Sistema_on AND NOT t_emisor.DN;
st_ton(IN := st_timer_enable, PT := DINT_TO_TIME(t_emisor.PRE));
t_emisor.ACC := TIME_TO_DINT(st_ton.ET);
t_emisor.EN := st_timer_enable;
t_emisor.DN := st_ton.Q;
t_emisor.TT := st_timer_enable AND NOT st_ton.Q;

emisor1 := Sistema_on AND (t_emisor.ACC >= 12000);

motor_lav1 := Sistema_on;

motor_lav_1_1 := Sistema_on;

motot_lav_2 := Sistema_on;

motor_lav_2_2 := Sistema_on;

motor_lavadora_1 := Sistema_on;

motor_lavadora_2 := Sistema_on;

spur1A := Sistema_on;

spur1B := Sistema_on;

spur2A := Sistema_on;

spur2B := Sistema_on;

st_cond_entrada := Sistema_on AND sensor_entrada;
st_flanco_entrada := st_cond_entrada AND NOT pulso_sensor;
pulso_sensor := st_cond_entrada;
IF st_flanco_entrada AND NOT contador_platos.CU THEN
    IF contador_platos.ACC = 2147483647 THEN
        contador_platos.ACC := -2147483647 - 1;
        contador_platos.OV := TRUE;
    ELSE
        contador_platos.ACC := contador_platos.ACC + 1;
    END_IF;
END_IF;
contador_platos.CU := st_flanco_entrada;
contador_platos.DN := (contador_platos.ACC >= contador_platos.PRE);

residuo_plato := contador_platos.ACC MOD 2;

plato_par := (contador_platos.ACC > 0) AND (residuo_plato = 0);

desviar_plato := Sistema_on AND sensor_entrada AND plato_par;

st_cond_desvio := Sistema_on AND desviar_plato;
st_flanco_desvio := st_cond_desvio AND NOT pulso_desvio;
pulso_desvio := st_cond_desvio;
IF st_flanco_desvio AND pusher_atras AND NOT ciclo_pusher THEN
    ciclo_pusher := TRUE;
END_IF;

IF ciclo_pusher AND pusher_adelante THEN
    retorno_pusher := TRUE;
END_IF;

pusher_1 := Sistema_on AND ciclo_pusher AND NOT retorno_pusher;

IF retorno_pusher AND pusher_atras THEN
    ciclo_pusher := FALSE;
    retorno_pusher := FALSE;
END_IF;

IF NOT Sistema_on AND reset_contador THEN
    contador_platos.ACC := 0;
    contador_platos.CU := FALSE;
    contador_platos.CD := FALSE;
    contador_platos.DN := FALSE;
    contador_platos.OV := FALSE;
    contador_platos.UN := FALSE;
END_IF;

IF NOT Sistema_on THEN
    ciclo_pusher := FALSE;
    retorno_pusher := FALSE;
END_IF;

cnc1_start := Sistema_on AND NOT cnc1_error;

cnc2_start := Sistema_on AND NOT cnc2_error;

salida_1 := Sistema_on;

salida_1_1 := Sistema_on;

salida_1_1_1 := Sistema_on;

salida_2 := Sistema_on;

salida_2_2 := Sistema_on;

salida_2_2_2 := Sistema_on;

motor_union := Sistema_on;

pieza_4 := Sistema_on AND (sensor_de_vision = 4);

pieza_6 := Sistema_on AND (sensor_de_vision = 6);

pieza_1 := Sistema_on AND (sensor_de_vision = 1);

sorter_avance := Sistema_on;

IF Sistema_on AND pieza_4 THEN
    sorter_izquierda := TRUE;
END_IF;

IF Sistema_on AND pieza_6 THEN
    sorter_derecha := TRUE;
END_IF;

IF pieza_6 OR pieza_1 OR NOT Sistema_on THEN
    sorter_izquierda := FALSE;
END_IF;

IF pieza_4 OR pieza_1 OR NOT Sistema_on THEN
    sorter_derecha := FALSE;
END_IF;

motor_izquierda_1 := Sistema_on;

motor_izquierda_1_1 := Sistema_on;

motor_derecha_1 := Sistema_on;

motor_derecha_1_1 := Sistema_on;

motor_adelante := Sistema_on;
