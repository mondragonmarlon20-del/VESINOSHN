# Evidencia de release checklist

- estado: Exito
- inicio: 2026-05-30T23:14:24.618Z
- fin: 2026-05-30T23:15:06.555Z
- duracion: 0m 42s

## Opciones usadas
- skipFlutter: true
- skipSmoke: false
- runCriticalWidgets: true
- runOpsDryRun: false
- runOpsLive: true
- device: RFCT40R6Q9Z
- packageName: hn.vecino.vecino_hn
- opsColoniaId: (no especificado)
- opsUid: (no especificado)
- opsLiveColoniaId: bo_el_centro
- opsLiveUid: luDzuyNBbtR1Xdb8BkT1XbZ5Egx2

## Pasos ejecutados
1. [OK] npm run pilot:check (0m 1s)
2. [OK] flutter test test/widget_test.dart --plain-name "opens kept visible moderation resolution in focused feed from notifications" (0m 10s)
3. [OK] flutter test test/widget_test.dart --plain-name "refreshes notifications and clears feed badge after mark all read" (0m 10s)
4. [OK] flutter test test/widget_test.dart --plain-name "shows own colonia posts before vecinas autorizadas" (0m 9s)
5. [OK] npm run notification:test -- --uid luDzuyNBbtR1Xdb8BkT1XbZ5Egx2 (0m 2s)
6. [OK] npm run alert:push -- --colonia-id bo_el_centro --send-fcm (0m 3s)
7. [OK] npm run summary:push -- --colonia-id bo_el_centro --send-fcm (0m 3s)
8. [OK] npm run pilot:smoke -- --device RFCT40R6Q9Z --package hn.vecino.vecino_hn (0m 3s)

## Validaciones manuales restantes
- Confirmar visualmente en telefono la recepcion y apertura desde bandeja del sistema para las notificaciones reales enviadas.
