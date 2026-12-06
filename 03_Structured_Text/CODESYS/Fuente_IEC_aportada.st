(* DISHWASHING_IEC61131_ST.st
   Traduccion estatica con sintaxis IEC y TON estandar. NO compilada.
   Importar tipos y POU en un entorno IEC compatible. Asociar variables
   de E/S y programar ejecucion ciclica; no es un archivo nativo Logix.
   Comprobar que DINT_TO_TIME y TIME_TO_DINT usan milisegundos.
   Configurar retencion/rearranque y primer_barrido segun el runtime.
   No activar junto al Ladder ni usar para funciones de seguridad. *)

TYPE
    DSH_TIMER : STRUCT
        PRE : DINT; ACC : DINT;
        EN : BOOL; TT : BOOL; DN : BOOL;
    END_STRUCT;
    DSH_COUNTER : STRUCT
        PRE : DINT; ACC : DINT;
        CU : BOOL; CD : BOOL; DN : BOOL; OV : BOOL; UN : BOOL;
    END_STRUCT;
END_TYPE

PROGRAM DISHWASHING
VAR
    Auto_mode : BOOL := FALSE;
    ciclo_pusher : BOOL := FALSE;
    cnc1_abierto : BOOL := FALSE;
    cnc1_error : BOOL := FALSE;
    cnc1_ocupado : BOOL := FALSE;
    cnc1_reset : BOOL := FALSE;
    cnc1_start : BOOL := FALSE;
    cnc1_stop : BOOL := FALSE;
    cnc2_abierto : BOOL := FALSE;
    cnc2_error : BOOL := FALSE;
    cnc2_ocupado : BOOL := FALSE;
    cnc2_reset : BOOL := FALSE;
    cnc2_start : BOOL := FALSE;
    cnc2_stop : BOOL := FALSE;
    contador : DSH_TIMER := (PRE := 0, ACC := 0, EN := FALSE, TT := FALSE, DN := FALSE);
    contador_platos : DSH_COUNTER := (PRE := 15, ACC := 0, CU := FALSE, CD := FALSE, DN := FALSE, OV := FALSE, UN := FALSE);
    desviar_plato : BOOL := FALSE;
    emisor1 : BOOL := FALSE;
    motor_adelante : BOOL := FALSE;
    motor_derecha_1 : BOOL := FALSE;
    motor_derecha_1_1 : BOOL := FALSE;
    motor_entrada : BOOL := FALSE;
    motor_izquierda_1 : BOOL := FALSE;
    motor_izquierda_1_1 : BOOL := FALSE;
    motor_lav1 : BOOL := FALSE;
    motor_lavadora_1 : BOOL := FALSE;
    motor_lavadora_2 : BOOL := FALSE;
    motor_lav_1 : BOOL := FALSE;
    motor_lav_1_1 : BOOL := FALSE;
    motor_lav_2_2 : BOOL := FALSE;
    motor_union : BOOL := FALSE;
    motot_lav_2 : BOOL := FALSE;
    open : BOOL := FALSE;
    paso_pusher : DINT := 0;
    pieza_1 : BOOL := FALSE;
    pieza_4 : BOOL := FALSE;
    pieza_6 : BOOL := FALSE;
    plato_par : BOOL := FALSE;
    pulso_desvio : BOOL := FALSE;
    pulso_sensor : BOOL := FALSE;
    pusher_1 : BOOL := FALSE;
    pusher_adelante : BOOL := FALSE;
    pusher_atras : BOOL := FALSE;
    reset_contador : BOOL := FALSE;
    residuo_plato : DINT := 0;
    retorno_pusher : BOOL := FALSE;
    salida_1 : BOOL := FALSE;
    salida_1_1 : BOOL := FALSE;
    salida_1_1_1 : BOOL := FALSE;
    salida_2 : BOOL := FALSE;
    salida_2_2 : BOOL := FALSE;
    salida_2_2_2 : BOOL := FALSE;
    sensor_de_vision : DINT := 0;
    sensor_entrada : BOOL := FALSE;
    Sistema_on : BOOL := FALSE;
    sorter_avance : BOOL := FALSE;
    sorter_derecha : BOOL := FALSE;
    sorter_izquierda : BOOL := FALSE;
    spur1A : BOOL := FALSE;
    spur1B : BOOL := FALSE;
    spur2A : BOOL := FALSE;
    spur2B : BOOL := FALSE;
    start_PB : BOOL := FALSE;
    stop_OK : BOOL := FALSE;
    t_emisor : DSH_TIMER := (PRE := 15000, ACC := 0, EN := FALSE, TT := FALSE, DN := FALSE);
    primer_barrido : BOOL := TRUE;
    st_ton : TON;
    st_timer_enable : BOOL;
    st_cond_entrada : BOOL;
    st_flanco_entrada : BOOL;
    st_cond_desvio : BOOL;
    st_flanco_desvio : BOOL;
END_VAR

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

(* ===== control_general ===== *)
(* control_general r00 *)
Sistema_on := stop_OK AND Auto_mode AND (start_PB OR Sistema_on);

(* ===== Alimentacion ===== *)
(* Alimentacion r00 *)
motor_entrada := Sistema_on;

