import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/core/widgets/app_state_view.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/feed/application/feed_provider.dart';
import 'package:vecino_hn/features/posts/data/firestore_post_repository.dart';
import 'package:vecino_hn/features/posts/data/isar_pending_post_queue.dart';
import 'package:vecino_hn/features/posts/domain/pending_post.dart';

class PendingPostsPage extends ConsumerStatefulWidget {
  const PendingPostsPage({super.key});

  @override
  ConsumerState<PendingPostsPage> createState() => _PendingPostsPageState();
}

class _PendingPostsPageState extends ConsumerState<PendingPostsPage> {
  late Future<List<PendingPost>> _pendingPostsFuture;

  @override
  void initState() {
    super.initState();
    _pendingPostsFuture = _loadPendingPosts();
  }

  Future<List<PendingPost>> _loadPendingPosts() {
    return ref.read(pendingPostQueueProvider).listPending();
  }

  Future<void> _refresh() async {
    ref.invalidate(feedProvider);
    setState(() {
      _pendingPostsFuture = _loadPendingPosts();
    });
    await _pendingPostsFuture;
  }

  Future<void> _discardPendingPost(String localId) async {
    await ref.read(pendingPostQueueProvider).remove(localId);
    await _refresh();
  }

  Future<void> _retryPendingPosts() async {
    final synced = await ref.read(postRepositoryProvider).syncPendingPosts();
    await _refresh();
    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          synced > 0
              ? 'Se reenviaron $synced publicaciones pendientes.'
              : 'Aun no se pudieron reenviar las publicaciones pendientes.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionControllerProvider).value;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cola de envio'),
        actions: [
          IconButton(
            onPressed: _refresh,
            icon: const Icon(Icons.refresh),
            tooltip: 'Actualizar cola de envio',
          ),
        ],
      ),
      body: FutureBuilder<List<PendingPost>>(
        future: _pendingPostsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const AppStateView.loading(
              message: 'Cargando cola de envio...',
            );
          }

          if (snapshot.hasError) {
            return AppStateView.error(
              title: 'No se pudo cargar la cola',
              message: snapshot.error.toString(),
            );
          }

          final authUid = session?.authUid;
          final coloniaId = session?.coloniaId;
          final items = (snapshot.data ?? const <PendingPost>[])
              .where((item) => authUid != null && authUid.isNotEmpty && item.input.uid == authUid)
              .where((item) => coloniaId != null && coloniaId.isNotEmpty && item.input.coloniaId == coloniaId)
              .toList()
            ..sort((left, right) => right.queuedAt.compareTo(left.queuedAt));

          if (items.isEmpty) {
            return RefreshIndicator(
              onRefresh: _refresh,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: const [
                  AppStateView.empty(
                    title: 'Sin publicaciones pendientes',
                    message: 'Cuando una publicacion no pueda enviarse por conexion, aparecera aqui para reintentarla o descartarla.',
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          items.length == 1
                              ? 'Tienes 1 publicacion pendiente de envio.'
                              : 'Tienes ${items.length} publicaciones pendientes de envio.',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Usa esta cola para revisar que sigue pendiente y limpiar publicaciones que ya no quieras reenviar.',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            FilledButton.tonalIcon(
                              onPressed: _retryPendingPosts,
                              icon: const Icon(Icons.sync),
                              label: const Text('Reintentar pendientes'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                ...items.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _PendingPostCard(
                      item: item,
                      onDiscard: () => _discardPendingPost(item.localId),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _PendingPostCard extends ConsumerWidget {
  const _PendingPostCard({required this.item, required this.onDiscard});

  final PendingPost item;
  final Future<void> Function() onDiscard;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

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
                    color: const Color(0xFFE8A317).withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    item.input.tipo.name,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: const Color(0xFF9A6500),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                Text(_formatQueuedAt(item.queuedAt), style: theme.textTheme.bodySmall),
              ],
            ),
            const SizedBox(height: 12),
            Text(item.input.titulo, style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(item.input.texto, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 8),
            Text(item.input.autor, style: theme.textTheme.bodySmall),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () async {
                      await onDiscard();
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Publicacion pendiente descartada.')),
                        );
                      }
                    },
                    child: const Text('Descartar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatQueuedAt(DateTime queuedAt) {
    final difference = DateTime.now().difference(queuedAt);
    if (difference.inMinutes < 1) {
      return 'Ahora';
    }
    if (difference.inMinutes < 60) {
      return 'Hace ${difference.inMinutes} min';
    }
    if (difference.inHours < 24) {
      return 'Hace ${difference.inHours} h';
    }
    return 'Hace ${difference.inDays} d';
  }
}