# Sesion guiada de validacion push_open

- estado: Exito
- inicio: 2026-05-31T01:11:06.754Z
- fin: 2026-05-31T01:11:18.794Z
- marker: PUSHOPEN_20260530_201106
- uid: luDzuyNBbtR1Xdb8BkT1XbZ5Egx2
- colonia_id: bo_el_centro
- device: RFCT40R6Q9Z
- package: hn.vecino.vecino_hn
- dry_run: false
- with_smoke: true

## Pasos ejecutados
1. [OK] npm run pilot:smoke -- --device RFCT40R6Q9Z --package hn.vecino.vecino_hn
2. [OK] npm run notification:test -- --uid luDzuyNBbtR1Xdb8BkT1XbZ5Egx2 --title "[PUSHOPEN_20260530_201106] Prueba directa UID" --body "Valida llegada en bandeja y apertura desde notificacion del sistema."
3. [OK] npm run alert:push -- --colonia-id bo_el_centro --title "[PUSHOPEN_20260530_201106] Prueba alerta critica" --body "Toca para abrir VecinoHN y verificar flujo de alerta." --send-fcm
4. [OK] npm run summary:push -- --colonia-id bo_el_centro --title "[PUSHOPEN_20260530_201106] Prueba resumen diario" --body "Toca para abrir feed y validar push_open de resumen." --send-fcm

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
