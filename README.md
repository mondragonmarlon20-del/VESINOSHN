# VecinoHN

Base inicial de la app hiperlocal VecinoHN para Honduras.

## Estado actual

1. Flutter base configurado.
2. Firebase enlazado al proyecto `vecinohn-hn`.
3. Auth, analytics y crashlytics base conectados.
4. Feed y colonias preparados para leer Firestore con fallback local.
5. El feed ya puede leer `daily_summaries` reales por colonia para mostrar el resumen del dia.
6. El feed ya mezcla colonia propia y colonias vecinas autorizadas, priorizando la colonia propia.
7. La app ya muestra un centro de `notifications` real y genera avisos cuando moderacion resuelve una publicacion.
8. La app ya incluye un `panel admin` basico para revisar rol, estado de cuenta, UID y accesos operativos criticos.
9. El feed y el `daily summary` ya guardan cache local con `Isar` para soportar lectura offline y fallback local cuando Firestore falla.
10. La pantalla de `Nueva publicacion` ya guarda y restaura un borrador local por usuario/colonia para no perder texto al cerrar o salir del composer.
11. Si publicar falla por un error recuperable de red/Firestore, la publicacion se guarda como `pending_sync` local, aparece arriba en el feed del propio usuario con una marca visual, muestra un banner de `cola de envio` con conteo visible, permite `Reintentar ahora` o `Descartar`, tiene una pantalla dedicada `Cola de envio` para revisar pendientes y la app intenta reenviarla automaticamente cuando la sesion ya esta lista.
12. La app ya incluye una pantalla minima de `Verificacion` para ver el nivel actual, explicar los niveles del MVP y solicitar una revision basica que deja el perfil en `recibo_pendiente`.
13. El composer ya aplica la politica minima de alertas del MVP: solo `alerta` puede marcarse como `urgente`, se informa el limite de `2 alertas por hora` y el repositorio bloquea localmente excesos antes de publicar o encolar.
14. El feed ahora separa `Alertas recientes` del resto de publicaciones, pone primero las alertas urgentes dentro de esa seccion y resalta visualmente las que requieren atencion inmediata.
15. Cuando existen alertas urgentes visibles, el feed muestra un `Centro rapido de alertas` con acceso directo a la bandeja de notificaciones y accion de refresco para revisar seguimiento sin salir del flujo principal.
16. La bandeja de `Notificaciones` ahora separa `Alertas criticas` del resto de actividad y cada tarjeta muestra etiquetas claras de tipo, prioridad y estado de lectura para que el seguimiento urgente no se mezcle con eventos normales.
17. La seccion `Alertas criticas` dentro de `Notificaciones` ahora incluye acciones rapidas `Ir al feed` y `Marcar revisadas`, reutilizando las rutas y el marcado de lectura ya disponibles para cerrar el seguimiento sin friccion.
18. Las alertas criticas en `Notificaciones` ya distinguen visualmente etapas de `Confirmada`, `Actualizacion` y `Cierre`, derivadas del tipo de notificacion para que el seguimiento de una misma emergencia no se vea plano.
19. Cada alerta critica en `Notificaciones` ya expone acciones por etapa: abrir el seguimiento en el feed y marcar individualmente la confirmacion, actualizacion o cierre como revisado, sin depender de marcar toda la bandeja.
20. Cuando una accion de alerta critica abre el feed, la ruta ahora lleva el `postId` relacionado y el feed resalta esa publicacion con contexto visible para que el usuario no vuelva a un estado generico.
21. Si esa publicacion objetivo no llega en la primera pagina del feed, la app intenta resolverla por `postId` mediante el repositorio/cache del feed y aun asi la muestra resaltada dentro del contexto local permitido.
22. Las cards del feed ahora abren un `Detalle de publicacion` liviano en un sheet, de modo que una alerta enfocada puede aterrizar en el post correcto y abrir su contexto preciso sin crear una pantalla social compleja; si el reporte esta bloqueado por estado de cuenta o sesion, el detalle se mantiene abierto y no pierde contexto.
23. Cuando un reporte se envia con exito, la publicacion se oculta de inmediato del feed local mientras backend/moderacion reflejan el estado `under_review`, evitando que el usuario siga interactuando con el mismo post recien reportado.
24. La bandeja `Notificaciones` ahora muestra una seccion local `Contenido en revision` para reportes enviados con exito; esa senal persiste en el dispositivo, se puede descartar con `Entendido` y se archiva automaticamente cuando ya existe una notificacion remota de `moderacion_resuelta` para el mismo post.
25. La `Cola de moderacion` ahora carga casos con contexto enriquecido desde origen: autor, colonia, cantidad acumulada de reportes y ultimo reportante. Cada card muestra resumen ejecutivo, chips legibles de motivo/estado, un detalle expandible del impacto de la decision y permite resolver el caso directamente desde la UI.
26. La cola de moderacion ya puede abrir la publicacion exacta en el feed usando `postId`, pero con contexto propio de revision: el feed distingue entre foco por alerta y foco por moderacion para no reutilizar mensajes incorrectos al inspeccionar contenido antes de resolverlo.
27. Las notificaciones de `moderacion_resuelta` ahora distinguen el resultado aplicado: si la publicacion sigue visible, la bandeja muestra la decision y permite abrir el post exacto en el feed con contexto de resultado; si fue ocultada, informa la resolucion sin ofrecer un destino inexistente y deja marcar la decision como leida desde la misma tarjeta.
28. El `Panel admin` ya incluye una seccion operable de `Solicitudes de verificacion`: lista perfiles en `recibo_pendiente`, muestra su contexto basico y permite aprobar manualmente la verificacion minima del MVP desde la misma pantalla.
29. El `Panel admin` ahora tambien incluye `Usuarios operables`: lista perfiles no-admin y permite cambiar su `estado_cuenta` entre `activa`, `limitada`, `suspendida` y `baneada`, reutilizando las restricciones ya aplicadas por el feed, el composer y las interacciones.
30. La capa de `Analytics` y `Crashlytics` ahora sincroniza `authUid`, `coloniaId` y `sessionStage` con la sesion activa para que los eventos y errores queden mejor atribuidos por usuario y colonia.
31. Se agrego un workflow de GitHub Actions para ejecutar `flutter analyze`, `flutter test` y un build debug de APK como base de CI del MVP.
32. Se agregaron reglas base de `Firebase Storage` para uploads de usuario, uploads de publicaciones y recursos publicos con acceso restringido y validacion minima de imagen.
33. Se agrego una prueba de acceso a moderacion basada en roles para validar que solo `admin` y `moderador` quedan habilitados desde la capa de providers.
34. El `Panel admin` ahora muestra una seccion de `Actividad admin reciente` con las ultimas acciones auditadas desde la misma consola operativa, incluyendo actor, accion y objetivo.
35. La politica de reputacion para reportes ya esta activa: moderacion ajusta `reputacion_base` segun el resultado del caso, el panel admin la muestra y la UI bloquea el reporte antes de enviarlo cuando la cuenta ya quedo limitada por actividad previa.
36. La app ya interpreta aperturas desde push (`push_open`): registra analytics, refresca la bandeja de notificaciones y navega al feed enfocado o a `Notificaciones` segun el payload recibido.

