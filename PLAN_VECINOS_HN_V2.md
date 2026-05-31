# PLAN_VECINOS_HN_V2

VecinoHN  
Red hiperlocal para Honduras  
Plan ejecutable con fases, checklist y ruta de construcción sin estimación por semanas

## 1. Norte del producto

### Propósito
Convertir a VecinoHN en la primera app que un vecino abre para saber qué pasa en su colonia.

### Objetivo del MVP
Validar hábito diario local, no crecimiento masivo.

### Éxito del MVP
1. Vecinos abren la app varias veces al día.
2. El feed tiene contenido útil y reciente.
3. Las alertas importantes se consultan rápido.
4. Hay publicaciones nuevas de forma constante.
5. La moderación evita que el producto se deteriore.

### Principios innegociables
1. Hiperlocal real.
2. Offline-first obligatorio.
3. UI nunca consume Firestore directo.
4. Seguridad por colonia desde backend y reglas.
5. Privacidad extrema por defecto.
6. Rendimiento priorizado sobre efectos visuales.
7. Flujo simple: máximo 3 taps por acción crítica.
8. Estados loading, error y empty siempre visibles.
9. Toda lista paginada.
10. Toda decisión técnica debe proteger teléfonos baratos y mala señal.

## 2. Alcance real de Fase 1

### Sí entra en Fase 1
1. Autenticación.
2. Perfil básico.
3. Selección y vinculación de colonia.
4. Feed hiperlocal.
5. Creación de posts.
6. Categorías principales.
7. Alertas prioritarias.
8. Caché local con Isar.
9. Push notifications esenciales.
10. Reporte de contenido.
11. Moderación básica automática y manual.
12. Panel admin básico.
13. Analytics y Crashlytics.
14. Reglas Firestore y Storage.
15. Resumen diario versión inicial.

### No entra en Fase 1
1. Chat.
2. Mapas completos.
3. Directorio amplio.
4. Eventos avanzados.
5. Monetización.
6. Reputación avanzada con demasiadas reglas.
7. Verificación compleja multinivel completa.
8. Alcalde de colonia.
9. Funciones sociales no críticas.
10. Algoritmos sofisticados de recomendación.

### Regla práctica
Si una funcionalidad no mejora directamente uno de estos cuatro bucles, se mueve fuera del MVP:
1. Entrar y entender qué pasa.
2. Ver una alerta importante.
3. Publicar algo útil.
4. Mantener limpio el entorno.

## 3. Arquitectura objetivo

### Stack
1. Flutter 3.24+
2. Dart stable
3. Riverpod 2.5+
4. Firebase Auth
5. Cloud Firestore
6. Firebase Functions
7. Firebase Messaging
8. Firebase Storage
9. Firebase Analytics
10. Firebase Crashlytics
11. Isar Database

### Arquitectura
1. Clean Architecture ligera.
2. Estructura feature-first.
3. Repository Pattern.
4. DTOs separados de entidades de dominio.
5. Mappers explícitos.
6. Caché local como fuente de lectura inmediata.
7. Sync desde repositorio, no desde UI.

### Flujo obligatorio de datos
Firestore / Functions / Storage  
→ Data sources  
→ Repositories  
→ Isar cache  
→ Riverpod providers / notifiers  
→ UI

### Capas mínimas por feature
1. Domain
2. Data
3. Presentation

### Cada feature debe incluir
1. Modelos de dominio.
2. DTOs y mappers.
3. Repositorio abstracto.
4. Implementación remota.
5. Implementación de caché local.
6. Casos de uso mínimos.
7. Providers Riverpod.
8. Pantallas y widgets.
9. Estados loading / error / empty.

## 4. Estructura recomendada del proyecto

```text
/lib
  /app
    app.dart
    router.dart

  /core
    /constants
    /theme
    /network
    /storage
    /analytics
    /errors
    /utils
    /widgets

  /features
    /auth
    /feed
    /posts
    /profile
    /verification
    /notifications
    /moderation
    /admin
    /events
    /classifieds
    /chat
    /directory
    /security_alerts

  /shared
```

### Orden real de construcción
1. core
2. auth
3. profile
4. feed
5. posts
6. security_alerts
7. notifications
8. moderation
9. verification
10. admin
11. analytics hardening
12. testing y CI/CD

## 5. Modelo de datos priorizado

### Colecciones críticas para el MVP
1. users
2. colonias
3. posts
4. reports
5. notifications
6. daily_summaries
7. moderation_queue
8. app_config

