# Lavavajillas PLC 2026
**Repositorio de reproducibilidad técnica | Réplica académica SIL**

Línea virtual de alimentación, lavado, clasificación y recepción de vajilla. Material complementario al informe y a la respuesta a revisores. Alcance: recepción en tres contenedores; no se reivindica almacenamiento robotizado ni validación industrial física.

## Versión V5 — 5 de diciembre de 2026

Consultar [resultados experimentales](10_Resultados/README.md), [índice de capturas](09_Evidencias/Indice_capturas.csv), [validación Logix](06_Verificacion/Validacion_Logix_ST_V5.md) y [actualizaciones para informe y réplica](07_Apoyo_redaccion/Actualizacion_V5_informe_y_replica.md). El paquete es complemento técnico; no sustituye los documentos de entrega directa.

## Índice de archivos

| Bloque | Archivo | Estado |
|---|---|---|
| PLC original | [PLC_definitivo_Ladder.L5X](01_PLC/PLC_definitivo_Ladder.L5X) | Copia íntegra del archivo aportado, XML inspeccionado |
| Planta | [Escena Factory I/O](02_FactoryIO/diswashin.factoryio) · [resumen](02_FactoryIO/Resumen_escena_FactoryIO.md) · [mapa OPC](02_FactoryIO/Mapa_OPC_escena.csv) | Escena original incorporada; 42 enlaces OPC confirmados |
| ST Logix | [DISHWASHING_Logix_ST.st](03_Structured_Text/DISHWASHING_Logix_ST.st) · [auxiliares](03_Structured_Text/Tags_auxiliares_Logix.csv) | Fuente corregida 1/0; verificación de controlador 0 errores, 36 advertencias; prueba básica en Emulate |
| ST IEC | [DISHWASHING_IEC61131_ST.st](03_Structured_Text/DISHWASHING_IEC61131_ST.st) | Traducción con declaraciones y TON; compilación pendiente |
| Diagramas | [Fuentes PlantUML y DOT](04_PlantUML/) · [PNG/SVG](04_PlantUML/render/) | D01–D07 renderizados con Graphviz; variante nativa D07 conservada, parser PlantUML no ejecutado |
| Etiquetas | [Diccionario CSV](05_Diccionario_OPC/Diccionario_tags_OPC.csv) | 65 tags cotejados con L5X; verificación cruzada con escena incorporada |
| Trazabilidad | [Matriz de 53 rungs](06_Verificacion/Matriz_Ladder_ST_PlantUML.csv) | Relación Ladder → ST → nodo del diagrama |
| Comprobaciones | [Resultado estático](06_Verificacion/Resultado_verificacion_estatica.txt) · [Procedimiento y limitaciones](06_Verificacion/LEEME_validacion.md) | Inspección estática más [validación Logix básica](06_Verificacion/Validacion_Logix_ST_V5.md) |

## Protocolo de ensayos (punto 4)

[Protocolo P04 y plantillas de registro](08_Protocolo_ensayos/README.md): criterios propuestos, inicialización, recuperación y trazabilidad de fallas. Se documentan los ocho forzamientos auxiliares no enlazados. Las plantillas originales se conservan para futuras pruebas. [Registro ejecutado](08_Protocolo_ensayos/07_Registro_ejecutado_P04.md), [capturas](09_Evidencias/README.md) y [nuevo lote](10_Resultados/README.md) documentan las comprobaciones reportadas.

## Diagrama del barrido real

![Orden de las siete llamadas JSR](04_PlantUML/render/D03_Barrido.svg)

## Parámetros cotejados con el L5X

| Elemento | Valor |
|---|---|
| Controlador | Emulate 5570, 33.011 |
| MainTask | Continua; watchdog 500 ms |
| Rungs | 53 = 46 de proceso + 7 JSR |
| Etiquetas | 65 (59 BOOL + 3 DINT + 2 TIMER + 1 COUNTER) |
| Emisor | PRE 15000 ms; umbral GEQ 12000 ms |
| Contador | PRE 15; no detiene al llegar al umbral |

**Integridad del original (SHA-256):** `4a45240ebdb2510055c3daa3992d4677311ceb4a7c17b42d5f4f644040aa2810`.

## Reproducción de los diagramas

D01–D07: `dot -Tsvg D07_Actividades_PlantUML.dot -o D07_Actividades_PlantUML.svg` desde `04_PlantUML/` (sustituir el nombre para cada diagrama). Los siete `.puml` principales encapsulan exactamente el DOT renderizado. Se conserva además `D07_Actividades_PlantUML_nativo.puml` como variante de sintaxis de actividades, aún sin ejecutar. Para verificar los envoltorios o la variante nativa, usar una instalación de PlantUML con Java y Graphviz: `java -jar plantuml.jar D07_Actividades_PlantUML.puml`. Las siete imágenes son reconstrucciones de la lógica documentada, no reproducciones pixel a pixel de las figuras del informe. [Ver D07 en formato vectorial](04_PlantUML/render/D07_Actividades_PlantUML.svg).

## Comprobación local

Desde la raíz: `python 06_Verificacion/verificar_paquete.py` (Python 3, biblioteca estándar).

## Alcance de las evidencias y observaciones

- **06:** ahora se incluyen el L5X original, la escena Factory I/O, ambas fuentes ST, PlantUML, matriz y mapa OPC de la escena. Se acredita verificación Logix con 0 errores y prueba básica; sigue pendiente IEC, parser nativo PlantUML y equivalencia integral.
- **09:** el inventario de etiquetas ya fue contrastado con la escena y se confirmaron **42 enlaces OPC reales**. Se incluye un protocolo de inicialización/recuperación; se adjuntan capturas de arranque, parada, reset y respuesta a error CNC1; otros casos quedan pendientes.
- **02, 03, 05:** nuevo lote de 15 piezas reportado, mediciones por ruta y 353 s de duración integral; se mantienen limitaciones de cronometraje, seguimiento y ventanas antiguas.

Fuentes técnicas de referencia: [Rockwell TONR](https://www.rockwellautomation.com/en-gb/docs/studio-5000-logix-designer/38-03/contents-ditamap/instruction-set/timer-and-counter-instructions/timer-on-delay-with-reset--tonr-.html), [Rockwell CTU](https://www.rockwellautomation.com/en-id/docs/studio-5000-logix-designer/37-02/contents-ditamap/instruction-set/timer-and-counter-instructions/count-up--ctu-.html). Estas páginas son de versiones posteriores; verificar disponibilidad y comportamiento en v33. La norma IEC 61131-3:2025 se cita en el informe, pero no se declara conformidad certificada.

**Antes de publicar:** revisar autorización para compartir el L5X, la escena y materiales de terceros. No subir claves, licencias ni datos privados. Mantener el informe y la réplica como entrega directa al docente.