## Seed de datos piloto

El archivo [SEED_DATOS_PILOTO.json](SEED_DATOS_PILOTO.json) contiene datos de ejemplo para desarrollo.

No son datos reales confirmados. Se usan para:

1. poblar `colonias`
2. poblar `daily_summaries`
3. poblar `posts`
4. mantener el piloto funcional mientras se valida el flujo

## Seeder Firestore

Se agregó un seeder en `scripts/seed_firestore.mjs`.

## Asignación segura de rol

Se agregó un script administrativo en `scripts/set_user_role.mjs` para promover un usuario a `moderador` o `admin` sin depender de reglas cliente.

```powershell
npm run user:role -- --uid <firebase_uid> --role moderador
```

Si no defines `GOOGLE_APPLICATION_CREDENTIALS`, el script intenta usar Application Default Credentials.

## Emision de alertas criticas

Se agregó un script administrativo en `scripts/broadcast_alert_notification.mjs` para emitir una alerta crítica a todos los usuarios de una colonia y, opcionalmente, enviar FCM real usando los `push_tokens` guardados.

```powershell
npm run alert:push -- --colonia-id bo_el_centro --post-id <post_id> --title "Alerta critica" --body "Revisa el feed para seguir la emergencia."
```

Con `--send-fcm`, el script también dispara push real y usa el payload `tipo/post_id` compatible con `push_open` dentro de la app.