### users
Campos mínimos MVP:
1. uid
2. nombre
3. apellido
4. foto_url
5. telefono_oculto
6. colonia_id
7. ciudad
8. depto
9. verificado
10. nivel_verificacion
11. rol
12. estado_cuenta
13. reputacion_base
14. ultimo_login
15. creado
16. actualizado
17. push_tokens
18. modo_ahorro_datos
19. modo_oscuro

### colonias
Campos mínimos MVP:
1. id
2. nombre
3. ciudad
4. depto
5. activa
6. vecinos_count
7. colonias_vecinas
8. posts_count
9. fundadores_count

### posts
Campos mínimos MVP:
1. id
2. uid
3. colonia_id
4. tipo
5. subtipo
6. texto
7. texto_normalizado
8. foto_url
9. thumb_url
10. likes_count
11. comentarios_count
12. reportes_count
13. estado
14. prioridad
15. anonimo_controlado
16. urgente
17. destacado
18. moderado_por_ia
19. moderado_manual
20. created_at
21. updated_at

### reports
1. id
2. post_id
3. reporter_uid
4. motivo
5. estado
6. created_at
7. resolved_at
8. resolved_by

### daily_summaries
1. id
2. colonia_id
3. fecha
4. resumen_texto
5. top_post_ids
6. created_at
7. enviado

## 6. Reglas funcionales clave

### Visibilidad
1. Usuario solo ve su colonia.
2. Usuario puede ver colonias vecinas solo si están autorizadas.
3. Alertas críticas pueden replicarse a colonias vecinas según política backend.
4. Feed principal prioriza colonia propia y después colonias vecinas.

### Publicación
1. Máximo 5 posts diarios.
2. Máximo 2 alertas por hora.
3. 1 imagen por post.
4. Cooldown mínimo de 30 segundos.
5. Todo post nuevo pasa por validación automática.
6. Posts de alto riesgo entran a revisión.

### Privacidad
1. Nunca mostrar dirección exacta.
2. Nunca mostrar teléfono.
3. Nunca mostrar coordenadas precisas.
4. Ubicación visible solo como colonia o barrio.
5. Formato de identidad visible: nombre + zona aproximada.

### Moderación
1. Política agresiva contra política partidaria.
2. Tolerancia baja al spam.
3. Tolerancia baja a insultos y amenazas.
4. Reportes válidos aumentan confianza del reportante.
5. Reportes abusivos deben tener penalización futura.

## 7. Fases del plan

## Fase 0. Definición ejecutable

### Objetivo
Cerrar decisiones base antes de construir.

### Entregables
1. Alcance final del MVP.
2. Catálogo de features por prioridad.
3. Reglas de visibilidad por colonia.
4. Esquema de datos MVP.
5. Eventos de analytics obligatorios.
6. Política mínima de moderación.
7. Criterios de publicación y reporte.
8. Estados de cuenta y roles.
9. Diccionario de tipos de posts.
10. Flujos críticos dibujados.

### Checklist
- Definir tipos de usuario.
- Definir roles admin y moderador.
- Definir estados de post.
- Definir niveles de verificación que sí entran al MVP.
- Definir categorías visibles en feed.
- Definir reglas para colonias vecinas.
- Definir scoring simple de prioridad.
- Definir cuándo un post genera push.
- Definir política de contenido prohibido.
- Definir métricas de éxito del lanzamiento.

## Fase 1. Base técnica del producto

### Objetivo
Dejar lista la plataforma para crecer sin romper arquitectura.

### Entregables
1. App shell.
2. Router.
3. Sistema base de tema.
4. Manejo de errores.
5. Configuración Firebase.
6. Riverpod base.
7. Isar base.
8. Analytics wrapper.
9. Crashlytics wrapper.
10. Infraestructura de repositorios.

### Checklist
- Crear estructura feature-first.
- Configurar flavors si aplica.
- Configurar navegación.
- Implementar manejo global de sesión.
- Crear capa base de network y errores.
- Crear capa base de storage local.
- Configurar Firebase Auth.
- Configurar Firestore.
- Configurar Storage.
- Configurar Messaging.
- Configurar Analytics.
- Configurar Crashlytics.
- Crear abstracciones base de repository.
- Crear convención de DTO y mappers.
- Crear componentes UI reutilizables.
- Crear sistema de loading, retry y empty states.
- Configurar logs técnicos mínimos.
- Preparar pipeline CI con analyze, test y build debug.

