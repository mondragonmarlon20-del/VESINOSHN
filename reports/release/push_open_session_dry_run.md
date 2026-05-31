# Sesion guiada de validacion push_open

- estado: Exito
- inicio: 2026-05-31T01:10:53.863Z
- fin: 2026-05-31T01:11:01.387Z
- marker: PUSHOPEN_20260530_201053
- uid: luDzuyNBbtR1Xdb8BkT1XbZ5Egx2
- colonia_id: bo_el_centro
- device: (no especificado)
- package: hn.vecino.vecino_hn
- dry_run: true
- with_smoke: false

## Pasos ejecutados
1. [OK] npm run notification:test -- --uid luDzuyNBbtR1Xdb8BkT1XbZ5Egx2 --title "[PUSHOPEN_20260530_201053] Prueba directa UID" --body "Valida llegada en bandeja y apertura desde notificacion del sistema." --dry-run
2. [OK] npm run alert:push -- --colonia-id bo_el_centro --title "[PUSHOPEN_20260530_201053] Prueba alerta critica" --body "Toca para abrir VecinoHN y verificar flujo de alerta." --send-fcm --dry-run
3. [OK] npm run summary:push -- --colonia-id bo_el_centro --title "[PUSHOPEN_20260530_201053] Prueba resumen diario" --body "Toca para abrir feed y validar push_open de resumen." --send-fcm --dry-run

## Checklist manual en telefono
- [ ] Bandeja sistema: notificacion directa UID con marker visible.
- [ ] Apertura correcta al tocar notificacion directa UID.
- [ ] Bandeja sistema: alerta critica con marker visible.
- [ ] Apertura correcta al tocar alerta critica.
- [ ] Bandeja sistema: resumen diario con marker visible.
- [ ] Apertura correcta al tocar resumen diario hacia feed.
- [ ] Sin crash ni freeze despues de las 3 aperturas.

## Evidencia visual sugerida
- captura_directa_bandeja:
- captura_directa_apertura:
- captura_alerta_bandeja:
- captura_alerta_apertura:
- captura_resumen_bandeja:
- captura_resumen_apertura:

## Resultado
- [ ] APROBADO
- [ ] BLOQUEADO
- detalle:
