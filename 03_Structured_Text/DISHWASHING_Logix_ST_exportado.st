(* DISHWASHING_Logix_ST.st
   Replicacion academica de una linea automatizada
   de lavado, clasificacion y recepcion de vajilla.
   Universidad Nacional de San Agustin de Arequipa.
   Studio 500 v33 - Logix Emulate 5570.
   Traduccion del Ladder a Structured Text.
   Sintaxis booleana adaptada a Logix.
   Pendiente de verificacion y validacion funcional.
   Ejecutar exclusivamente en lugar del Ladder.
   No constituye un programa de seguridad. *)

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

(* ======================================== *)
(* 01. CONTROL GENERAL                      *)
(* ======================================== *)

(* Rung 00 *)
Sistema_on := stop_OK AND Auto_mode AND (start_PB OR Sistema_on);


(* ======================================== *)
(* 02. ALIMENTACION                         *)
(* ======================================== *)

(* Rung 00 *)
motor_entrada := Sistema_on;

(* Rung 01 *)
st_emisor.PRE := t_emisor.PRE;
st_emisor.TimerEnable := Sistema_on AND NOT t_emisor.DN;
st_emisor.Reset := NOT st_emisor.TimerEnable;

TONR(st_emisor);

t_emisor.ACC := st_emisor.ACC;
t_emisor.EN := st_emisor.EN;
t_emisor.TT := st_emisor.TT;
t_emisor.DN := st_emisor.DN;

(* Rung 02 *)
emisor1 := Sistema_on AND (t_emisor.ACC >= 12000);

(* Rung 03 *)
motor_lav1 := Sistema_on;

(* Rung 04 *)
motor_lav_1_1 := Sistema_on;

(* Rung 05 *)
motot_lav_2 := Sistema_on;

(* Rung 06 *)
motor_lav_2_2 := Sistema_on;

(* Rung 07 *)
motor_lavadora_1 := Sistema_on;

(* Rung 08 *)
motor_lavadora_2 := Sistema_on;

(* Rung 09 *)
spur1A := Sistema_on;

(* Rung 10 *)
spur1B := Sistema_on;

(* Rung 11 *)
spur2A := Sistema_on;

(* Rung 12 *)
spur2B := Sistema_on;


(* ======================================== *)
(* 03. DISTRIBUCION                         *)
(* ======================================== *)

(* Rung 00 - Conteo por flanco ascendente *)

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

(* Rung 01 - Residuo de la division *)
residuo_plato := contador_platos.ACC MOD 2;

(* Rung 02 - Identificacion de pieza par *)
plato_par := (contador_platos.ACC > 0) AND (residuo_plato = 0);

(* Rung 03 - Solicitud de desvio *)
desviar_plato := Sistema_on AND sensor_entrada AND plato_par;

(* Rung 04 - Inicio del ciclo del pusher *)
st_cond_desvio := Sistema_on AND desviar_plato;
st_flanco_desvio := st_cond_desvio AND NOT pulso_desvio;
pulso_desvio := st_cond_desvio;

IF st_flanco_desvio AND pusher_atras AND NOT ciclo_pusher THEN
    ciclo_pusher := 1;
END_IF;

(* Rung 05 - Memoria de retorno *)
IF ciclo_pusher AND pusher_adelante THEN
    retorno_pusher := 1;
END_IF;

(* Rung 06 - Accionamiento del pusher *)
pusher_1 := Sistema_on AND ciclo_pusher AND NOT retorno_pusher;

(* Rung 07 - Finalizacion del ciclo *)
IF retorno_pusher AND pusher_atras THEN
    ciclo_pusher := 0;
    retorno_pusher := 0;
END_IF;

(* Rung 08 - Reinicio del contador *)
IF NOT Sistema_on AND reset_contador THEN
    contador_platos.ACC := 0;
    contador_platos.CU := 0;
    contador_platos.CD := 0;
    contador_platos.DN := 0;
    contador_platos.OV := 0;
    contador_platos.UN := 0;
END_IF;

(* Rung 09 - Reinicio de memorias en parada *)
IF NOT Sistema_on THEN
    ciclo_pusher := 0;
    retorno_pusher := 0;
END_IF;


(* ======================================== *)
(* 04. LAVADORA 1                           *)
(* ======================================== *)

(* Rung 00 *)
cnc1_start := Sistema_on AND NOT cnc1_error;


(* ======================================== *)
(* 05. LAVADORA 2                           *)
(* ======================================== *)

(* Rung 00 *)
cnc2_start := Sistema_on AND NOT cnc2_error;


(* ======================================== *)
(* 06. UNION DE TRANSPORTADORES             *)
(* ======================================== *)

(* Rung 00 *)
salida_1 := Sistema_on;

(* Rung 01 *)
salida_1_1 := Sistema_on;

(* Rung 02 *)
salida_1_1_1 := Sistema_on;

(* Rung 03 *)
salida_2 := Sistema_on;

(* Rung 04 *)
salida_2_2 := Sistema_on;

(* Rung 05 *)
salida_2_2_2 := Sistema_on;

(* Rung 06 *)
motor_union := Sistema_on;


(* ======================================== *)
(* 07. CLASIFICACION Y RECEPCION             *)
(* ======================================== *)

(* Rung 00 - Plato: codigo 4 *)
pieza_4 := Sistema_on AND (sensor_de_vision = 4);

(* Rung 01 - Tazon: codigo 6 *)
pieza_6 := Sistema_on AND (sensor_de_vision = 6);

(* Rung 02 - Cubiertos: codigo 1 *)
pieza_1 := Sistema_on AND (sensor_de_vision = 1);

(* Rung 03 - Avance del sorter *)
sorter_avance := Sistema_on;

(* Rung 04 - Activacion de ruta izquierda *)
IF Sistema_on AND pieza_4 THEN
    sorter_izquierda := 1;
END_IF;

(* Rung 05 - Activacion de ruta derecha *)
IF Sistema_on AND pieza_6 THEN
    sorter_derecha := 1;
END_IF;

(* Rung 06 - Desactivacion de ruta izquierda *)
IF pieza_6 OR pieza_1 OR NOT Sistema_on THEN
    sorter_izquierda := 0;
END_IF;

(* Rung 07 - Desactivacion de ruta derecha *)
IF pieza_4 OR pieza_1 OR NOT Sistema_on THEN
    sorter_derecha := 0;
END_IF;

(* Rung 08 *)
motor_izquierda_1 := Sistema_on;

(* Rung 09 *)
motor_izquierda_1_1 := Sistema_on;

(* Rung 10 *)
motor_derecha_1 := Sistema_on;

(* Rung 11 *)
motor_derecha_1_1 := Sistema_on;

(* Rung 12 *)
motor_adelante := Sistema_on;

(* ======================================== *)
(* FIN DEL CICLO DE CONTROL                 *)
(* ======================================== *)