## Fase 2. Identidad y acceso

### Objetivo
Permitir entrada confiable y asignación correcta de colonia.

### Entregables
1. Login.
2. Registro.
3. Perfil inicial.
4. Selección de colonia.
5. Persistencia local del usuario.
6. Estado de verificación base.

### Checklist
- Crear flujo de onboarding.
- Implementar login con Firebase Auth.
- Crear formulario de perfil mínimo.
- Implementar selección de colonia.
- Guardar usuario en Firestore.
- Guardar usuario en Isar.
- Resolver rehidratación de sesión.
- Implementar edición básica de perfil.
- Añadir modo ahorro de datos.
- Añadir modo oscuro.
- Registrar eventos clave de onboarding.
- Manejar errores de autenticación claramente.
- Proteger acceso a rutas autenticadas.

## Fase 3. Feed hiperlocal

### Objetivo
Entregar el corazón del producto: ver rápido lo importante.

### Entregables
1. Feed principal paginado.
2. Prioridad visual por tipo.
3. Caché offline.
4. Skeleton loaders.
5. Pull to refresh.
6. Filtros básicos.

### Checklist
- Crear entidad Post.
- Implementar datasource remoto de posts.
- Implementar datasource local con Isar.
- Crear repositorio de feed.
- Implementar sincronización remota-local.
- Crear provider de feed paginado.
- Priorizar posts por tipo y urgencia.
- Crear tarjetas visuales por categoría.
- Mostrar loading, error y empty state.
- Implementar refresh manual.
- Implementar lectura offline del último feed.
- Cachear thumbnails.
- Evitar saltos visuales.
- Optimizar imágenes para dispositivos baratos.
- Registrar analytics de feed_view y post_open.

## Fase 4. Publicación útil

### Objetivo
Permitir que el vecino aporte contenido útil sin fricción.

### Entregables
1. Crear post.
2. Selección de tipo.
3. Texto + imagen opcional.
4. Validaciones.
5. Estado de publicación.
6. Subida optimizada de imagen.

### Checklist
- Crear flujo de creación de post.
- Limitar a una imagen por post.
- Comprimir imagen antes de subir.
- Generar thumbnail vía Cloud Functions.
- Validar texto vacío o ruido.
- Aplicar cooldown local y backend.
- Aplicar límites diarios.
- Soportar creación con conexión inestable.
- Mostrar estado pendiente / enviado / fallido.
- Permitir reintento.
- Registrar analytics de create_post_started y create_post_success.
- Integrar moderación automática inicial.

## Fase 5. Alertas críticas

### Objetivo
Hacer que VecinoHN sea el canal más rápido para enterarse de algo importante.

### Entregables
1. Tipo alerta separado o fuertemente priorizado.
2. Push inmediata.
3. Vista clara de alertas.
4. Severidad.
5. Reglas de distribución.

### Checklist
- Definir tipos de alerta de alta prioridad.
- Crear UI diferenciada para alertas.
- Crear lógica de push inmediata.
- Controlar abuso de alertas por usuario.
- Marcar alertas urgentes en feed.
- Crear sección de alertas recientes.
- Permitir reportar alerta falsa.
- Registrar alert_view y alert_open.
- Definir política de replicación a colonias vecinas.
- Optimizar entrega con FCM.

## Fase 6. Moderación y confianza

### Objetivo
Evitar que el producto se llene de basura desde el día uno.

### Entregables
1. Filtro anti-spam.
2. Cola de revisión.
3. Reporte de contenido.
4. Reglas automáticas mínimas.
5. Acciones administrativas básicas.

### Checklist
- Implementar blacklist local.
- Implementar validación de palabras prohibidas.
- Integrar moderación IA como clasificación, no como autoridad absoluta.
- Detectar spam repetido.
- Detectar frecuencia anormal.
- Crear flujo de reportar post.
- Crear colección reports.
- Crear moderation_queue.
- Permitir ocultar o bajar visibilidad.
- Permitir eliminar post.
- Permitir silenciar usuario.
- Permitir ban temporal.
- Registrar decisiones de moderación.
- Medir tiempo de resolución.
- Definir causas estándar de sanción.

## Fase 7. Resumen diario

### Objetivo
Crear hábito de apertura diaria.

### Entregables
1. Daily Summary v1 por colonia.
2. Resumen textual corto.
3. Selección automática de temas relevantes.
4. Entrega in-app y push si aplica.

