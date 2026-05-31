import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vecino_hn/core/analytics/analytics_events.dart';
import 'package:vecino_hn/core/analytics/analytics_service.dart';
import 'package:vecino_hn/core/widgets/app_state_view.dart';
import 'package:vecino_hn/features/admin/application/admin_access.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/feed/application/daily_summary_provider.dart';
import 'package:vecino_hn/features/feed/application/feed_provider.dart';
import 'package:vecino_hn/features/feed/application/feed_state.dart';
import 'package:vecino_hn/features/feed/domain/daily_summary.dart';
import 'package:vecino_hn/features/feed/domain/feed_post.dart';
import 'package:vecino_hn/features/notifications/application/notifications_provider.dart';
import 'package:vecino_hn/features/profile/application/current_user_profile_provider.dart';
import 'package:vecino_hn/features/profile/domain/user_profile.dart';
import 'package:vecino_hn/features/moderation/application/moderation_queue_provider.dart';
import 'package:vecino_hn/features/moderation/application/moderation_access.dart';
import 'package:vecino_hn/features/posts/data/firestore_post_repository.dart';
import 'package:vecino_hn/features/posts/data/isar_pending_post_queue.dart';
import 'package:vecino_hn/features/reports/data/firestore_report_repository.dart';
import 'package:vecino_hn/features/reports/data/report_review_tracker.dart';
import 'package:vecino_hn/features/reports/domain/create_report_input.dart';
import 'package:vecino_hn/features/reports/domain/pending_report_review.dart';
import 'package:vecino_hn/features/reports/domain/report_reputation_policy.dart';
import 'package:vecino_hn/features/reports/domain/report_reason.dart';
import 'package:vecino_hn/features/reports/domain/report_repository.dart';

class FeedHomePage extends ConsumerStatefulWidget {
  const FeedHomePage({
    super.key,
    this.focusedPostId,
    this.focusSource = FeedFocusSource.alert,
  });

  final String? focusedPostId;
  final FeedFocusSource focusSource;

  @override
  ConsumerState<FeedHomePage> createState() => _FeedHomePageState();
}

class _FeedHomePageState extends ConsumerState<FeedHomePage> {
  bool _didTrackView = false;
  final Set<String> _locallyHiddenReportedPostIds = <String>{};

  Future<void> _refreshFeed() async {
    final _ = await ref.refresh(feedProvider.future);
    ref.invalidate(dailySummaryProvider);
    ref.invalidate(notificationsProvider);
    ref.invalidate(moderationQueueProvider);
  }