(* Alimentacion r01 *)
st_timer_enable := Sistema_on AND NOT t_emisor.DN;
st_ton(IN := st_timer_enable, PT := DINT_TO_TIME(t_emisor.PRE));
t_emisor.ACC := TIME_TO_DINT(st_ton.ET);
t_emisor.EN := st_timer_enable;
t_emisor.DN := st_ton.Q;
t_emisor.TT := st_timer_enable AND NOT st_ton.Q;

(* Alimentacion r02 *)
emisor1 := Sistema_on AND (t_emisor.ACC >= 12000);

(* Alimentacion r03 *)
motor_lav1 := Sistema_on;

(* Alimentacion r04 *)
motor_lav_1_1 := Sistema_on;

(* Alimentacion r05 *)
motot_lav_2 := Sistema_on;

(* Alimentacion r06 *)
motor_lav_2_2 := Sistema_on;

(* Alimentacion r07 *)
motor_lavadora_1 := Sistema_on;

(* Alimentacion r08 *)
motor_lavadora_2 := Sistema_on;

(* Alimentacion r09 *)
spur1A := Sistema_on;

(* Alimentacion r10 *)
spur1B := Sistema_on;

(* Alimentacion r11 *)
spur2A := Sistema_on;

(* Alimentacion r12 *)
spur2B := Sistema_on;

(* ===== distribucion ===== *)
(* distribucion r00 *)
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

(* distribucion r01 *)
residuo_plato := contador_platos.ACC MOD 2;

(* distribucion r02 *)
plato_par := (contador_platos.ACC > 0) AND (residuo_plato = 0);

(* distribucion r03 *)
desviar_plato := Sistema_on AND sensor_entrada AND plato_par;

(* distribucion r04 *)
st_cond_desvio := Sistema_on AND desviar_plato;
st_flanco_desvio := st_cond_desvio AND NOT pulso_desvio;
pulso_desvio := st_cond_desvio;
IF st_flanco_desvio AND pusher_atras AND NOT ciclo_pusher THEN
    ciclo_pusher := TRUE;
END_IF;

(* distribucion r05 *)
IF ciclo_pusher AND pusher_adelante THEN
    retorno_pusher := TRUE;
END_IF;

(* distribucion r06 *)
pusher_1 := Sistema_on AND ciclo_pusher AND NOT retorno_pusher;

(* distribucion r07 *)
IF retorno_pusher AND pusher_atras THEN
    ciclo_pusher := FALSE;
    retorno_pusher := FALSE;
END_IF;

(* distribucion r08 *)
IF NOT Sistema_on AND reset_contador THEN
    contador_platos.ACC := 0;
    contador_platos.CU := FALSE;
    contador_platos.CD := FALSE;
    contador_platos.DN := FALSE;
    contador_platos.OV := FALSE;
    contador_platos.UN := FALSE;
END_IF;

(* distribucion r09 *)
IF NOT Sistema_on THEN
    ciclo_pusher := FALSE;
    retorno_pusher := FALSE;
END_IF;

(* ===== lavadora_1 ===== *)
(* lavadora_1 r00 *)
cnc1_start := Sistema_on AND NOT cnc1_error;

(* ===== lavadora_2 ===== *)
(* lavadora_2 r00 *)
cnc2_start := Sistema_on AND NOT cnc2_error;

(* ===== union ===== *)
(* union r00 *)
salida_1 := Sistema_on;

(* union r01 *)
salida_1_1 := Sistema_on;

(* union r02 *)
salida_1_1_1 := Sistema_on;

(* union r03 *)
salida_2 := Sistema_on;

(* union r04 *)
salida_2_2 := Sistema_on;

(* union r05 *)
salida_2_2_2 := Sistema_on;

(* union r06 *)
motor_union := Sistema_on;

(* ===== clasificacion ===== *)
(* clasificacion r00 *)
pieza_4 := Sistema_on AND (sensor_de_vision = 4);

(* clasificacion r01 *)
pieza_6 := Sistema_on AND (sensor_de_vision = 6);

(* clasificacion r02 *)
pieza_1 := Sistema_on AND (sensor_de_vision = 1);

(* clasificacion r03 *)
sorter_avance := Sistema_on;

(* clasificacion r04 *)
IF Sistema_on AND pieza_4 THEN
    sorter_izquierda := TRUE;
END_IF;

(* clasificacion r05 *)
IF Sistema_on AND pieza_6 THEN
    sorter_derecha := TRUE;
END_IF;

(* clasificacion r06 *)
IF pieza_6 OR pieza_1 OR NOT Sistema_on THEN
    sorter_izquierda := FALSE;
END_IF;

(* clasificacion r07 *)
IF pieza_4 OR pieza_1 OR NOT Sistema_on THEN
    sorter_derecha := FALSE;
END_IF;

(* clasificacion r08 *)
motor_izquierda_1 := Sistema_on;

(* clasificacion r09 *)
motor_izquierda_1_1 := Sistema_on;

(* clasificacion r10 *)
motor_derecha_1 := Sistema_on;

(* clasificacion r11 *)
motor_derecha_1_1 := Sistema_on;

(* clasificacion r12 *)
motor_adelante := Sistema_on;

END_PROGRAM