### Checklist
- Crear función dailySummary.
- Tomar posts relevantes del día.
- Excluir spam y duplicados.
- Priorizar alertas y seguridad.
- Generar resumen legible y corto.
- Guardar resumen por colonia.
- Mostrar resumen en home.
- Registrar apertura del resumen.
- Medir impacto en retención.
- Manejar caso sin contenido suficiente.

## Fase 8. Admin básico operable

### Objetivo
Tener herramientas mínimas para operar la comunidad.

### Entregables
1. Panel admin web básico.
2. Vista de usuarios.
3. Vista de posts reportados.
4. Acciones de moderación.
5. Activación/desactivación de colonias.

### Checklist
- Crear login admin.
- Proteger acceso por rol.
- Listar reportes pendientes.
- Listar posts recientes.
- Aprobar o eliminar contenido.
- Silenciar o banear usuarios.
- Ver solicitudes de verificación.
- Activar o desactivar colonia.
- Ver métricas operativas básicas.
- Registrar auditoría simple de acciones admin.

## Fase 9. Seguridad, calidad y salida a piloto

### Objetivo
Lanzar sin romper privacidad, seguridad ni rendimiento.

### Entregables
1. Firestore Rules.
2. Storage Rules.
3. Tests mínimos.
4. CI/CD básico.
5. Preparación de contenido semilla.
6. Checklist de lanzamiento piloto.

### Checklist
- Restringir lectura por colonia y colonias vecinas autorizadas.
- Restringir escritura autenticada y validada.
- Validar tamaño y formato de imágenes.
- Validar ownership de contenido.
- Crear unit tests de repositories.
- Crear unit tests de moderation services.
- Crear widget tests de feed.
- Crear widget tests de login.
- Crear widget tests de post card.
- Configurar GitHub Actions analyze.
- Configurar GitHub Actions test.
- Configurar GitHub Actions build debug.
- Probar en Huawei Y6 2019.
- Probar en Samsung A03.
- Probar en Moto G económicos.
- Preparar contenido semilla.
- Preparar 50 fundadores.
- Definir reglas comunitarias visibles.
- Revisar crash rate.
- Revisar tiempo de carga del feed.
- Revisar uso de memoria.
- Revisar cold start.

## 8. Checklist maestro de construcción

### Producto
- Definir problema principal por pantalla.
- Mantener foco hiperlocal.
- Eliminar features que no mejoren utilidad diaria.
- Diseñar feed para utilidad, no entretenimiento.
- Diseñar resumen diario como hábito.

### App móvil
- App shell lista.
- Auth lista.
- Perfil listo.
- Colonia asignada.
- Feed paginado.
- Caché offline.
- Create post.
- Alertas.
- Reportes.
- Push.
- Modo ahorro de datos.
- Modo oscuro.
- Estados loading/error/empty.

### Backend
- Firestore modelado.
- Functions obligatorias creadas.
- Moderación mínima funcional.
- Generación de thumbnails.
- Push notifications.
- Daily summary.
- Cleanup de basura y reportes.

### Seguridad
- Firestore Rules cerradas.
- Storage Rules cerradas.
- Sin exposición de datos privados.
- Validaciones server-side activas.
- Roles definidos.

### Operación
- Admin básico funcional.
- Moderación operable.
- Flujos de ban y silencio claros.
- Auditoría mínima.
- Políticas documentadas.

### Calidad
- Analyze limpio.
- Test mínimo por feature crítica.
- Crashlytics activo.
- Analytics completo en botones clave.
- Performance revisada en dispositivos baratos.

### Lanzamiento
- Contenido semilla cargado.
- Fundadores definidos.
- Colonia piloto configurada.
- Push probadas.
- Reglas comunitarias visibles.
- Plan de soporte inicial listo.

## 9. Ruta de construcción recomendada

No por semanas. Sí por dependencias reales.

### Bloque A. Fundaciones
1. Definir alcance cerrado del MVP.
2. Cerrar data model MVP.
3. Cerrar reglas de seguridad.
4. Cerrar flujos críticos.
5. Crear base del proyecto.

### Salida esperada
Se puede empezar a desarrollar sin redefinir producto a cada paso.

### Bloque B. Núcleo técnico
1. Configurar app shell.
2. Configurar Firebase.
3. Configurar Isar.
4. Configurar Riverpod.
5. Crear abstracciones base.
6. Crear componentes comunes.

