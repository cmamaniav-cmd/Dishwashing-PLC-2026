> **Documento histórico de la revisión anterior.** Para el estado vigente, consultar `README.md` en la raíz y `06_Verificacion/Validacion_FINAL.md`. No interpretar sus pendientes como estado actual.

# Verificación técnica y pruebas pendientes

## Resultado de la inspección
- Fuente: `Dishwashing_plc_articulo(2).L5x`, exportada el 02/12/2026 21:42:30; copia sin modificaciones en `01_PLC/`.
- SHA-256: `4a45240ebdb2510055c3daa3992d4677311ceb4a7c17b42d5f4f644040aa2810`.
- Controlador: Emulate 5570 rev. 33.011; proyecto `Diswashiing_plc_articulo`; MainTask continua; watchdog de 500 ms.
- 7 JSR, 46 rungs funcionales y 53 rungs totales; 65 etiquetas de controlador (59 BOOL, 3 DINT, 2 TIMER, 1 COUNTER).
- Presets: t_emisor.PRE = 15000 ms; contador_platos.PRE = 15; GEQ del emisor = 12000 ms.
- Las 42 asociaciones de planta del informe pp. 23–27 se cotejaron con el archivo de escena: 10 entradas y 32 salidas; 70 ítems guardados en total. El cotejo estático no verifica por sí solo la comunicación en vivo; las capturas aportadas muestran conexión y valores de ejecución.
- Traducción ST reconstruida desde el L5X y el listado del informe; matriz de 53 rungs. El programa de prueba comprueba la correspondencia de los marcadores de rungs y evalúa 40 combinaciones del sorter con un evaluador limitado de Ladder y un modelo booleano de ST. No ejecuta el ST ni prueba su equivalencia temporal.
- Se renderizaron D01–D07 con Graphviz en PNG y SVG. Los siete `.puml` principales contienen el mismo DOT que generó cada imagen. No se ejecutó el parser de PlantUML; se conserva la variante de actividad nativa D07 como fuente adicional sin renderizado nativo.

## Procedimiento de Studio 5000 (reproducción y pruebas pendientes)
La comprobación básica Logix ya se documenta en `Validacion_Logix_ST_V5.md`; no todos los casos de la tabla se han ejecutado en ST.
1. Trabajar sobre una copia del proyecto emulado. No conectar a equipos físicos.
2. Crear una rutina ST alternativa. Crear las cinco etiquetas auxiliares del CSV en MainProgram; confirmar que el compilador v33 admite TONR/FBD_TIMER y S:FS.
3. Pegar `DISHWASHING_Logix_ST.st` en la rutina. Verificar proyecto y guardar el informe de compilación, incluidas advertencias.
4. Seleccionar una única rutina principal (Ladder **o** ST), no ambas. Aplicar configuración idéntica; documentar arranque y reinicio. Probar primero con salidas sin conexión a equipos.
5. Comparar trazas en ejecuciones separadas con las mismas entradas controladas. Registrar contador, temporizador, pusher, CNC y tres salidas del sorter.
6. Para `DISHWASHING_IEC61131_ST.st`, importar tipos y programa en un entorno IEC con TON; comprobar conversiones TIME/DINT en ms, semántica de rearranque, retención e integración de E/S. Es una traducción de referencia, no una rutina para pegar directamente en Logix.

## Casos de prueba funcional (resultados esperados, no equivalencia demostrada)
| Caso | Estímulo / condición | Esperado según el Ladder |
|---|---|---|
| P01 | Arranque con stop_OK, Auto_mode y start_PB | Sistema_on se activa; se mantiene al soltar start_PB |
| P02 | Quitar stop_OK o Auto_mode | Sistema_on y órdenes OTE se desactivan; memorias de pusher/sorter se liberan según rungs |
| P03 | Marcha sostenida | TON nominal 15 s; emisor activo desde ACC 12 s; comprobar emisión unitaria en la escena |
| P04 | Flancos entrada; ACC 1…15 | Incremento una vez por flanco reconocido; 8 impares y 7 pares |
| P05 | ACC > 15 | Continúa conteo; DN no detiene automáticamente |
| P06 | Solicitud par con pusher atrás e inactivo | ciclo_pusher se activa; pusher extiende hasta límite delantero; retorno y limpieza de memorias |
| P07 | Reset con sistema detenido | ACC y bits del CTU a cero; PRE 15 permanece |
| P08 | CNC1/CNC2 error individual | Permiso del CNC afectado se desactiva |
| P09 | Secuencia de códigos 4, 6, 1, 0 | Izquierda, derecha, centro; con 0 retiene último estado lateral mientras marcha |
| P10 | Pérdida de OPC o límite ausente | Registrar respuesta real; no se demuestra manejo integral de estas fallas |

## Limitaciones técnicas conservadas
- El pulso de 3 s no garantiza una sola pieza sin observar el comportamiento del emisor.
- No hay FIFO ni confirmación de pieza en el sorter. El espaciamiento debe medirse repetidamente.
- ONS de desvío precede a las condiciones de disponibilidad del pusher; una solicitud puede perderse si está ocupado.
- No hay timeout de recorrido del pusher ni supervisión de calidad/antigüedad OPC explícitos en los rungs.
- El código ST replica la lógica documentada; no introduce mejoras no probadas ni certifica conformidad IEC.
- La equivalencia exacta de temporizadores, inicialización, estado retentivo, overflow y scan requiere pruebas en el runtime. El caso normal de 45 piezas no cubre desbordamiento DINT.
- En ambos programas, los valores XML guardados no prueban los valores de inicio de cada ensayo.
