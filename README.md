# Lavavajillas PLC 2026 — versión FINAL
**Replicación académica de una línea automatizada de lavado, clasificación y recepción de vajilla**
Autores: Rely Abiega Ccahuana y Cristhian Erick Mamani Avila | Universidad Nacional de San Agustín de Arequipa | Diciembre de 2026.
Paquete complementario de reproducibilidad SIL, no control industrial certificado. Alcance hasta la recepción virtual; no almacenamiento robotizado ni validación física de lavado. El informe y la respuesta al evaluador se entregan por separado.
## Archivos principales
| Carpeta | Contenido |
|---|---|
|01_PLC|Ladder original y L5X de controlador ST aportado.|
|02_FactoryIO|Escena original, mapa OPC y configuración; ajuste experimental de 15 piezas documentado en captura.|
|03_Structured_Text|Fuentes históricas, ST extraído del L5X, proyecto CODESYS y ayudas para reconstruirlo.|
|04_PlantUML|Fuentes DOT/PUMl, imágenes SVG/PNG históricas y siete PNG PlantUML aportados.|
|05_Diccionario_OPC|Inventario original y comparación de tags Ladder–ST.|
|06_Verificacion|Matriz rung–ST–diagrama histórica, script estático, validación FINAL, estados de fallos y comparación funcional.|
|07_Apoyo_redaccion|Estado de las diez observaciones y antecedentes de redacción.|
|08_Protocolo_ensayos|Protocolo P04, plantillas, registros históricos y ejecución reportada FINAL.|
|09_Evidencias|Capturas históricas y nuevas, con índices.|
|10_Resultados|Conjuntos históricos separados de la nueva muestra de 45 piezas.|
## Resultados de esta revisión
Tres corridas independientes reportadas (15 piezas cada una); 45/45 destinos correctos, 353 s por corrida, caudal por ventana 152,97 piezas/h, disponibilidad observada 100 % según ausencia de paradas reportadas. Media del ciclo 143 s y varianza/desviación cero de los registros; no acreditan variabilidad real nula. 33 transiciones de distinta clase; margen calculado 12,5 s; seguimiento continuo no acreditado. Studio 5000 Verify Controller 0/0 y ejecución ST, CODESYS generación de código 0/0. Pruebas CNC2, desconexión OPC y estados del pusher. Rearranque automático OPC y bloqueo sin método/duración son limitaciones. Comparación Ladder–ST acotada a casos observados; no prueba formal.
## Leer primero
- [Estado de observaciones](07_Apoyo_redaccion/Estado_10_observaciones_FINAL.md)
- [Validación técnica](06_Verificacion/Validacion_FINAL.md)
- [Datos y límites](10_Resultados/FINAL/README.md)
- [Protocolo y reproducción](08_Protocolo_ensayos/Registro_FINAL.md)
- [Índice de nuevas evidencias](09_Evidencias/FINAL/Indice_capturas_FINAL.csv)
- [Proyecto CODESYS](03_Structured_Text/CODESYS/README.md)
Los nombres y textos de versiones previas se mantienen solamente como antecedentes, no como estado vigente. Verificar autorización de publicación de fuentes y capturas. No compartir licencias ni credenciales. La publicación GitHub FINAL todavía no está confirmada.
## Integridad
`MANIFIESTO_SHA256.txt` lista todas las entradas salvo el propio manifiesto. `python 06_Verificacion/verificar_paquete.py` verifica la base histórica; `python 06_Verificacion/verificar_FINAL.py` verifica manifiesto, exportación ST y resultados nuevos. Ninguno ejecuta un PLC ni certifica las mediciones.