### Salida esperada
Existe una base limpia para cualquier feature.

### Bloque C. Identidad local
1. Auth.
2. Perfil.
3. Colonia.
4. Persistencia local.
5. Protección de rutas.

### Salida esperada
El usuario ya puede entrar y quedar ubicado correctamente.

### Bloque D. Consumo principal
1. Feed.
2. Paginación.
3. Caché.
4. Prioridad visual.
5. Offline read.

### Salida esperada
La app ya sirve para enterarse de cosas locales.

### Bloque E. Aporte comunitario
1. Crear post.
2. Imagen optimizada.
3. Validaciones.
4. Cooldowns.
5. Sincronización robusta.

### Salida esperada
La comunidad ya puede generar contenido útil.

### Bloque F. Urgencia y confianza
1. Alertas.
2. Push.
3. Reportes.
4. Moderación automática mínima.
5. Moderación manual básica.

### Salida esperada
La app ya puede operar como sistema comunitario y no solo como tablón.

### Bloque G. Hábito diario
1. Resumen diario.
2. Mejora de home.
3. Métricas de retención.
4. Ajustes de prioridad de contenido.

### Salida esperada
La app empieza a construir uso recurrente.

### Bloque H. Operación real
1. Admin web.
2. Panel de reportes.
3. Gestión de usuarios.
4. Auditoría.
5. Revisión de métricas.

### Salida esperada
Ya existe control operativo para piloto real.

### Bloque I. Cierre de piloto
1. Reglas finales.
2. QA en dispositivos baratos.
3. Contenido semilla.
4. Fundadores.
5. Publicación controlada.

### Salida esperada
Listo para Trojes como ciudad piloto.

## 10. Prioridad de Cloud Functions

### Obligatorias para MVP
1. onCreatePost
2. moderatePost
3. detectSpam
4. generateThumbnail
5. sendAlertPush
6. cleanupReports
7. dailySummary

### Orden recomendado
1. onCreatePost
2. moderatePost
3. detectSpam
4. generateThumbnail
5. sendAlertPush
6. dailySummary
7. cleanupReports

## 11. Analytics obligatorios

### Eventos críticos
1. app_open
2. onboarding_started
3. onboarding_completed
4. colonia_selected
5. feed_view
6. feed_refresh
7. post_open
8. create_post_started
9. create_post_success
10. create_post_failed
11. alert_open
12. report_post
13. summary_open
14. push_open
15. profile_completed
16. verification_started
17. verification_submitted

### Regla
Todo botón importante debe disparar evento si afecta activación, contenido, alerta, confianza o retención.

## 12. Riesgos y mitigaciones dentro del plan

### Feed vacío
1. Contenido semilla antes de abrir.
2. Fundadores con instrucciones claras.
3. Daily summary aunque haya poco contenido.

### Spam comercial
1. Cooldowns.
2. Límite diario.
3. Reportes.
4. Revisión manual.
5. Baja visibilidad automática.

### Conflictos políticos
1. Política visible.
2. Blacklist.
3. Moderación agresiva.
4. Escalamiento rápido a admin.

### Internet lento
1. Isar.
2. Thumbnails.
3. Lazy loading.
4. Reintentos.
5. Prioridad texto sobre imagen.

### Desconfianza
1. Colonia visible.
2. Identidad acotada.
3. Verificación básica.
4. Reglas comunitarias claras.
5. Acción rápida contra cuentas basura.

## 13. Criterios de salida para iniciar construcción

No deberías empezar desarrollo serio hasta tener cerrado esto:

1. Alcance exacto de Fase 1.
2. Lista de features fuera del MVP.
3. Modelo de datos MVP.
4. Reglas de visibilidad por colonia.
5. Política de alertas.
6. Política de moderación.
7. Eventos analytics mínimos.
8. Orden de construcción por bloques.
9. Checklist técnico base.
10. Definición de piloto en Trojes.

## 14. Orden final recomendado para ejecutar

1. Cerrar documento de alcance MVP.
2. Cerrar esquema de datos y reglas.
3. Montar base Flutter + Firebase + Riverpod + Isar.
4. Implementar auth y perfil.
5. Implementar colonia y acceso.
6. Implementar feed offline-first.
7. Implementar creación de posts.
8. Implementar alertas y push.
9. Implementar reportes y moderación.
10. Implementar resumen diario.
11. Implementar admin básico.
12. Ejecutar QA, seguridad y piloto.
