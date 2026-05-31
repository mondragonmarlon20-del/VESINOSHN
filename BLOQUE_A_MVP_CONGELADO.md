# BLOQUE_A_MVP_CONGELADO

Documento de decisiones congeladas para iniciar la construcción de VecinoHN.

Este archivo define lo mínimo obligatorio antes de construir la base Flutter, Firebase, Riverpod e Isar. Si una decisión contradice este documento, se detiene la implementación y se corrige primero aquí.

## 1. Objetivo de esta etapa

Congelar el alcance real del MVP y las reglas base del producto para evitar ambigüedad en arquitectura, backend, seguridad y UI.

## 2. Definición exacta del MVP

### El MVP sí incluye
1. Autenticación de usuario.
2. Perfil básico.
3. Selección de colonia.
4. Feed hiperlocal paginado.
5. Publicación de posts.
6. Categorías principales de posts.
7. Alertas críticas.
8. Caché local offline con Isar.
9. Push notifications esenciales.
10. Reporte de contenido.
11. Moderación básica automática y manual.
12. Panel admin básico.
13. Analytics.
14. Crashlytics.
15. Firestore Rules y Storage Rules.
16. Daily Summary v1.

### El MVP no incluye
1. Chat.
2. Directorio completo.
3. Mapas completos.
4. Eventos avanzados.
5. Monetización.
6. Reputación avanzada.
7. Sistema de badges completo.
8. Verificación avanzada por múltiples niveles.
9. Comentarios complejos tipo red social.
10. Algoritmos avanzados de recomendación.
11. Perfil público enriquecido.
12. Funciones sociales orientadas a entretenimiento.

## 3. Bucles que el MVP debe resolver

Todo lo que se construya debe mejorar uno o más de estos bucles:
1. El vecino entra y entiende rápido qué está pasando.
2. El vecino recibe o consulta una alerta importante.
3. El vecino publica algo útil sin fricción.
4. La comunidad puede mantenerse limpia y confiable.

Si una funcionalidad no mejora alguno de esos cuatro bucles, se pospone.

## 4. Tipos de usuario y roles

### Tipos de usuario MVP
1. Visitante no autenticado.
2. Usuario autenticado.
3. Usuario autenticado con colonia asignada.
4. Moderador.
5. Administrador.

### Roles válidos en users.rol
1. vecino
2. moderador
3. admin

### Estados válidos de cuenta en users.estado_cuenta
1. activa
2. limitada
3. suspendida
4. baneada

### Reglas por estado
1. activa: puede leer y publicar según reglas normales.
2. limitada: puede leer, pero publicar queda restringido o pasa a revisión estricta.
3. suspendida: no puede publicar ni interactuar.
4. baneada: no puede usar la app.

## 5. Verificación mínima del MVP

### Niveles válidos en users.nivel_verificacion
1. none
2. telefono
3. recibo_pendiente
4. recibo_aprobado

### Decisión congelada
El MVP solo exige que el modelo soporte esos niveles. La operación real inicial puede funcionar con telefono como nivel útil principal y recibo_aprobado como soporte manual por admin.

## 6. Colonias y visibilidad

### Regla base
El usuario solo puede ver contenido de su colonia y de colonias vecinas autorizadas.

### Decisiones congeladas
1. Todo usuario debe tener colonia_id asignado antes de acceder al feed principal.
2. La colonia propia siempre tiene prioridad sobre colonias vecinas.
3. Las colonias vecinas visibles salen de colonias.colonias_vecinas.
4. Si una colonia está inactiva, no acepta nuevas publicaciones.
5. Un usuario no publica en colonias vecinas dentro del MVP.
6. Un usuario solo publica en su colonia.
7. El feed puede mezclar colonia propia y vecinas, pero con prioridad clara de colonia propia.
8. Alertas críticas pueden replicarse a colonias vecinas solo desde backend.
9. La UI nunca decide permisos de visibilidad; solo los representa.

### Política de lectura MVP
1. Usuario sin colonia asignada: no ve feed.
2. Usuario con colonia asignada: ve feed de colonia propia.
3. Usuario con colonia asignada: puede ver publicaciones de vecinas autorizadas.
4. Usuario moderador o admin: acceso ampliado según backend y panel admin.

