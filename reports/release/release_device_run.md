# Evidencia de release checklist

- estado: Exito
- inicio: 2026-05-30T22:53:23.286Z
- fin: 2026-05-30T22:53:59.155Z
- duracion: 0m 36s

## Opciones usadas
- skipFlutter: true
- skipSmoke: false
- runCriticalWidgets: true
- runOpsDryRun: true
- device: RFCT40R6Q9Z
- packageName: hn.vecino.vecino_hn
- opsColoniaId: bo_el_centro
- opsUid: (no especificado)

## Pasos ejecutados
1. [OK] npm run pilot:check (0m 1s)
2. [OK] flutter test test/widget_test.dart --plain-name "opens kept visible moderation resolution in focused feed from notifications" (0m 9s)
3. [OK] flutter test test/widget_test.dart --plain-name "refreshes notifications and clears feed badge after mark all read" (0m 9s)
4. [OK] flutter test test/widget_test.dart --plain-name "shows own colonia posts before vecinas autorizadas" (0m 8s)
5. [OK] npm run notification:test -- --dry-run (0m 2s)
6. [OK] npm run alert:push -- --colonia-id bo_el_centro --dry-run (0m 2s)
7. [OK] npm run summary:push -- --colonia-id bo_el_centro --dry-run (0m 2s)
8. [OK] npm run pilot:smoke -- --device RFCT40R6Q9Z --package hn.vecino.vecino_hn (0m 3s)

## Validaciones manuales restantes
- Validar push real en dispositivo (recepcion fuera de la app y apertura desde bandeja del sistema).
- Confirmar flujo en dos sesiones reales cuando aplique.
