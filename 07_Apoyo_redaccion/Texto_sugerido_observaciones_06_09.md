> **Documento histórico de la revisión anterior.** Para el estado vigente, consultar `README.md` en la raíz y `06_Verificacion/Validacion_FINAL.md`. No interpretar sus pendientes como estado actual.

# Texto sugerido para la réplica — Observaciones 06 y 09

## Observación 06 — Reproducibilidad de la programación

Se adjunta y/o se pone a disposición mediante repositorio público el archivo original del controlador en formato `L5X`, la escena original de Factory I/O, las dos versiones de Structured Text (`Logix` e `IEC 61131-3`), la matriz de equivalencia Ladder–ST–PlantUML y los diagramas editables en PlantUML. De este modo, el evaluador puede inspeccionar la lógica de control, el orden de barrido, la estructura de etiquetas y la representación documental del sistema sin depender únicamente de capturas incluidas en el informe.

## Observación 09 — Inventario de etiquetas y comunicación OPC

Se incluye el diccionario de 65 etiquetas del controlador y se contrastó su correspondencia con la escena original de Factory I/O. La verificación estática de la escena confirmó la existencia de **70 items OPC configurados**, de los cuales **42 presentan enlace real** con puntos de entrada/salida de la simulación, coincidiendo con la cifra declarada en el informe. Asimismo, se identificaron y documentaron los sensores, actuadores y canales enlazados en el archivo `Mapa_OPC_escena.csv`, mejorando la trazabilidad del sistema.

## Nota metodológica

Actualización V5: existe evidencia de verificación de controlador con 0 errores y 36 advertencias y ejecución básica Logix ST; ver `Actualizacion_V5_informe_y_replica.md`.

Las verificaciones anteriores acreditan la reproducibilidad documental y estructural del proyecto. La demostración de compilación sin errores del Structured Text y las pruebas funcionales en ejecución se presentan como evidencias complementarias y no se infieren automáticamente de esta inspección estática.