## 7. Modelo de datos mínimo congelado

### Colecciones obligatorias del MVP
1. users
2. colonias
3. posts
4. reports
5. notifications
6. daily_summaries
7. moderation_queue
8. app_config

### users campos mínimos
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

### colonias campos mínimos
1. id
2. nombre
3. ciudad
4. depto
5. activa
6. vecinos_count
7. colonias_vecinas
8. posts_count
9. fundadores_count

### posts campos mínimos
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

### reports campos mínimos
1. id
2. post_id
3. reporter_uid
4. motivo
5. estado
6. created_at
7. resolved_at
8. resolved_by

### notifications campos mínimos
1. id
2. uid
3. tipo
4. post_id
5. colonia_id
6. titulo
7. cuerpo
8. prioridad
9. leida
10. created_at

### daily_summaries campos mínimos
1. id
2. colonia_id
3. fecha
4. resumen_texto
5. top_post_ids
6. created_at
7. enviado

### moderation_queue campos mínimos
1. id
2. post_id
3. uid
4. motivo_sistema
5. severidad
6. estado
7. created_at
8. reviewed_at
9. reviewed_by

## 8. Tipos de posts congelados

### Tipos válidos en posts.tipo para el MVP
1. seguridad
2. alerta
3. recomienda
4. clasificado
5. evento
6. servicio
7. mascota
8. perdido_encontrado
9. comunidad

### Decisión congelada
Todos esos tipos existen a nivel modelo desde el inicio, pero la UI del MVP prioriza visualmente:
1. alerta
2. seguridad
3. recomienda
4. clasificado
5. comunidad

Evento, servicio, mascota y perdido_encontrado pueden existir sin necesitar una experiencia avanzada separada en esta primera construcción.

## 9. Estados de posts congelados

### Valores válidos en posts.estado
1. draft_local
2. pending_sync
3. published
4. under_review
5. hidden
6. removed
7. rejected

### Uso de cada estado
1. draft_local: borrador local antes de enviar.
2. pending_sync: pendiente por conexión o confirmación.
3. published: visible para usuarios autorizados.
4. under_review: retenido por moderación.
5. hidden: oculto temporalmente por sistema o admin.
6. removed: eliminado por moderación.
7. rejected: rechazado antes de publicarse.

### Regla congelada
La UI debe soportar esos estados desde el inicio aunque no todos tengan interfaz avanzada el primer día.

## 10. Prioridad de posts en feed

### Reglas congeladas de prioridad
1. Alerta urgente de colonia propia.
2. Seguridad de colonia propia.
3. Alerta no urgente de colonia propia.
4. Recomendaciones y comunidad de colonia propia.
5. Contenido de vecinas autorizadas.
6. Clasificados y demás tipos con menor prioridad.

### Señales mínimas de scoring
1. tipo
2. urgente
3. destacado
4. created_at
5. colonia propia o vecina

No se construye ranking sofisticado en el MVP.

## 11. Política mínima de publicación

### Reglas congeladas
1. Máximo 5 posts por usuario por día.
2. Máximo 2 alertas por usuario por hora.
3. Máximo 1 imagen por post.
4. Cooldown mínimo de 30 segundos entre publicaciones.
5. Todo post nuevo pasa por validación automática.
6. Posts sospechosos pueden entrar a under_review.
7. Usuario con estado limitada no publica normal; queda restringido.
8. Texto vacío no se permite.
9. Imágenes solo en formatos permitidos por Storage Rules.
10. Toda publicación debe quedar registrada localmente antes o durante el envío para soportar mala conexión.

## 12. Política mínima de alertas

### Qué cuenta como alerta crítica
1. incendio
2. inundacion
3. accidente grave
4. desaparecido
5. robo activo
6. emergencia medica urgente

### Reglas congeladas
1. Solo posts tipo alerta pueden disparar push de alta prioridad.
2. No toda alerta genera push; debe pasar validación de backend.
3. Alertas dudosas pasan a revisión o distribución limitada.
4. Alertas confirmadas pueden replicarse a colonias vecinas autorizadas.
5. Alertas falsas o abusivas elevan severidad de moderación del autor.

## 13. Política mínima de moderación

