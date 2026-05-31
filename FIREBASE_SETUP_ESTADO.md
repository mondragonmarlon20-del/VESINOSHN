# FIREBASE_SETUP_ESTADO

Estado actual real de la integración Firebase de VecinoHN.

## Lo que ya esta completado

1. Proyecto Firebase creado: `vecinohn-hn`.
2. App Android registrada con package name `hn.vecino.vecino_hn`.
3. `flutterfire configure` ejecutado correctamente.
4. Archivo generado: `lib/firebase_options.dart`.
5. Archivo generado: `android/app/google-services.json`.
6. Archivo creado: `.firebaserc` apuntando a `vecinohn-hn`.
7. Archivo `firebase.json` actualizado con configuración FlutterFire y Firestore.
8. Paquetes agregados: `firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_analytics`, `firebase_crashlytics`.
9. `main.dart` ya inicializa Firebase.
10. Analytics ya usa Firebase en runtime.
11. Crashlytics base ya quedó cableado en arranque.
12. Cloud Firestore API habilitada.
13. Base `(default)` de Firestore creada.
14. Reglas e índices desplegados al proyecto.
15. La sesión ya quedó preparada para restauración real desde FirebaseAuth + Firestore.
16. Perfil backend extraído a un repositorio dedicado sobre `users/{uid}`.
17. El seed Firestore ya existe como script Node reutilizable.
18. Firebase Authentication quedó habilitado con proveedor anónimo.
19. La validación real en teléfono ya confirmó creación de `users/{uid}` y rehidratación de sesión.
20. El índice compuesto de `posts` ya fue desplegado para la consulta del feed.
21. El feed remoto ya quedó validado en teléfono con publicaciones cargando desde Firestore.
22. La app ya permite crear publicaciones reales en `posts` desde el feed.
23. La creación real de posts ya fue validada extremo a extremo en teléfono y confirmada en Firestore.
24. La app ya permite reportar publicaciones y crear documentos en `reports`.
25. Cada reporte ahora crea también una entrada real en `moderation_queue` para moderación básica.
26. Al alcanzar el umbral de reportes, el post ahora cambia a `under_review` y sube su `reportes_count`.
27. La app ya expone una vista básica de `moderation_queue` para perfiles `admin` o `moderador`.
28. El UID actual de validación ya quedó promovido con rol real `moderador` en `users/{uid}`.
29. La cola de moderación ya permite resolver casos con acción manual sobre el post: mantener visible u ocultar.
30. Un mismo usuario ya no puede reportar dos veces la misma publicación; el reporte queda deduplicado por `post_id + reporter_uid`.
31. La escritura cliente sobre `users/{uid}` ya no puede autoelevar `rol`, `estado_cuenta` ni `nivel_verificacion`.
32. Ya existe un script administrativo para asignar rol real a un usuario sin depender de reglas cliente: `scripts/set_user_role.mjs`.
33. Cualquier reporte ahora mueve la publicación a `under_review` en el primer intento y la saca del feed público mientras se modera.
34. Ya existe un script administrativo para reiniciar el estado piloto: limpia `reports`, limpia `moderation_queue` y restaura posts a `published`.
35. El feed ya puede leer `daily_summaries` reales por colonia para poblar el resumen del dia.
36. El feed ya mezcla publicaciones de la colonia propia y de colonias vecinas autorizadas, con prioridad clara para la colonia propia.
37. Las reglas Firestore ahora restringen lectura de `posts` y `daily_summaries` a la colonia propia, vecinas autorizadas o perfiles moderadores.
38. La app ya expone un centro de `notifications` y crea notificaciones reales cuando moderacion resuelve un caso sobre una publicacion.
39. Las reglas e indices Firestore ya contemplan lectura propia y marcado como leida para `notifications`.

## Proyecto actual

```text
projectId: vecinohn-hn
android appId: 1:112013361180:android:25726b33e6113d0af85fd9
```

## Archivos clave ya presentes

1. `lib/firebase_options.dart`
2. `android/app/google-services.json`
3. `.firebaserc`
4. `firebase.json`
5. `firestore.rules`
6. `firestore.indexes.json`