  Future<void> _retryPendingPosts() async {
    final synced = await ref.read(postRepositoryProvider).syncPendingPosts();
    await _refreshFeed();
    if (!mounted) {
      return;
    }

    final message = synced > 0
        ? 'Se reenviaron $synced publicaciones pendientes.'
        : 'Aun no se pudieron reenviar las publicaciones pendientes.';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _discardPendingPost(FeedPost post) async {
    final localId = post.pendingLocalId;
    if (localId == null || localId.isEmpty) {
      return;
    }

    await ref.read(pendingPostQueueProvider).remove(localId);
    await _refreshFeed();
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Publicacion pendiente descartada.')),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_didTrackView) {
      return;
    }

    _didTrackView = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final session = ref.read(sessionControllerProvider).value;
      ref.read(analyticsServiceProvider).logEvent(
        AnalyticsEvents.feedView,
        parameters: {
          'colonia_id': session?.coloniaId,
          'colonia_nombre': session?.coloniaNombre,
        },
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final sessionAsync = ref.watch(sessionControllerProvider);
    final feedAsync = ref.watch(feedProvider);
    final summaryAsync = ref.watch(dailySummaryProvider);
    final focusedPostAsync = widget.focusedPostId == null || widget.focusedPostId!.isEmpty
      ? const AsyncValue<FeedPost?>.data(null)
      : ref.watch(focusedFeedPostProvider(widget.focusedPostId!));
    final unreadNotifications = ref.watch(unreadNotificationsCountProvider);
    final currentProfileAsync = ref.watch(currentUserProfileProvider);
    final canModerateAsync = ref.watch(currentUserCanModerateProvider);
    final isAdminAsync = ref.watch(currentUserIsAdminProvider);

    if (sessionAsync.isLoading) {
      return const Scaffold(
        body: AppStateView.loading(
          message: 'Preparando tu sesion...',
        ),
      );
    }

    if (sessionAsync.hasError) {
      return Scaffold(
        body: AppStateView.error(
          title: 'No se pudo restaurar la sesion',
          message: sessionAsync.error.toString(),
        ),
      );
    }

    final session = sessionAsync.value ?? const AppSession();
    final currentProfile = currentProfileAsync.value;
    final canModerate = canModerateAsync.value ?? false;
    final isAdmin = isAdminAsync.value ?? false;

    return Scaffold(
      appBar: AppBar(
        title: const Text('VecinoHN'),
        actions: [
          IconButton(
            onPressed: () {
              ref.read(analyticsServiceProvider).logEvent(
                AnalyticsEvents.notificationsOpen,
                parameters: {
                  'unread_count': unreadNotifications,
                },
              );
              context.push('/notifications');
            },
            tooltip: 'Notificaciones',
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.notifications_none),
                if (unreadNotifications > 0)
                  Positioned(
                    right: -2,
                    top: -2,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                      constraints: const BoxConstraints(minWidth: 16),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.error,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        unreadNotifications > 9 ? '9+' : '$unreadNotifications',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onError,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (canModerate)
            IconButton(
              onPressed: () {
                context.push('/moderation');
              },
              icon: const Icon(Icons.gavel_outlined),
              tooltip: 'Cola de moderacion',
            ),
          if (isAdmin)
            IconButton(
              onPressed: () {
                context.push('/admin');
              },
              icon: const Icon(Icons.admin_panel_settings_outlined),
              tooltip: 'Panel admin',
            ),
          IconButton(
            onPressed: _refreshFeed,
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar feed',
          ),
          IconButton(
            onPressed: () async {
              await ref.read(sessionControllerProvider.notifier).reset();
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Reiniciar flujo',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          final restriction = currentProfile?.createPostRestrictionMessage;
          if (restriction != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(restriction)),
            );
            return;
          }
          context.push('/posts/new');
        },
        icon: const Icon(Icons.add_comment_outlined),
        label: const Text('Publicar'),
      ),
      body: RefreshIndicator(
        onRefresh: _refreshFeed,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              session.coloniaNombre == null
                  ? 'Sin colonia'
                  : '${session.coloniaNombre}, ${session.ciudad}',
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              session.displayName.isEmpty
                  ? 'Base inicial del feed hiperlocal.'
                  : 'Bienvenido, ${session.displayName}. Aqui empieza el contenido util de tu colonia.',
              style: theme.textTheme.bodyLarge,
            ),
            if (currentProfile != null) ...[
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Chip(
                      avatar: const Icon(Icons.verified_user_outlined, size: 18),
                      label: Text(_roleLabel(currentProfile)),
                    ),
                    Chip(
                      avatar: const Icon(Icons.verified_outlined, size: 18),
                      label: Text(currentProfile.verificationBadgeLabel),
                    ),
                    OutlinedButton.icon(
                      onPressed: () {
                        context.push('/verification');
                      },
                      icon: const Icon(Icons.shield_outlined),
                      label: const Text('Verificacion'),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),
            Card(
              child: _DailySummaryCard(
                summaryAsync: summaryAsync,
                feedAsync: feedAsync,
                onOpenSummary: () {
                  ref.read(analyticsServiceProvider).logEvent(
                    AnalyticsEvents.summaryOpen,
                    parameters: {
                      'colonia_id': session.coloniaId,
                    },
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            feedAsync.when(
              data: (feedState) {
                final focusedPost = _focusedPostFrom(feedState.posts, widget.focusedPostId) ??
                    focusedPostAsync.valueOrNull;
                final posts = _mergeFocusedPost(feedState.posts, focusedPost)
                    .where((post) => !_locallyHiddenReportedPostIds.contains(post.id))
                    .toList();
                if (posts.isEmpty) {
                  return const Card(
                    child: AppStateView.empty(
                      title: 'Sin publicaciones por ahora',
                      message:
                          'Cuando entren alertas o publicaciones utiles de tu colonia, apareceran aqui. Las publicaciones reportadas o en revision no se muestran en este feed.',
                    ),
                  );
                }

                final pendingPosts = posts.where((post) => post.isPendingSync).toList();

                final alertPosts = posts
                    .where((post) => post.tipo == FeedPostType.alerta)
                    .toList()
                  ..sort((left, right) {
                    if (_compareFocused(left, right, widget.focusedPostId) case final focusedOrder?
                        when focusedOrder != 0) {
                      return focusedOrder;
                    }
                    if (left.urgente != right.urgente) {
                      return right.urgente ? 1 : -1;
                    }
                    return right.createdAt.compareTo(left.createdAt);
                  });
                final regularPosts = posts
                    .where((post) => post.tipo != FeedPostType.alerta)
                    .toList()
                  ..sort((left, right) {
                    if (_compareFocused(left, right, widget.focusedPostId) case final focusedOrder?
                        when focusedOrder != 0) {
                      return focusedOrder;
                    }
                    return right.createdAt.compareTo(left.createdAt);
                  });
                final urgentAlertsCount = alertPosts.where((post) => post.urgente).length;

                final postCards = regularPosts
                    .map(
                      (post) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _FeedPostCard(
                          post: post,
                          isHighlighted: post.id == widget.focusedPostId,
                          highlightedLabel: post.id == widget.focusedPostId
                              ? _highlightedPostLabel(widget.focusSource)
                              : null,
                          onTap: () {
                            _openPostDetails(
                              context,
                              session,
                              currentProfile,
                              post,
                            );
                            ref.read(analyticsServiceProvider).logEvent(
                              AnalyticsEvents.postOpen,
                              parameters: {
                                'post_id': post.id,
                                'tipo': post.tipo.name,
                                'colonia_id': post.coloniaId,
                              },
                            );
                          },
                          onReport: () => _showReportSheet(
                            context,
                            session,
                            currentProfile,
                            post,
                          ),
                          onRetryPending: post.isPendingSync ? _retryPendingPosts : null,
                          onDiscardPending: post.isPendingSync
                              ? () => _discardPendingPost(post)
                              : null,
                        ),
                      ),
                    )
                    .toList();

                return Column(
                  children: [
                    if (focusedPost != null) ...[
                      Card(
                        color: theme.colorScheme.primary.withValues(alpha: 0.08),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _focusBannerTitle(widget.focusSource),
                                style: theme.textTheme.titleMedium?.copyWith(
                                  color: theme.colorScheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                _focusBannerMessage(widget.focusSource, focusedPost.titulo),
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    if (pendingPosts.isNotEmpty) ...[
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.cloud_off_outlined,
                                    color: theme.colorScheme.primary,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Cola de envio',
                                          style: theme.textTheme.titleMedium,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          pendingPosts.length == 1
                                              ? 'Tienes 1 publicacion pendiente de envio.'
                                              : 'Tienes ${pendingPosts.length} publicaciones pendientes de envio.',
                                          style: theme.textTheme.bodyMedium,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Wrap(
                                spacing: 8,
                                runSpacing: 4,
                                children: [
                                  OutlinedButton.icon(
                                    onPressed: () {
                                      context.push('/posts/pending');
                                    },
                                    icon: const Icon(Icons.outbox_outlined),
                                    label: const Text('Abrir cola'),
                                  ),
                                  FilledButton.tonalIcon(
                                    onPressed: _retryPendingPosts,
                                    icon: const Icon(Icons.sync),
                                    label: const Text('Reintentar pendientes'),
                                  ),
                                  OutlinedButton.icon(
                                    onPressed: _refreshFeed,
                                    icon: const Icon(Icons.refresh),
                                    label: const Text('Actualizar estado'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    if (alertPosts.isNotEmpty) ...[
                      _FeedSection(
                        title: 'Alertas recientes',
                        subtitle: urgentAlertsCount > 0
                            ? urgentAlertsCount == 1
                                ? '1 alerta urgente aparece primero para consulta rapida.'
                                : '$urgentAlertsCount alertas urgentes aparecen primero para consulta rapida.'
                            : 'Eventos que requieren atencion rapida en tu colonia o zonas visibles.',
                        child: Column(
                          children: [
                            if (urgentAlertsCount > 0)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Card(
                                  color: const Color(0xFFC63C2F).withValues(alpha: 0.08),
                                  child: Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Centro rapido de alertas',
                                          style: theme.textTheme.titleMedium?.copyWith(
                                            color: const Color(0xFFC63C2F),
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          _urgentAlertsBannerMessage(
                                            urgentAlertsCount: urgentAlertsCount,
                                            unreadNotifications: unreadNotifications,
                                          ),
                                          style: theme.textTheme.bodyMedium,
                                        ),
                                        const SizedBox(height: 12),
                                        Wrap(
                                          spacing: 8,
                                          runSpacing: 4,
                                          children: [
                                            FilledButton.tonalIcon(
                                              onPressed: () {
                                                ref.read(analyticsServiceProvider).logEvent(
                                                  AnalyticsEvents.notificationsOpen,
                                                  parameters: {
                                                    'source': 'urgent_alerts_banner',
                                                    'unread_count': unreadNotifications,
                                                  },
                                                );
                                                context.push('/notifications');
                                              },
                                              icon: const Icon(Icons.notifications_active_outlined),
                                              label: const Text('Abrir bandeja'),
                                            ),
                                            OutlinedButton.icon(
                                              onPressed: _refreshFeed,
                                              icon: const Icon(Icons.refresh),
                                              label: const Text('Actualizar alertas'),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ...alertPosts.map(
                              (post) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: _FeedPostCard(
                                  post: post,
                                  isHighlighted: post.id == widget.focusedPostId,
                                  highlightedLabel: post.id == widget.focusedPostId
                                      ? _highlightedPostLabel(widget.focusSource)
                                      : null,
                                  onTap: () {
                                    _openPostDetails(
                                      context,
                                      session,
                                      currentProfile,
                                      post,
                                    );
                                    ref.read(analyticsServiceProvider).logEvent(
                                      AnalyticsEvents.postOpen,
                                      parameters: {
                                        'post_id': post.id,
                                        'tipo': post.tipo.name,
                                        'colonia_id': post.coloniaId,
                                      },
                                    );
                                  },
                                  onReport: () => _showReportSheet(
                                    context,
                                    session,
                                    currentProfile,
                                    post,
                                  ),
                                  onRetryPending: post.isPendingSync
                                      ? _retryPendingPosts
                                      : null,
                                  onDiscardPending: post.isPendingSync
                                      ? () => _discardPendingPost(post)
                                      : null,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                    if (postCards.isNotEmpty)
                      _FeedSection(
                        title: 'Publicaciones recientes',
                        subtitle: 'Conversaciones y reportes utiles del dia a dia.',
                        child: Column(children: postCards),
                      ),
                    if (feedState.loadMoreError != null)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          feedState.loadMoreError!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.error,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    if (feedState.hasMore)
                      Center(
                        child: OutlinedButton.icon(
                          onPressed: feedState.isLoadingMore
                              ? null
                              : () {
                                  ref.read(feedProvider.notifier).loadMore();
                                },
                          icon: feedState.isLoadingMore
                              ? const SizedBox(
                                  width: 16,
                                  height: 16,
                                  child: CircularProgressIndicator(strokeWidth: 2),
                                )
                              : const Icon(Icons.expand_more),
                          label: Text(
                            feedState.isLoadingMore ? 'Cargando...' : 'Cargar mas',
                          ),
                        ),
                      ),
                  ],
                );
              },
              loading: () => const Card(
                child: AppStateView.loading(
                  message: 'Cargando publicaciones locales...',
                ),
              ),
              error: (error, stackTrace) => Card(
                child: AppStateView.error(
                  title: 'No se pudo cargar el feed',
                  message: error.toString(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showReportSheet(
    BuildContext context,
    AppSession session,
    UserProfile? currentProfile,
    FeedPost post, {
    String? reporterUid,
  }
  ) async {
    final uid = reporterUid ?? _validatedReporterUid(context, session, currentProfile);
    if (uid == null) {
      return;
    }

    final motivo = await showModalBottomSheet<ReportReason>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              const ListTile(
                title: Text('Reportar publicacion'),
                subtitle: Text('Selecciona el motivo del reporte.'),
              ),
              ...ReportReason.values.map(
                (reason) => ListTile(
                  leading: const Icon(Icons.flag_outlined),
                  title: Text(reason.label),
                  onTap: () => Navigator.of(context).pop(reason),
                ),
              ),
            ],
          ),
        );
      },
    );

    if (motivo == null) {
      return;
    }

    try {
      await ref.read(reportRepositoryProvider).createReport(
            CreateReportInput(
              postId: post.id,
              reporterUid: uid,
              motivo: motivo,
            ),
          );
      await ref.read(reportReviewTrackerProvider).recordPendingReview(
            PendingReportReview(
              uid: uid,
              postId: post.id,
              postTitle: post.titulo,
              coloniaNombre: post.coloniaNombre,
              createdAt: DateTime.now(),
            ),
          );
      setState(() {
        _locallyHiddenReportedPostIds.add(post.id);
      });
      await _refreshFeed();
      ref.read(analyticsServiceProvider).logEvent(
        AnalyticsEvents.postReported,
        parameters: {
          'post_id': post.id,
          'motivo': motivo.name,
          'colonia_id': post.coloniaId,
        },
      );
      if (!context.mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Reporte enviado. La publicacion saldra del feed mientras se revisa.'),
        ),
      );
    } catch (error) {
      if (!context.mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_reportErrorMessage(error))),
      );
    }
  }

  String? _validatedReporterUid(
    BuildContext context,
    AppSession session,
    UserProfile? currentProfile,
  ) {
    final restriction = _reportRestrictionMessage(currentProfile);
    if (restriction != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(restriction)),
      );
      return null;
    }

    final uid = session.authUid;
    if (uid == null || uid.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo identificar tu sesion para reportar.')),
      );
      return null;
    }

    return uid;
  }

  String? _reportRestrictionMessage(UserProfile? currentProfile) {
    final interactionRestriction = currentProfile?.interactionRestrictionMessage;
    if (interactionRestriction != null) {
      return interactionRestriction;
    }

    final profile = currentProfile;
    if (profile == null) {
      return null;
    }

    if (!const ReportReputationPolicy().canReport(profile.normalizedReputationBase)) {
      return 'Tu cuenta tiene reportes limitados por actividad previa.';
    }

    return null;
  }

  String _reportErrorMessage(Object error) {
    if (error is ReportFailure) {
      return error.message;
    }

    if (error is FirebaseException && error.code == 'permission-denied') {
      return 'No tienes permiso para reportar esta publicacion.';
    }

    return 'No se pudo enviar el reporte.';
  }

  Future<void> _openPostDetails(
    BuildContext context,
    AppSession session,
    UserProfile? currentProfile,
    FeedPost post,
  ) async {
    final theme = Theme.of(context);
    final reportRestriction = _reportRestrictionMessage(currentProfile);

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Detalle de publicacion', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      _PostDetailChip(label: _feedPostTypeLabel(post.tipo)),
                      if (post.urgente) const _PostDetailChip(label: 'Urgente'),
                      if (post.isPendingSync) const _PostDetailChip(label: 'Pendiente de envio'),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(post.titulo, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text(post.descripcion, style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 16),
                  Text('Autor: ${post.autor}', style: theme.textTheme.bodySmall),
                  const SizedBox(height: 4),
                  Text(
                    'Colonia: ${post.coloniaNombre}',
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 4),
                  Text('Publicado: ${post.createdAtLabel}', style: theme.textTheme.bodySmall),
                  const SizedBox(height: 20),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      if (!post.isPendingSync)
                        FilledButton.tonalIcon(
                          onPressed: reportRestriction != null
                              ? null
                              : () async {
                                  final reporterUid = _validatedReporterUid(
                                    context,
                                    session,
                                    currentProfile,
                                  );
                                  if (reporterUid == null) {
                                    return;
                                  }
                                  Navigator.of(sheetContext).pop();
                                  await _showReportSheet(
                                    context,
                                    session,
                                    currentProfile,
                                    post,
                                    reporterUid: reporterUid,
                                  );
                                },
                          icon: const Icon(Icons.flag_outlined),
                          label: const Text('Reportar esta publicacion'),
                        ),
                      OutlinedButton.icon(
                        onPressed: () {
                          Navigator.of(sheetContext).pop();
                        },
                        icon: const Icon(Icons.close),
                        label: const Text('Cerrar'),
                      ),
                    ],
                  ),
                  if (reportRestriction != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      reportRestriction,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.error,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

String _roleLabel(UserProfile profile) {
  return switch ((profile.rol ?? 'vecino').trim().toLowerCase()) {
    'admin' => 'Superadmin',
    'moderador' => 'Moderador',
    _ => 'Vecino',
  };
}

String _urgentAlertsBannerMessage({
  required int urgentAlertsCount,
  required int unreadNotifications,
}) {
  final alertsLabel = urgentAlertsCount == 1
      ? '1 alerta urgente visible'
      : '$urgentAlertsCount alertas urgentes visibles';
  if (unreadNotifications <= 0) {
    return 'Tienes $alertsLabel. Revisa la bandeja para confirmar si ya existe seguimiento o novedades.';
  }

  final notificationsLabel = unreadNotifications == 1
      ? '1 notificacion sin leer'
      : '$unreadNotifications notificaciones sin leer';
  return 'Tienes $alertsLabel y $notificationsLabel para revisar.';
}

class _FeedSection extends StatelessWidget {
  const _FeedSection({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.titleMedium),
        const SizedBox(height: 4),
        Text(subtitle, style: theme.textTheme.bodySmall),
        const SizedBox(height: 12),
        child,
      ],
    );
  }
}

class _PostDetailChip extends StatelessWidget {
  const _PostDetailChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: theme.textTheme.labelMedium),
    );
  }
}

class _DailySummaryCard extends StatelessWidget {
  const _DailySummaryCard({
    required this.summaryAsync,
    required this.feedAsync,
    required this.onOpenSummary,
  });

  final AsyncValue<DailySummary?> summaryAsync;
  final AsyncValue<FeedState> feedAsync;
  final VoidCallback onOpenSummary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.all(16),
      child: summaryAsync.when(
        data: (summary) {
          if (summary == null || summary.resumenTexto.trim().isEmpty) {
            return const AppStateView.empty(
              title: 'Resumen del dia',
              message: 'Aun no hay resumen generado para esta colonia.',
            );
          }

          final topPosts = feedAsync.valueOrNull
              ?.posts
              .where((post) => summary.topPostIds.contains(post.id))
                  .take(3)
                  .toList() ??
              const <FeedPost>[];

          return InkWell(
            onTap: onOpenSummary,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Resumen del dia', style: theme.textTheme.titleMedium),
                if (summary.fecha.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(summary.fecha, style: theme.textTheme.bodySmall),
                ],
                const SizedBox(height: 12),
                Text(summary.resumenTexto, style: theme.textTheme.bodyMedium),
                if (topPosts.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text('Destacado ahora', style: theme.textTheme.labelLarge),
                  const SizedBox(height: 8),
                  ...topPosts.map(
                    (post) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text('• ${post.titulo}'),
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Text(
                  'Toca para registrar apertura del resumen.',
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          );
        },
        loading: () => const AppStateView.loading(
          message: 'Cargando resumen diario...',
        ),
        error: (error, stackTrace) => const AppStateView.error(
          title: 'No se pudo cargar el resumen',
        ),
      ),
    );
  }
}

class _FeedPostCard extends StatelessWidget {
  const _FeedPostCard({
    required this.post,
    required this.onTap,
    required this.onReport,
    this.isHighlighted = false,
    this.highlightedLabel,
    this.onRetryPending,
    this.onDiscardPending,
  });

  final FeedPost post;
  final VoidCallback onTap;
  final VoidCallback onReport;
  final bool isHighlighted;
  final String? highlightedLabel;
  final VoidCallback? onRetryPending;
  final VoidCallback? onDiscardPending;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isUrgentAlert = post.tipo == FeedPostType.alerta && post.urgente;
    final accent = switch (post.tipo) {
      FeedPostType.alerta => const Color(0xFFC63C2F),
      FeedPostType.seguridad => const Color(0xFFE07A13),
      FeedPostType.recomienda => const Color(0xFF1D7A46),
      FeedPostType.clasificado => const Color(0xFFD4A017),
      FeedPostType.comunidad => const Color(0xFF2F6DB2),
    };

    return Card(
      color: isHighlighted ? accent.withValues(alpha: 0.08) : null,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              left: BorderSide(color: accent, width: 5),
              top: isHighlighted ? BorderSide(color: accent, width: 2) : BorderSide.none,
              right: isHighlighted ? BorderSide(color: accent, width: 2) : BorderSide.none,
              bottom: isHighlighted ? BorderSide(color: accent, width: 2) : BorderSide.none,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: accent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        _feedPostTypeLabel(post.tipo),
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: accent,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    if (post.isPendingSync) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE8A317).withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'Pendiente de envio',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: const Color(0xFF9A6500),
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                    if (isHighlighted) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          highlightedLabel ?? 'Post destacado',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: accent,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
                    const Spacer(),
                    Text(post.createdAtLabel, style: theme.textTheme.bodySmall),
                  ],
                ),
                const SizedBox(height: 12),
                if (isUrgentAlert) ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.priority_high_rounded, color: accent),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Atencion inmediata en tu zona',
                            style: theme.textTheme.labelLarge?.copyWith(
                              color: accent,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
                Text(post.titulo, style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(post.descripcion, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 12),
                if (post.isPendingSync)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(post.autor, style: theme.textTheme.bodySmall),
                      const SizedBox(height: 8),
                      Text(
                        'Se enviara cuando vuelva la conexion',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: const Color(0xFF9A6500),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          TextButton(
                            onPressed: onRetryPending,
                            child: const Text('Reintentar ahora'),
                          ),
                          TextButton(
                            onPressed: onDiscardPending,
                            child: const Text('Descartar'),
                          ),
                          if (post.urgente)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
                              child: Text(
                                'Urgente',
                                style: theme.textTheme.labelMedium?.copyWith(
                                  color: accent,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  )
                else
                  Row(
                    children: [
                      Expanded(
                        child: Text(post.autor, style: theme.textTheme.bodySmall),
                      ),
                      TextButton.icon(
                        onPressed: onReport,
                        icon: const Icon(Icons.flag_outlined, size: 18),
                        label: const Text('Reportar'),
                      ),
                      if (post.urgente)
                        Text(
                          'Urgente',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: accent,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}

String _feedPostTypeLabel(FeedPostType tipo) {
  return switch (tipo) {
    FeedPostType.alerta => 'Alerta',
    FeedPostType.seguridad => 'Seguridad',
    FeedPostType.recomienda => 'Recomienda',
    FeedPostType.clasificado => 'Clasificado',
    FeedPostType.comunidad => 'Comunidad',
  };
}

enum FeedFocusSource {
  alert,
  moderation,
  moderationResolution,
}

FeedFocusSource parseFeedFocusSource(String? value) {
  return switch ((value ?? '').trim().toLowerCase()) {
    'moderation' => FeedFocusSource.moderation,
    'moderationresolution' => FeedFocusSource.moderationResolution,
    'moderation_resolution' => FeedFocusSource.moderationResolution,
    _ => FeedFocusSource.alert,
  };
}

String _focusBannerTitle(FeedFocusSource source) {
  return switch (source) {
    FeedFocusSource.moderationResolution => 'Resultado de moderacion activo',
    FeedFocusSource.moderation => 'Revision de moderacion activa',
    FeedFocusSource.alert => 'Seguimiento de alerta activo',
  };
}

String _focusBannerMessage(FeedFocusSource source, String postTitle) {
  return switch (source) {
    FeedFocusSource.moderationResolution =>
      'Se resalto la publicacion revisada por moderacion: $postTitle',
    FeedFocusSource.moderation => 'Se resalto la publicacion a revisar: $postTitle',
    FeedFocusSource.alert => 'Se resalto la publicacion relacionada: $postTitle',
  };
}

String _highlightedPostLabel(FeedFocusSource source) {
  return switch (source) {
    FeedFocusSource.moderationResolution => 'Post revisado por moderacion',
    FeedFocusSource.moderation => 'Post en revision de moderacion',
    FeedFocusSource.alert => 'Post relacionado con esta alerta',
  };
}

FeedPost? _focusedPostFrom(List<FeedPost> posts, String? focusedPostId) {
  if (focusedPostId == null || focusedPostId.isEmpty) {
    return null;
  }

  for (final post in posts) {
    if (post.id == focusedPostId) {
      return post;
    }
  }

  return null;
}

List<FeedPost> _mergeFocusedPost(List<FeedPost> posts, FeedPost? focusedPost) {
  if (focusedPost == null) {
    return posts;
  }

  if (posts.any((post) => post.id == focusedPost.id)) {
    return posts;
  }

  return [focusedPost, ...posts];
}

int? _compareFocused(FeedPost left, FeedPost right, String? focusedPostId) {
  if (focusedPostId == null || focusedPostId.isEmpty) {
    return null;
  }

  final leftFocused = left.id == focusedPostId;
  final rightFocused = right.id == focusedPostId;
  if (leftFocused == rightFocused) {
    return 0;
  }

  return leftFocused ? -1 : 1;
}
