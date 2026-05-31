import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vecino_hn/core/widgets/app_state_view.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/notifications/application/notifications_provider.dart';
import 'package:vecino_hn/features/notifications/data/firestore_notification_repository.dart';
import 'package:vecino_hn/features/notifications/domain/app_notification.dart';
import 'package:vecino_hn/features/reports/application/pending_report_reviews_provider.dart';
import 'package:vecino_hn/features/reports/data/report_review_tracker.dart';
import 'package:vecino_hn/features/reports/domain/pending_report_review.dart';

class NotificationsPage extends ConsumerWidget {
  const NotificationsPage({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    final _ = await ref.refresh(notificationsProvider.future);
  }

  Future<void> _markAllAsRead(WidgetRef ref) async {
    final uid = ref.read(sessionControllerProvider).value?.authUid;
    if (uid == null || uid.isEmpty) {
      return;
    }

    await ref.read(notificationRepositoryProvider).markAllAsRead(uid: uid);
    ref.invalidate(notificationsProvider);
  }

  Future<void> _markAsRead(WidgetRef ref, String notificationId) async {
    await ref.read(notificationRepositoryProvider).markAsRead(
          notificationId: notificationId,
        );
    ref.invalidate(notificationsProvider);
  }

  Future<void> _dismissPendingReview(
    WidgetRef ref,
    PendingReportReview review,
  ) async {
    await ref.read(reportReviewTrackerProvider).dismissPendingReview(
          uid: review.uid,
          postId: review.postId,
        );
    ref.invalidate(pendingReportReviewsProvider);
  }

  Future<void> _cleanupResolvedPendingReviews(
    WidgetRef ref,
    List<PendingReportReview> pendingReviews,
    Set<String> resolvedPostIds,
  ) async {
    if (pendingReviews.isEmpty || resolvedPostIds.isEmpty) {
      return;
    }

    final removablePostIds = pendingReviews
        .map((review) => review.postId)
        .where(resolvedPostIds.contains)
        .toSet();
    if (removablePostIds.isEmpty) {
      return;
    }

    await ref.read(reportReviewTrackerProvider).dismissPendingReviews(
          uid: pendingReviews.first.uid,
          postIds: removablePostIds,
        );
    ref.invalidate(pendingReportReviewsProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationsAsync = ref.watch(notificationsProvider);
    final pendingReviewsAsync = ref.watch(pendingReportReviewsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notificaciones'),
        actions: [
          IconButton(
            onPressed: () => _refresh(ref),
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar notificaciones',
          ),
          TextButton(
            onPressed: () => _markAllAsRead(ref),
            child: const Text('Marcar leidas'),
          ),
        ],
      ),
      body: notificationsAsync.when(
        data: (items) => pendingReviewsAsync.when(
          data: (pendingReviews) {
            final criticalItems = items.where((item) => item.isCriticalAlert).toList();
            final regularItems = items.where((item) => !item.isCriticalAlert).toList();
            final resolvedPostIds = regularItems
                .where((item) => item.tipo.trim().toLowerCase() == 'moderacion_resuelta')
                .map((item) => item.postId)
                .whereType<String>()
                .toSet();
            if (pendingReviews.isNotEmpty && resolvedPostIds.isNotEmpty) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _cleanupResolvedPendingReviews(ref, pendingReviews, resolvedPostIds);
              });
            }
            final visiblePendingReviews = pendingReviews
                .where((review) => !resolvedPostIds.contains(review.postId))
                .toList();
            final content = items.isEmpty && visiblePendingReviews.isEmpty
                ? const AppStateView.empty(
                    title: 'Sin notificaciones',
                    message: 'Cuando exista actividad relevante para tu cuenta, aparecera aqui.',
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      if (criticalItems.isNotEmpty) ...[
                        _NotificationSectionHeader(
                          title: 'Alertas criticas',
                          subtitle: criticalItems.length == 1
                              ? '1 seguimiento urgente requiere revision rapida.'
                              : '${criticalItems.length} seguimientos urgentes requieren revision rapida.',
                          actions: [
                            OutlinedButton.icon(
                              onPressed: () {
                                context.go('/feed');
                              },
                              icon: const Icon(Icons.home_outlined),
                              label: const Text('Ir al feed'),
                            ),
                            FilledButton.tonalIcon(
                              onPressed: () => _markAllAsRead(ref),
                              icon: const Icon(Icons.done_all_outlined),
                              label: const Text('Marcar revisadas'),
                            ),
                          ],
                        ),
                        ...criticalItems.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _NotificationCard(
                              item: item,
                              onOpenFeed: () {
                                final postId = item.postId;
                                if (postId == null || postId.isEmpty) {
                                  context.go('/feed');
                                  return;
                                }

                                context.go('/feed?postId=$postId&focusSource=alert');
                              },
                              onMarkAsRead: () => _markAsRead(ref, item.id),
                            ),
                          ),
                        ),
                      ],
                      if (visiblePendingReviews.isNotEmpty) ...[
                        if (criticalItems.isNotEmpty)
                          const SizedBox(height: 8),
                        _NotificationSectionHeader(
                          title: 'Contenido en revision',
                          subtitle: visiblePendingReviews.length == 1
                              ? '1 reporte tuyo sigue en revision local.'
                              : '${visiblePendingReviews.length} reportes tuyos siguen en revision local.',
                        ),
                        ...visiblePendingReviews.map(
                          (review) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _PendingReviewCard(
                              review: review,
                              onDismiss: () => _dismissPendingReview(ref, review),
                            ),
                          ),
                        ),
                      ],
                      if (regularItems.isNotEmpty) ...[
                        if (criticalItems.isNotEmpty || visiblePendingReviews.isNotEmpty)
                          const SizedBox(height: 8),
                        const _NotificationSectionHeader(
                          title: 'Actividad reciente',
                          subtitle: 'Moderacion, verificacion y demas novedades de tu cuenta.',
                        ),
                        ...regularItems.map(
                          (item) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _NotificationCard(
                              item: item,
                              onOpenFeed: item.canOpenModerationResolutionFeed
                                  ? () {
                                      final postId = item.postId;
                                      if (postId == null || postId.isEmpty) {
                                        context.go('/feed');
                                        return;
                                      }

                                      context.go(
                                        '/feed?postId=$postId&focusSource=moderationResolution',
                                      );
                                    }
                                  : null,
                              onMarkAsRead: () => _markAsRead(ref, item.id),
                            ),
                          ),
                        ),
                      ],
                    ],
                  );

            return RefreshIndicator(
              onRefresh: () => _refresh(ref),
              child: items.isEmpty && visiblePendingReviews.isEmpty
                  ? ListView(
                      padding: const EdgeInsets.all(16),
                      children: [content],
                    )
                  : content,
            );
          },
          loading: () => const AppStateView.loading(
            message: 'Cargando notificaciones...',
          ),
          error: (error, stackTrace) => AppStateView.error(
            title: 'No se pudieron cargar las notificaciones locales',
            message: error.toString(),
          ),
        ),
        loading: () => const AppStateView.loading(
          message: 'Cargando notificaciones...',
        ),
        error: (error, stackTrace) => AppStateView.error(
          title: 'No se pudieron cargar las notificaciones',
          message: error.toString(),
        ),
      ),
    );
  }
}

