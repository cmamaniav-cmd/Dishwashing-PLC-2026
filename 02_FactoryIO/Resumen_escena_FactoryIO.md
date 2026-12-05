# Escena Factory I/O incorporada y verificada

**Archivo incorporado:** `diswashin.factoryio`  
**Integridad SHA-256:** `fa9b13d20675e25c691047540146f413d2d41723784707c1d974b9efc70baaf7`

## Datos generales de la escena

- Tipo: `MySavedScene`
- Versión de Factory I/O: `2.2.2`
- Fecha interna del archivo: `2026-12-03 06:09:06`
- Objetos en la escena: **54**
- Servidor OPC configurado: **RSLinx OPC Server**
- Items OPC definidos: **70**
- Items OPC enlazados a puntos reales de la escena: **42**
  - Entradas desde la escena hacia el PLC: **10**
  - Salidas desde el PLC hacia la escena: **32**
- Items OPC no enlazados en la escena: **28**

## Resultado de la comprobación

La escena **sí permite verificar la observación de reproducibilidad y comunicación OPC**. Se confirmó que existen **42 enlaces guardados** entre la escena y el PLC, exactamente el número declarado en el informe. Estos enlaces quedaron tabulados en `Mapa_OPC_escena.csv`.

También se confirmó la presencia en la escena de:

- 1 emisor principal (`emisor1`) y 3 emisores de salida.
- 2 centros de mecanizado con señales de `start`, `reset`, `is busy`, `has error` y `opened`.
- 1 sensor difuso de entrada (`sensor_entrada`).
- 1 sensor de visión numérico (`sensor_de_vision`).
- 1 pusher con límites delantero y trasero.
- 1 sorter de tres direcciones (`avance`, `izquierda`, `derecha`).
- Las bandas, spur conveyors y transportadores de salida mencionados en el proyecto.

## Hallazgos relevantes

1. Los **70 items OPC** están configurados en Factory I/O, pero **solo 42 están enlazados** físicamente a un punto de la escena. Los 28 restantes aparecen creados en el servidor OPC, aunque sin conexión directa en la escena. Esto **no es un error necesariamente**, pero debe explicarse como parte del diseño del proyecto.
2. Los 42 símbolos enlazados **existen en el L5X**. Si el revisor desea, puede cotejarse uno a uno usando `Mapa_OPC_escena.csv` y `Diccionario_tags_OPC.csv`.
3. Se detectó el item `[PLC]motot_lav_2` con esa ortografía en la escena. Debe respetarse tal cual al describir el archivo, aunque en la redacción conviene señalar que se trata del nombre efectivamente usado en la escena.
4. La escena aportada se llama `diswashin.factoryio`, nombre distinto al citado en el informe (`diswashing 3122026.factoryio`). Si el docente pregunta por ello, puede indicarse que **la evidencia entregada corresponde a la escena original recibida**, cuyo nombre de archivo actual es el que figura en este repositorio.

## Archivos relacionados

- `diswashin.factoryio`: escena original.
- `Mapa_OPC_escena.csv`: tabla de los 70 items OPC, con sus 42 enlaces confirmados.
- `../05_Diccionario_OPC/Diccionario_tags_OPC.csv`: diccionario de 65 etiquetas del L5X.
- `../01_PLC/PLC_definitivo_Ladder.L5X`: programa Ladder original.

## Alcance

Esta verificación es **estática/documental**. Acredita la existencia de la escena, su estructura, el servidor OPC configurado y los puntos enlazados. **No sustituye** una demostración en vivo de ejecución o una batería experimental adicional.