```powershell
npm run alert:push -- --colonia-id bo_el_centro --post-id <post_id> --send-fcm
```

Usa `--dry-run` para inspeccionar cuántos usuarios serían impactados antes de escribir documentos o enviar pushes.

## Emision de resumen diario

Se agregó un script administrativo en `scripts/broadcast_daily_summary_notification.mjs` para enviar el resumen diario a todos los usuarios de una colonia, con opcion de push real por FCM.

```powershell
npm run summary:push -- --colonia-id bo_el_centro --fecha 2026-05-30 --title "Resumen diario" --body "Tu resumen diario ya esta disponible."
```

Con `--send-fcm`, el script también envía push real usando los `push_tokens` guardados.

```powershell
npm run summary:push -- --colonia-id bo_el_centro --fecha 2026-05-30 --send-fcm
```

Usa `--dry-run` para validar el alcance antes de crear notificaciones o enviar push.

## Reinicio de estado piloto

Se agregó un script administrativo en `scripts/reset_pilot_state.mjs` para limpiar reportes y cola de moderación, y restaurar publicaciones del piloto a `published`.

```powershell
npm run reset:pilot
```

Por defecto reinicia solo los posts definidos en `SEED_DATOS_PILOTO.json`.

```powershell
npm run reset:pilot -- --all-posts
```

Usa `--all-posts` si también quieres restaurar publicaciones creadas durante pruebas manuales.

### Instalar dependencia del seeder

```powershell
npm install
```

### Ejecutar validación seca

```powershell
npm run seed:firestore -- --dry-run
```

### Ejecutar seed real

Necesitas una credencial administrativa JSON de Firebase/Google Cloud.

```powershell
$env:GOOGLE_APPLICATION_CREDENTIALS="C:\ruta\service-account.json"
npm run seed:firestore
```

### Variables opcionales

```powershell
$env:FIREBASE_PROJECT_ID="vecinohn-hn"
$env:SEED_FILE="SEED_DATOS_PILOTO.json"
```

## Verificacion de piloto

```powershell
npm run pilot:check
```

Este comando valida que existan el seed piloto, las reglas de Firestore y Storage, el workflow de CI y las pruebas minimas de seguridad antes de cerrar el piloto.

## Smoke QA en telefono

```powershell
npm run pilot:smoke -- --device RFCT40R6Q9Z --package hn.vecino.vecino_hn
```

Este comando valida que la app esta instalada en el dispositivo indicado y que puede abrirse por ADB/launcher.

## QA de piloto completa

```powershell
npm run pilot:check
npm run pilot:smoke -- --device RFCT40R6Q9Z --package hn.vecino.vecino_hn
```

Estos dos comandos cubren la preparacion y el smoke de salida a piloto.

## Checklist unico de release

Para no ejecutar comandos sueltos, puedes correr una rutina unica que encadena:

1. `flutter analyze`
2. `flutter test`
3. `npm run pilot:check`
4. `npm run pilot:smoke`

Si agregas `--critical-widgets`, tambien ejecuta checks widget enfocados en:

1. `moderacion_resuelta -> feed enfocado`
2. `actualizar + marcar leidas` en notificaciones y limpieza de badge
3. prioridad de feed para colonia propia

Si agregas `--ops-dry-run`, ejecuta validaciones operativas sin escribir datos:

1. `notification:test --dry-run`
2. `alert:push --dry-run`
3. `summary:push --dry-run`

