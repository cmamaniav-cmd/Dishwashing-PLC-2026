> **Documento histórico de la revisión anterior.** Para el estado vigente, consultar `README.md` en la raíz y `06_Verificacion/Validacion_FINAL.md`. No interpretar sus pendientes como estado actual.

# Actualización V5 — texto de incorporación al informe y respuesta al docente

Proyecto: Replicación académica de una línea automatizada de lavado, clasificación y recepción de vajilla. Autores: Rely Abiega Ccahuana y Cristhian Erick Mamani Avila.

Base de revisión: Informe_Tecnico_Final_Dishwashing_2026_IEC.pdf, §§3, 4, 6, 7, 8, 10 y 11; Respuesta_14_Observaciones_Informe_Final_2026_IEC.docx. Este archivo propone inserciones y sustituciones; no es una revisión maquetada de dichos documentos. Mantener ambos como entrega directa al docente, no en el repositorio público. Actualizar páginas tras incorporar cambios.

## Informe: texto listo para adaptar

### §3.3 — Protocolo de evaluación
Para nuevas corridas se proponen como metas académicas SIL una efectividad global ≥90 %, exactitud condicional ≥95 %, pérdidas ≤10 %, disponibilidad operativa observada ≥95 %, ausencia de atascos no inducidos, balance cerrado y margen temporal positivo considerando incertidumbre. Los criterios son prospectivos, no normativos ni definidos antes de los ensayos anteriores. Se verificaron de manera básica arranque, parada, reset y respuesta a error CNC1; el protocolo de pruebas conserva los casos pendientes. El primer lote histórico, con 13/15 entregas, no alcanzaría el umbral global propuesto.

### §6.5 — Inventario e inicialización
El cotejo estático del L5X y la escena identifica 65 tags de controlador y 70 ítems OPC configurados, de los cuales 42 están enlazados (10 entradas y 32 salidas). Se identifican ocho fuerzas guardadas en salidas auxiliares no enlazadas. En pruebas complementarias se observaron el estado detenido, arranque, parada, contador reiniciado a cero (PRE=15) y restauración del permiso CNC1 tras retirar su error simulado. No se demuestra recuperación mecánica completa ni todos los casos de falla. Las capturas y el inventario acompañan la entrega técnica.

### §7 — Structured Text
La versión Logix fue adaptada mediante asignaciones booleanas numéricas 1/0, debido al rechazo de TRUE/FALSE en el entorno de ensayo. Se configuró MainRoutine con una única JSR a texto_estructurado y cinco etiquetas auxiliares. La verificación del controlador mostró 0 errores y 36 advertencias, entre ellas referencias destructivas duplicadas a etiquetas compartidas con rutinas Ladder conservadas. El controlador emulado quedó en Remote Run, Controller OK, sin fuerzas y con enlace Backplane 2. Se observaron Sistema_on, motores de entrada y unión y ambos permisos CNC activos; temporizador ACC=7000 ms en una captura, contador ACC=2 y piezas en transporte hasta la zona de recepción. Estos resultados acreditan ejecución básica, no equivalencia temporal exhaustiva ni recepción correcta de todas las clases en ST. La versión IEC sigue siendo una traducción de referencia no compilada. Sustituir los literales TRUE/FALSE solo en el listado Logix, no en IEC. La fuente incluida se reconstruyó desde el listado corregido; no se recibió exportación ACD de prueba.

### §8.5–8.7 — Caudal, ciclo y ventanas
Los tres lotes históricos mantienen sus recuentos originales: 45 emisiones, 41 entregas correctas y cuatro pérdidas por caída CNC. Las ventanas declaradas de 238/240/240 s suman 718 s; 205,57 piezas/h es un indicador descriptivo condicionado a la correspondencia entre recuentos y ventanas disjuntas, cuyos extremos exactos no se registraron. No representa duración integral de un lote desde vacío hasta vaciado. En un nuevo ensayo de 15 piezas, los autores comunicaron 353 s entre primera emisión y última recepción y 15 entregas correctas. El caudal medio del lote completo fue 152,97 piezas/h. El cronometraje individual relativo reporta emisión=1 s, visión=100 s, salida sorter=102,5 s y recepción=143,5 s en cada registro; ciclo=142,5 s. La diferencia respecto al modelo nominal 14×15+142,5=352,5 s es 0,5 s; dada la medición manual, no se interpreta como precisión subsegundo. Se conservan por separado el ciclo histórico de 143 s y los tramos de 141 s. No se dispone de registro nuevo de disponibilidad o extremos de ventanas históricas.