## Bloqueo real actual

No hay un bloqueo operativo inmediato para el MVP actual. La base backend ya quedó funcional para autenticación anónima, perfil, sesión, colonias y feed.

## Siguiente capa tecnica inmediata

1. Validar en teléfono un caso real de moderacion y confirmar que el autor recibe una entrada en `notifications`.
2. Validar en teléfono que el feed mezcla colonia propia y vecinas autorizadas con prioridad correcta.
3. Evaluar si se necesita migración de documentos legacy generados durante la etapa de bootstrap y deduplicación.

## Validaciones manuales pendientes para release

Estas pruebas se difieren hasta la siguiente compilacion release firmada, porque hoy solo hay un telefono disponible y no es practico alternar usuarios en el mismo dispositivo.

1. Probar en telefono real el flujo completo `moderacion -> notifications` con dos sesiones reales: una cuenta vecina que publica y una cuenta moderadora que resuelve el caso.
2. Confirmar en telefono real que la cuenta autora recibe la notificacion, que la lista abre sin errores y que `Marcar leidas` limpia el badge del feed.
3. Revalidar en telefono real que el feed mezcla colonia propia y colonias vecinas autorizadas con prioridad correcta despues de instalar el build release.
4. Si sigue habiendo un solo telefono al momento del release, preparar una validacion asistida con script admin para crear una notificacion de prueba para el `uid` activo.
5. La validacion asistida con script admin requiere credenciales administrativas de Firebase/Google Cloud mediante `GOOGLE_APPLICATION_CREDENTIALS`.

## Validacion ya ejecutada

```powershell
npm run seed:firestore -- --dry-run
flutter analyze
flutter test
```

Resultado:

1. El seeder detecta correctamente 3 colonias y 6 posts en el archivo piloto.
2. `flutter analyze` limpio.
3. `flutter test` pasando.
4. El seed real quedó ejecutado con éxito: 3 colonias y 6 posts cargados.
5. La app ya crea `users/{uid}` cuando Authentication anónimo está activo.
6. La sesión se rehidrata en teléfono real y vuelve directo al feed tras reiniciar la app.
7. El índice de `posts` quedó operativo y el feed ya muestra publicaciones reales desde Firestore.
8. El feed ya expone una acción `Publicar` que crea documentos nuevos en `posts` para la colonia del usuario.
9. La publicación creada desde el teléfono ya quedó confirmada visualmente en la app y persistida en Firestore.
10. El feed ya expone una acción `Reportar` y Firestore acepta creación de documentos en `reports` con reglas publicadas.
11. Cada reporte nuevo ahora genera también un documento en `moderation_queue` con severidad y referencia al post reportado.
12. Cada reporte nuevo incrementa `reportes_count` del post y al tercer reporte lo mueve a `under_review`.
13. Los perfiles `admin` o `moderador` ya pueden abrir una superficie básica para revisar la cola de moderación.
14. El UID actual de pruebas ya puede leer la cola por `rol` real en Firestore, sin bootstrap temporal.
15. Los moderadores ya pueden resolver un caso y cambiar el estado del post a `published` o `hidden` desde la app.
16. Un usuario solo puede crear un reporte por publicación, evitando duplicados y casos repetidos en moderación.
17. El proyecto ya tiene una vía administrativa dedicada para asignar `rol` a usuarios sin abrir escalada por reglas cliente.
18. Todo post reportado entra a revisión inmediata, sin depender de acumular múltiples reportes del mismo contenido.
19. El estado piloto ya fue reiniciado una vez con éxito: 25 `reports` eliminados, 22 casos de moderación eliminados y 6 posts seed restaurados.

## Comandos de referencia ya usados

```powershell
firebase projects:create vecinohn-hn --display-name "VecinoHN"
flutterfire configure --project=vecinohn-hn --account=mondragonmarlon20@gmail.com --platforms=android --android-package-name=hn.vecino.vecino_hn --yes --overwrite-firebase-options
```
