> **Documento histórico de la revisión anterior.** Para el estado vigente, consultar `README.md` en la raíz y `06_Verificacion/Validacion_FINAL.md`. No interpretar sus pendientes como estado actual.

# Validación de Structured Text — Logix

| Etapa | Resultado | Evidencia |
|---|---|---|
| Crear rutina `texto_estructurado` y cinco tags locales | Aportada | 09_Evidencias/06_ST_configuracion/035609.webp y 035721.webp |
| Corregir literales booleanos | Sustituir TRUE/FALSE por 1/0; sin cambiar condiciones | Fuente ST de V5; 040046 (error previo) y 040538 (verificación de rutina) |
| Verificar controlador | 0 errores, 36 advertencias | 041519.webp |
| Seleccionar ejecución única | MainRoutine contiene JSR a texto_estructurado; rutinas Ladder conservadas sin llamadas visibles | 041449.webp |
| Ejecución en emulador | Remote Run; Controller OK; No Forces; Backplane 2 | 042401.webp |
| Arranque y transporte | Sistema_on, motor_entrada, motor_union, cnc1_start y cnc2_start = 1 en capturas individuales | 09_Evidencias/07_ST_ejecucion/042516.webp a 042650.webp |
| Temporización | ACC = 7000 ms en un instante | 042835.webp |
| Conteo | ACC = 2 | 043654.webp |
| Planta | Piezas en bandas y aproximación al recipiente | 043106.webp y 043740.webp |

Las advertencias visibles corresponden a referencias destructivas duplicadas, entre ellas asignaciones de ST y rutinas Ladder conservadas. No se revisó una lista completa de las 36 advertencias. La captura de MainRoutine demuestra que solo llama ST en esa tarea, no que todas las transiciones y ramas se probaron. No se acreditó recepción de las tres clases bajo ST, parada/reset ST, equivalencia de trazas, ni compilación de la versión IEC. El archivo ST incluido se reconstruyó del listado entregado y la sustitución 1/0; no es exportación exacta del editor o del ACD verificado. No se recibió el ACD de ensayo. Se conserva el L5X Ladder original, no se modifica para simular un archivo compilado.

## Reproducción
Usar una copia del proyecto y exclusivamente Logix Emulate, sin conexión física. Crear rutina ST y cinco tags locales del CSV, pegar la fuente Logix, verificar controlador, revisar advertencias, configurar MainRoutine con una única JSR a la rutina ST; conservar las originales sin llamadas. Verificar destino emulado y ejecutar con escena detenida antes de poner en marcha. Repetir pruebas P01–P10 según LEEME_validacion.md. La versión IEC necesita un runtime compatible y no se pega en Studio 5000.
