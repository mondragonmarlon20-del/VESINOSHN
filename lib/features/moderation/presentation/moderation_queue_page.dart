import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vecino_hn/core/widgets/app_state_view.dart';
import 'package:vecino_hn/features/feed/application/feed_provider.dart';
import 'package:vecino_hn/features/moderation/application/moderation_access.dart';
import 'package:vecino_hn/features/moderation/application/moderation_queue_provider.dart';
import 'package:vecino_hn/features/moderation/data/firestore_moderation_repository.dart';
import 'package:vecino_hn/features/moderation/domain/moderation_decision.dart';
import 'package:vecino_hn/features/moderation/domain/moderation_queue_item.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';

class ModerationQueuePage extends ConsumerWidget {
  const ModerationQueuePage({super.key});

  Future<void> _refreshQueue(WidgetRef ref) async {
    final _ = await ref.refresh(moderationQueueProvider.future);
    final _ = await ref.refresh(feedProvider.future);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canModerateAsync = ref.watch(currentUserCanModerateProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Moderacion'),
        actions: [
          IconButton(
            onPressed: () => _refreshQueue(ref),
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar cola',
          ),
        ],
      ),
      body: canModerateAsync.when(
        data: (canModerate) {
          if (!canModerate) {
            return const AppStateView.empty(
              title: 'Acceso restringido',
              message: 'Esta cola solo esta disponible para perfiles de moderacion.',
            );
          }

          final queueAsync = ref.watch(moderationQueueProvider);
          return queueAsync.when(
            data: (items) {
              final content = items.isEmpty
                  ? const AppStateView.empty(
                      title: 'Sin casos pendientes',
                      message: 'No hay elementos recientes en la cola de moderacion.',
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: items.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        return _ModerationQueueCard(item: items[index]);
                      },
                    );

              return RefreshIndicator(
                onRefresh: () => _refreshQueue(ref),
                child: items.isEmpty
                    ? ListView(
                        padding: const EdgeInsets.all(16),
                        children: [content],
                      )
                    : content,
              );
            },
            loading: () => const AppStateView.loading(
              message: 'Cargando cola de moderacion...',
            ),
            error: (error, stackTrace) => AppStateView.error(
              title: 'No se pudo cargar la cola',
              message: error.toString(),
            ),
          );
        },
        loading: () => const AppStateView.loading(
          message: 'Verificando permisos...',
        ),
        error: (error, stackTrace) => AppStateView.error(
          title: 'No se pudo validar el acceso',
          message: error.toString(),
        ),
      ),
    );
  }
}

class _ModerationQueueCard extends ConsumerStatefulWidget {
  const _ModerationQueueCard({required this.item});

  final ModerationQueueItem item;

  @override
  ConsumerState<_ModerationQueueCard> createState() => _ModerationQueueCardState();
}

class _ModerationQueueCardState extends ConsumerState<_ModerationQueueCard> {
  bool _isSubmitting = false;
  bool _showDetails = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final theme = Theme.of(context);
    final severityColor = switch (item.severidad) {
      'critica' => const Color(0xFFC63C2F),
      'alta' => const Color(0xFFE07A13),
      'media' => const Color(0xFFD4A017),
      _ => const Color(0xFF2F6DB2),
    };
    final isResolved = item.estado != 'pending_review';

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: severityColor.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    item.severityLabel.toUpperCase(),
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: severityColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    item.reportCountLabel,
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                Text(item.createdAtLabel, style: theme.textTheme.bodyMedium),
              ],
            ),
            const SizedBox(height: 12),
            Text(item.postTitulo, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                _ModerationInfoChip(
                  label: item.motivoLabel,
                  foregroundColor: severityColor,
                  backgroundColor: severityColor.withValues(alpha: 0.1),
                ),
                _ModerationInfoChip(
                  label: item.statusLabel,
                  foregroundColor: theme.colorScheme.primary,
                  backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.08),
                ),
              ],
            ),
            if (item.postResumen.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(item.postResumen, style: theme.textTheme.bodyMedium),
            ],
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Contexto rapido',
                    style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Text('Autor de la publicacion: ${item.postAutor}', style: theme.textTheme.bodySmall),
                  Text('Colonia: ${item.coloniaNombre}', style: theme.textTheme.bodySmall),
                  Text('Autor reportado: ${item.uid}', style: theme.textTheme.bodySmall),
                  if (item.lastReporterUid.isNotEmpty)
                    Text('Ultimo reportante: ${item.lastReporterUid}', style: theme.textTheme.bodySmall),
                ],
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  _showDetails = !_showDetails;
                });
              },
              icon: Icon(_showDetails ? Icons.expand_less : Icons.expand_more),
              label: Text(_showDetails ? 'Ocultar detalle del caso' : 'Ver detalle del caso'),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: () {
                context.push('/feed?postId=${item.postId}&focusSource=moderation');
              },
              icon: const Icon(Icons.open_in_new_outlined),
              label: const Text('Abrir post en feed'),
            ),
            if (_showDetails) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: theme.dividerColor),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Impacto de la decision', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    Text(
                      'Mantener visible devuelve el post al estado publicado. Ocultar post lo saca del feed y deja constancia de moderacion manual.',
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 12),
                    Text('Post ID: ${item.postId}', style: theme.textTheme.bodySmall),
                    Text('Reporte origen: ${item.reportId}', style: theme.textTheme.bodySmall),
                    Text('Estado interno: ${item.estado}', style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isSubmitting || isResolved
                        ? null
                        : () => _resolve(ModerationDecision.keepVisible),
                    child: Text(_isSubmitting ? 'Procesando...' : 'Mantener visible'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _isSubmitting || isResolved
                        ? null
                        : () => _resolve(ModerationDecision.hidePost),
                    child: Text(_isSubmitting ? 'Procesando...' : 'Ocultar del feed'),
                  ),
                ),
              ],
            ),
            if (isResolved) ...[
              const SizedBox(height: 12),
              Text(
                'Caso resuelto: ${item.statusLabel}.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _resolve(ModerationDecision decision) async {
    final reviewerUid = ref.read(sessionControllerProvider).value?.authUid;
    if (reviewerUid == null || reviewerUid.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo identificar el moderador actual.')),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      await ref.read(moderationRepositoryProvider).resolveCase(
            queueId: widget.item.id,
            postId: widget.item.postId,
            reportId: widget.item.reportId,
            reviewerUid: reviewerUid,
            decision: decision,
          );
      final _ = await ref.refresh(feedProvider.future);
      final _ = await ref.refresh(moderationQueueProvider.future);
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            decision == ModerationDecision.hidePost
                ? 'Post ocultado y caso resuelto.'
                : 'Caso resuelto sin ocultar el post.',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo resolver el caso: $error')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }
}

class _ModerationInfoChip extends StatelessWidget {
  const _ModerationInfoChip({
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