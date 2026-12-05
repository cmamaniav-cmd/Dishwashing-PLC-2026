(* DISHWASHING_Logix_ST.st
   Version corregida: asignaciones BOOL numericas 1/0.
   Rutina equivalente en contenido verificada por el autor (0 errores,
   36 advertencias del controlador) y probada en Emulate.
   Fuente reconstruida desde el listado; no exportada del ACD de ensayo.
   Studio 5000 v33, Emulate 5570. Crear rutina ST alternativa y las
   cinco etiquetas auxiliares de Tags_auxiliares_Logix.csv.
   MainRoutine debe contener una unica JSR a texto_estructurado.
   Conservar las rutinas Ladder sin llamadas durante el ensayo ST.
   La inicializacion S:FS reproduce el prescan relevante para el dominio
   de operacion; validar transiciones de modo y semantica de temporizador.
   No es un programa de seguridad. Conserva las limitaciones del Ladder. *)

IF S:FS THEN
    Sistema_on := 0;
    t_emisor.ACC := 0;
    t_emisor.EN := 0;
    t_emisor.TT := 0;
    t_emisor.DN := 0;
    pulso_sensor := 1;
    pulso_desvio := 1;
    contador_platos.CU := 1;
END_IF;

(* ===== control_general ===== *)
(* control_general r00 *)
Sistema_on := stop_OK AND Auto_mode AND (start_PB OR Sistema_on);

(* ===== Alimentacion ===== *)
(* Alimentacion r00 *)
motor_entrada := Sistema_on;

(* Alimentacion r01 *)
st_emisor.PRE := t_emisor.PRE;
st_emisor.TimerEnable := Sistema_on AND NOT t_emisor.DN;
st_emisor.Reset := NOT st_emisor.TimerEnable;
TONR(st_emisor);
t_emisor.ACC := st_emisor.ACC;
t_emisor.EN := st_emisor.EN;
t_emisor.TT := st_emisor.TT;
t_emisor.DN := st_emisor.DN;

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
        contador_platos.OV := 1;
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
    ciclo_pusher := 1;
END_IF;

(* distribucion r05 *)
IF ciclo_pusher AND pusher_adelante THEN
    retorno_pusher := 1;
END_IF;

(* distribucion r06 *)
pusher_1 := Sistema_on AND ciclo_pusher AND NOT retorno_pusher;

(* distribucion r07 *)
IF retorno_pusher AND pusher_atras THEN
    ciclo_pusher := 0;
    retorno_pusher := 0;
END_IF;

(* distribucion r08 *)
IF NOT Sistema_on AND reset_contador THEN
    contador_platos.ACC := 0;
    contador_platos.CU := 0;
    contador_platos.CD := 0;
    contador_platos.DN := 0;
    contador_platos.OV := 0;
    contador_platos.UN := 0;
END_IF;

(* distribucion r09 *)
IF NOT Sistema_on THEN
    ciclo_pusher := 0;
    retorno_pusher := 0;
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
    sorter_izquierda := 1;
END_IF;

(* clasificacion r05 *)
IF Sistema_on AND pieza_6 THEN
    sorter_derecha := 1;
END_IF;

(* clasificacion r06 *)
IF pieza_6 OR pieza_1 OR NOT Sistema_on THEN
    sorter_izquierda := 0;
END_IF;

(* clasificacion r07 *)
IF pieza_4 OR pieza_1 OR NOT Sistema_on THEN
    sorter_derecha := 0;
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
