> **Documento histórico de la revisión anterior.** Para el estado vigente, consultar `README.md` en la raíz y `06_Verificacion/Validacion_FINAL.md`. No interpretar sus pendientes como estado actual.

# Pruebas principales de inicialización y recuperación (Ladder)

Evidencia aportada en 09_Evidencias, grupos 01–04. El protocolo P04 es una propuesta prospectiva; estos resultados no acreditan todos sus criterios ni tres corridas independientes.

| Prueba | Observación | Estado |
|---|---|---|
| Conexión OPC | Driver RSLinx, 70 ítems; conexión visible y tags monitorizados | Comprobación básica |
| Inicialización | Sistema_on=0; contador ACC=0, PRE=15; t_emisor PRE=15000, ACC=0; pusher atrás=1 observado tras activar escena; CNC sin error | Parcial: capturas separadas, no checklist simultáneo completo |
| Arranque | stop_OK=1, Auto_mode=1, start_PB liberado; Sistema_on=1, motores y permisos CNC activos | Observado |
| Parada normal | stop_OK=0; Sistema_on=0; motor entrada/unión, emisor, permisos CNC y salidas sorter=0; temporizador ACC=0 | Observado |
| Reset de contador | ACC=8 antes, reset_contador=1, ACC=0 y PRE=15 después | Observado; liberación del reset no capturada |
| Error CNC1 | cnc1_error=1; cnc1_start=0; cnc2_start=1; cnc2_error=0; Sistema_on=1 | Observado; estímulo simulado reportado; no se acredita método exacto de forzado |
| Retirada de error CNC1 | cnc1_error=0; cnc1_start=1; CNC2 y Sistema_on=1 | Permiso restaurado; no prueba recuperación mecánica ni tiempo de recuperación |
| Auxiliares | Tres emisores secundarios configurados con Stackable Box; archivo XML indica ocho forzamientos auxiliares | Inspección estática y visual; exclusión dinámica no demostrada exhaustivamente |

No ejecutados/documentados completamente: error CNC2 inducido, pérdida OPC, pusher bloqueado, código desconocido, simultaneidad lateral, tiempos de recuperación, verificación de todos los canales en vivo. No se atribuye función de seguridad certificada a stop_OK.