class _NotificationSectionHeader extends StatelessWidget {
  const _NotificationSectionHeader({
    required this.title,
    required this.subtitle,
    this.actions = const <Widget>[],
  });

  final String title;
  final String subtitle;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(subtitle, style: theme.textTheme.bodySmall),
          if (actions.isNotEmpty) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: actions,
            ),
          ],
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({
    required this.item,
    this.onOpenFeed,
    this.onMarkAsRead,
  });

  final AppNotification item;
  final VoidCallback? onOpenFeed;
  final VoidCallback? onMarkAsRead;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryActionLabel = _primaryActionLabel();
    final secondaryActionLabel = item.leida ? null : _secondaryActionLabel();
    final accent = switch (item.prioridad) {
      'alta' => const Color(0xFFC63C2F),
      'media' => const Color(0xFFD4A017),
      _ => const Color(0xFF2F6DB2),
    };

    return Card(
      color: item.leida ? null : accent.withValues(alpha: 0.08),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.titulo,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: item.leida ? FontWeight.w600 : FontWeight.w700,
                    ),
                  ),
                ),
                Text(item.createdAtLabel, style: theme.textTheme.bodySmall),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _NotificationChip(
                  label: item.typeLabel,
                  foregroundColor: accent,
                  backgroundColor: accent.withValues(alpha: 0.12),
                ),
                _NotificationChip(
                  label: item.priorityLabel,
                  foregroundColor: accent,
                  backgroundColor: accent.withValues(alpha: 0.08),
                ),
                if (item.alertStageLabel case final stageLabel?)
                  _NotificationChip(
                    label: stageLabel,
                    foregroundColor: const Color(0xFF6B2E12),
                    backgroundColor: const Color(0xFFF6D9B8),
                  ),
                if (item.moderationOutcomeLabel case final moderationLabel?)
                  _NotificationChip(
                    label: moderationLabel,
                    foregroundColor: const Color(0xFF204C7A),
                    backgroundColor: const Color(0xFFD9E8F5),
                  ),
                if (!item.leida)
                  _NotificationChip(
                    label: 'Sin leer',
                    foregroundColor: theme.colorScheme.primary,
                    backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.08),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(item.cuerpo, style: theme.textTheme.bodyMedium),
            if ((item.coloniaId ?? '').isNotEmpty) ...[
              const SizedBox(height: 8),
              Text('Colonia: ${item.coloniaId}', style: theme.textTheme.bodySmall),
            ],
            if (primaryActionLabel != null) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  FilledButton.tonalIcon(
                    onPressed: onOpenFeed,
                    icon: const Icon(Icons.open_in_new_outlined),
                    label: Text(primaryActionLabel),
                  ),
                  if (secondaryActionLabel != null)
                    OutlinedButton.icon(
                      onPressed: onMarkAsRead,
                      icon: const Icon(Icons.done_outline),
                      label: Text(secondaryActionLabel),
                    ),
                ],
              ),
            ] else if (secondaryActionLabel != null) ...[
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: onMarkAsRead,
                icon: const Icon(Icons.done_outline),
                label: Text(secondaryActionLabel),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String? _primaryActionLabel() {
    if (item.canOpenModerationResolutionFeed) {
      return 'Ver decision en feed';
    }

    return switch (item.alertStageLabel) {
      'Confirmada' => 'Seguir alerta en feed',
      'Actualizacion' => 'Ver actualizacion en feed',
      'Cierre' => 'Ver cierre en feed',
      'Seguimiento' => 'Abrir seguimiento en feed',
      _ => null,
    };
  }

  String? _secondaryActionLabel() {
    if (item.isModerationResolution) {
      return 'Marcar decision leida';
    }

    return switch (item.alertStageLabel) {
      'Cierre' => 'Marcar cierre revisado',
      'Actualizacion' => 'Marcar actualizacion revisada',
      'Confirmada' => 'Marcar confirmacion revisada',
      _ => 'Marcar seguimiento revisado',
    };
  }
}

class _NotificationChip extends StatelessWidget {
  const _NotificationChip({
    required this.label,
    required this.foregroundColor,
    required this.backgroundColor,
  });

  final String label;
  final Color foregroundColor;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: theme.textTheme.labelMedium?.copyWith(
          color: foregroundColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _PendingReviewCard extends StatelessWidget {
  const _PendingReviewCard({
    required this.review,
    required this.onDismiss,
  });

  final PendingReportReview review;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const accent = Color(0xFFE07A13);

    return Card(
      color: accent.withValues(alpha: 0.08),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    review.postTitle,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(review.createdAtLabel, style: theme.textTheme.bodySmall),
              ],
            ),
            const SizedBox(height: 10),
            const Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _NotificationChip(
                  label: 'En revision',
                  foregroundColor: accent,
                  backgroundColor: Color(0xFFF4D2B3),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Tu reporte fue enviado. Esta publicacion salio del feed mientras moderacion la revisa.',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            Text('Colonia: ${review.coloniaNombre}', style: theme.textTheme.bodySmall),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: onDismiss,
              icon: const Icon(Icons.done_outline),
              label: const Text('Entendido'),
            ),
          ],
        ),
      ),
    );
  }
}