### Contenido prohibido en MVP
1. Política partidaria.
2. Insultos directos.
3. Amenazas.
4. Discurso de odio.
5. Spam repetitivo.
6. Desinformación evidente.
7. Venta abusiva o flood comercial.
8. Exposición de datos privados.

### Flujo congelado de moderación
1. El post se crea.
2. Pasa por validación automática.
3. Si es limpio, se publica.
4. Si es sospechoso, entra a moderation_queue.
5. Si es grave, se oculta o rechaza.
6. El admin o moderador decide acción final.

### Acciones mínimas de moderación
1. aprobar
2. ocultar
3. eliminar
4. silenciar usuario
5. suspender usuario
6. banear usuario

### Fuentes mínimas de señal automática
1. blacklist local
2. frecuencia anormal
3. contenido repetido
4. detección IA como apoyo
5. reportes de usuarios

### Decisión congelada
La IA no decide sola sanciones finales permanentes en el MVP. Solo clasifica riesgo.

## 14. Política mínima de privacidad

### Reglas congeladas
1. Nunca mostrar teléfono.
2. Nunca mostrar dirección exacta.
3. Nunca mostrar coordenadas precisas.
4. Nunca exponer colonia_id de otros usuarios como dato técnico en UI.
5. Mostrar identidad como nombre + zona aproximada.
6. Cualquier ubicación visible debe ser aproximada.
7. El backend debe tratar datos privados como no públicos por defecto.

## 15. Analytics obligatorios

### Eventos obligatorios del MVP
1. app_open
2. onboarding_started
3. onboarding_completed
4. login_success
5. login_failed
6. colonia_selected
7. profile_completed
8. feed_view
9. feed_refresh
10. post_open
11. create_post_started
12. create_post_success
13. create_post_failed
14. alert_open
15. report_post
16. summary_open
17. push_open
18. verification_started
19. verification_submitted

### Regla congelada
Todo botón crítico de activación, consumo, publicación, alerta o moderación debe tener evento en Analytics.

## 16. Flujos críticos congelados

### Flujo 1. Ingreso
1. Usuario abre app.
2. Inicia sesión o se registra.
3. Completa perfil mínimo.
4. Selecciona colonia.
5. Entra al feed.

### Flujo 2. Consumo
1. Usuario abre feed.
2. Ve primero colonia propia.
3. Revisa alertas y posts útiles.
4. Puede refrescar o abrir detalle.

### Flujo 3. Publicación
1. Usuario toca crear post.
2. Elige tipo.
3. Escribe texto.
4. Adjunta una imagen opcional.
5. Envía.
6. El sistema publica o manda a revisión.

### Flujo 4. Reporte
1. Usuario reporta un post.
2. Se registra motivo.
3. El sistema incrementa señal de riesgo.
4. Moderación revisa.

### Flujo 5. Hábito diario
1. Usuario abre app.
2. Ve resumen diario.
3. Abre alerta o post relevante.
4. Vuelve más tarde por nueva actividad.

## 17. Dependencias obligatorias antes de empezar a programar la app

Estas decisiones ya quedan congeladas:
1. El feed solo existe con colonia asignada.
2. La UI no consulta Firestore directo.
3. El cache local es obligatorio.
4. Toda lista será paginada.
5. Todo feature tendrá estados loading, error y empty.
6. La seguridad se decide en backend y rules, no en widgets.
7. El MVP se construye primero para utilidad local, no para socialización.

## 18. Qué sigue inmediatamente después de este documento

El siguiente paso ya no es discutir producto. El siguiente paso es construir la base técnica del proyecto con este orden:
1. Crear proyecto Flutter.
2. Configurar Firebase.
3. Configurar Riverpod.
4. Configurar Isar.
5. Crear estructura feature-first.
6. Crear core base.
7. Iniciar auth.
8. Iniciar profile.
9. Iniciar feed.

## 19. Regla final de ejecución

Durante la construcción inicial queda prohibido:
1. Agregar features fuera del MVP.
2. Consultar Firestore directo desde UI.
3. Romper offline-first.
4. Omitir paginación.
5. Omitir analytics en acciones clave.
6. Omitir loading, error y empty states.
7. Priorizar diseño visual sobre rendimiento en teléfonos baratos.
