# Resultados experimentales — actualización V5

## Nuevo ensayo Ladder (N = 15)
Fuente: registro individual y aclaraciones de los autores comunicadas en la conversación de trabajo del 4–5/12/2026. Se solicitó ejecutar Ladder original; no se aportó una captura específica del cambio de programa para este lote. Los datos se reproducen sin inventar marcas de tiempo ni alterar valores. Se reportaron 15 piezas, cinco por clase, con 15 destinos correctos y cero pérdidas. El cronómetro de cada pieza fue relativo a su propio recorrido (alternativa A confirmada); los 15 registros tienen idénticos valores 1, 100, 102,5 y 143,5 s. No son tiempos acumulados de un lote ni prueban que las piezas fueron emitidas a la vez. La resolución, dispersión real e independencia de mediciones no están acreditadas. La matriz de confusión usa clase y destino reportados; los códigos 4/1/6 son esperados según mapa, no lecturas individuales de visión.

- Tiempo emisión a visión: 99 s; visión a salida sorter: 2,5 s; salida a recepción: 41 s; total 142,5 s.
- Los 353 s se comunicaron como medición de lote completo desde la primera emisión a la última recepción. Caudal: 15 × 3600/353 = 152,97 piezas/h. Modelo nominal: 14 × 15 + 142,5 = 352,5 s; diferencia de 0,5 s, sin afirmar precisión subsegundo.
- La duración de ruedas se midió manualmente por ruta: 2,5 s para cada una. 15 − 2,5 = 12,5 s es margen nominal respecto a la cadencia de entrada, no un margen mínimo garantizado en visión; no se midieron aquí latencia sensor–actuador, separación efectiva en visión, ni simultaneidad de mandos. El cociente 2,5/15 = 16,67 % es ocupación nominal bajo espaciamiento uniforme.
- Ensayo anterior de cinco piezas: tránsito reportado de 2 s y separación de 15 s; rutas no identificadas. Se conserva separado. No se infiere FIFO ni seguimiento individual en el PLC.

## Resultados del informe original (N = 45)
Los tres lotes consecutivos originales se mantienen: 45 emisiones, 41 correctas y cuatro caídas CNC (91,11 % de efectividad global, 100 % condicional reportado y 8,89 % pérdidas). Ventanas comunicadas 238, 240 y 240 s; caudal descriptivo 205,57 piezas/h sujeto a correspondencia entre recepciones y ventanas disjuntas. Sus límites exactos no se reconstruyeron. El ciclo anterior 143 s y suma de tramos 141 s se conservan como mediciones diferentes. No se mezclan con el nuevo ensayo ni se reemplazan por el 100 % del lote nuevo. No se calcula disponibilidad nueva sin registro de paradas.

## Evidencia y alcance
Los CSV reproducen los datos reportados; no son exportaciones automáticas del PLC. No hay vídeo sincronizado, trazas de sensores por pieza ni verificación independiente. El lote nuevo aporta evidencia descriptiva de las tres clases y una ventana integral adicional, pero no sustituye corridas independientes repetidas ni validación estadística de aceptación.