### §8.3–8.4 y §8.8 — Clasificación y sincronización
El nuevo registro incluye 5 platos a izquierda, 5 cubiertos al centro y 5 tazones a derecha, 15/15 correctas reportadas, sin pérdidas reportadas. La matriz de confusión por destino observado se incorpora como anexo. Los códigos esperados son respectivamente 4, 1 y 6; no se registró cada lectura cruda de visión. Se comunicó una pieza por pulso y siete intervalos de 15 s en la comprobación de alimentación. Se midió un tránsito manual de 2,5 s por cada ruta del sorter, con margen nominal de 12,5 s respecto de la cadencia de 15 s. El margen no constituye garantía de asociación pieza–orden: faltan separación efectiva en visión por ruta, latencia, trazas sincronizadas y un mecanismo FIFO. En el ensayo anterior de cinco piezas se reportó tránsito de 2 s y separación de 15 s; no combinar ambas sesiones. Las cifras de este nuevo lote no sustituyen la efectividad histórica del 91,11 %.

### §§10–11 — Limitaciones y conclusiones
La réplica SIL dispone de una entrega técnica reproducible con L5X, escena, dos fuentes ST, mapas, diagramas y evidencias. La comprobación Logix básica amplía el alcance inicial sin certificar equivalencia integral; la traducción IEC no está compilada. El nuevo lote de 15 piezas aporta un registro por clase y una duración integral reportada, con limitaciones de cronometraje manual y ausencia de trazas sincronizadas. El sorter opera con retención de estado lateral, sin FIFO; el margen temporal observado no prueba robustez ante acumulaciones. No se extrapolan métricas a una planta física ni se afirma seguridad certificada.

## Respuesta a observaciones — cambios para la réplica existente

| Observación | Actualización defendible | Límite restante |
|---|---|---|
| 01 Alcance | Mantener recepción virtual, no almacenamiento robotizado. | Sin nuevo ensayo de Stacker Crane. |
| 02 Cuantitativa | Añadir protocolo prospectivo, lote nuevo de 15/15, 353 s, 152,97 p/h y ciclo individual reportado de 142,5 s. | Ventanas antiguas sin extremos, sin corridas independientes repetidas ni disponibilidad nueva. |
| 03 Clases | Adjuntar traza individual y matriz con 5 unidades correctas por clase. | Códigos esperados, no lecturas crudas por pieza. |
| 04 Aporte | Mantener réplica educativa SIL. | No se afirma novedad experimental industrial. |
| 05 Sincronización | 2,5 s por cada ruta, margen nominal 12,5 s respecto a emisión, registro de destinos. | Sin FIFO ni garantía de margen mínimo en visión. |
| 06 Reproducibilidad | Entregar L5X y escena íntegros, 65 tags, mapa OPC, 53 rungs, fuentes ST, diagramas y evidencia Logix 0 errores/36 advertencias y Remote Run. | IEC, parser PlantUML, exportación ACD de prueba y equivalencia integral pendientes. |
| 07 Seguridad | Mantener límites SIL y respuesta básica a error CNC1. | Sin validación física ni función de seguridad certificada. |
| 08 Resumen | Mantener resultados históricos y distinguir lote complementario. | No combinar tasas ni extrapolar. |
| 09 Inventario | Confirmar 42 enlaces, 70 ítems, 8 fuerzas auxiliares y comprobaciones iniciales/paro/reset. | No certifica estado inicial de todos los lotes ni todos los fallos. |
| 10 Sintaxis | Actualizar Logix a 1/0 y conservar identificadores originales. | IEC no compilado. |
| 11 Ortografía | Mantener corrección del informe existente. | Sin cambio experimental. |
| 12 Legibilidad | Añadir diagramas SVG/PNG y fuente editable, capturas con índice. | Renderizados con Graphviz, no parser PlantUML. |
| 13 Fichas | Mantener carácter referencial. | Sin equipos físicos ensayados. |
| 14 Bibliografía | Mantener referencia IEC 61131-3:2025 y ASEE del informe. | No se declara certificación IEC. |

Remitir al docente los documentos corregidos y el enlace de repositorio solo cuando se haya publicado y comprobado su acceso. No afirmar publicación ni conformidad total sin verificar.