Si agregas `--ops-live`, ejecuta validaciones operativas reales (Firestore + FCM):

1. `notification:test` para un `uid` objetivo
2. `alert:push --send-fcm`
3. `summary:push --send-fcm`

Requisitos para `--ops-live`:

1. `GOOGLE_APPLICATION_CREDENTIALS` o `FIREBASE_SERVICE_ACCOUNT` configurado
2. `--ops-live-colonia-id` definido
3. `--ops-live-uid` definido

Si agregas `--evidence`, se genera un reporte Markdown con estado, duracion y pasos ejecutados en `reports/release/`.
Tambien puedes definir ruta manual con `--evidence-file`.

```powershell
npm run release:checklist -- --device RFCT40R6Q9Z --package hn.vecino.vecino_hn
```

Opciones utiles:

```powershell
npm run release:checklist -- --skip-smoke
npm run release:checklist -- --skip-flutter --device RFCT40R6Q9Z
npm run release:checklist -- --critical-widgets --skip-smoke
npm run release:checklist -- --ops-dry-run --ops-colonia-id bo_el_centro --skip-smoke
npm run release:checklist -- --ops-dry-run --ops-colonia-id bo_el_centro --ops-uid <firebase_uid> --skip-smoke
npm run release:checklist -- --ops-live --ops-live-colonia-id bo_el_centro --ops-live-uid <firebase_uid> --skip-smoke --evidence
npm run release:checklist -- --skip-smoke --evidence
npm run release:checklist -- --skip-smoke --evidence-file reports/release/release_manual.md
```

## Validación del proyecto Flutter

```powershell
flutter analyze
flutter test
```

## Validaciones manuales pendientes para release

Estas validaciones se dejan pendientes hasta generar la siguiente compilacion release firmada.

1. Con dos sesiones reales en telefono, confirmar entrega end-to-end de push (recepcion fuera de la app y apertura desde bandeja del sistema).
2. Si al momento del release sigue existiendo un solo telefono, usar `npm run notification:test -- --uid <firebase_uid>` como apoyo para inyectar una notificacion de prueba.
3. Ese script requiere `GOOGLE_APPLICATION_CREDENTIALS` apuntando a una service account JSON valida del proyecto Firebase.

Antes de correr el smoke de dispositivo, valida que ADB detecte el telefono:

```powershell
adb devices -l
```

Si no aparece en la lista, conecta el cable USB, habilita depuracion USB y acepta la huella RSA en el telefono.

Comando final recomendado para cierre pre-release completo:

```powershell
npm run release:checklist -- --device RFCT40R6Q9Z --package hn.vecino.vecino_hn --critical-widgets --ops-dry-run --ops-colonia-id bo_el_centro --evidence-file reports/release/release_device_run.md
```

Para estandarizar la validacion manual OS-level (bandeja del sistema + apertura), genera un formulario Markdown ligado a la evidencia live:

```powershell
npm run release:manual-form -- --source-evidence reports/release/release_ops_live_success.md
```

Si quieres una ruta fija:

```powershell
npm run release:manual-form -- --source-evidence reports/release/release_ops_live_success.md --output reports/release/push_open_manual_validation.md
```

Para ejecutar una sesion guiada de push_open con marker unico (directa UID + alerta + resumen) y generar reporte manual automaticamente:

```powershell
npm run release:push-open-session -- --uid <firebase_uid> --colonia-id bo_el_centro --device RFCT40R6Q9Z --with-smoke --output reports/release/push_open_session_live.md
```

Modo seguro para validar contrato sin enviar pushes reales:

```powershell
npm run release:push-open-session -- --uid <firebase_uid> --colonia-id bo_el_centro --dry-run --output reports/release/push_open_session_dry_run.md
```

Para consolidar todas las evidencias de salida en un unico reporte final con veredicto:

```powershell
npm run release:final-summary -- --checklist-evidence reports/release/release_ops_live_success.md --push-session-evidence reports/release/push_open_session_live.md --manual-validation reports/release/push_open_manual_validation.md --output reports/release/release_final_summary.md
```
