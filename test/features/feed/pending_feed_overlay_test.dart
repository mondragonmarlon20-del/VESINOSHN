import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vecino_hn/app/app.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/auth/domain/session_repository.dart';
import 'package:vecino_hn/features/feed/application/feed_provider.dart';
import 'package:vecino_hn/features/feed/data/seed_feed_repository.dart';
import 'package:vecino_hn/features/feed/domain/feed_page.dart';
import 'package:vecino_hn/features/feed/domain/feed_post.dart';
import 'package:vecino_hn/features/feed/domain/feed_repository.dart';
import 'package:vecino_hn/features/profile/data/colonia_repository.dart';
import 'package:vecino_hn/features/posts/data/firestore_post_repository.dart';
import 'package:vecino_hn/features/posts/data/isar_pending_post_queue.dart';
import 'package:vecino_hn/features/posts/domain/create_post_input.dart';
import 'package:vecino_hn/features/posts/domain/pending_post.dart';
import 'package:vecino_hn/features/posts/domain/pending_post_queue.dart';
import 'package:vecino_hn/features/posts/domain/post_create_result.dart';
import 'package:vecino_hn/features/posts/domain/post_repository.dart';

void main() {
  test('prepends current user pending posts before published feed items', () async {
    final container = ProviderContainer(
      overrides: [
        sessionRepositoryProvider.overrideWithValue(
          _StaticSessionRepository(
            const AppSession(
              isAuthenticated: true,
              authUid: 'user-1',
              nombre: 'Carlos',
              apellido: 'Ramirez',
              coloniaId: 'bo_el_centro',
              coloniaNombre: 'Bo. El Centro',
              ciudad: 'Trojes',
              depto: 'El Paraiso',
            ),
          ),
        ),
        coloniaRepositoryProvider.overrideWithValue(const SeedColoniaRepository()),
        feedRepositoryProvider.overrideWithValue(
          _StaticFeedRepository(
            FeedPage(
              items: [
                FeedPost(
                  id: 'remote-1',
                  coloniaId: 'bo_el_centro',
                  coloniaNombre: 'Bo. El Centro',
                  tipo: FeedPostType.alerta,
                  titulo: 'Publicacion remota',
                  descripcion: 'Visible desde Firestore',
                  autor: 'Patronato',
                  urgente: false,
                  createdAt: DateTime(2026, 5, 26, 8),
                  createdAtLabel: 'Hace 1 h',
                ),
              ],
              hasMore: false,
            ),
          ),
        ),
        pendingPostQueueProvider.overrideWithValue(
          _StaticPendingPostQueue([
            PendingPost(
              localId: 'local-1',
              queuedAt: DateTime(2026, 5, 26, 9),
              input: const CreatePostInput(
                uid: 'user-1',
                coloniaId: 'bo_el_centro',
                coloniaNombre: 'Bo. El Centro',
                autor: 'Carlos Ramirez',
                titulo: 'Publicacion local pendiente',
                texto: 'Sin conexion por ahora',
                tipo: PostCategory.comunidad,
                urgente: false,
              ),
            ),
            PendingPost(
              localId: 'local-2',
              queuedAt: DateTime(2026, 5, 26, 10),
              input: const CreatePostInput(
                uid: 'other-user',
                coloniaId: 'bo_el_centro',
                coloniaNombre: 'Bo. El Centro',
                autor: 'Otro vecino',
                titulo: 'No deberia verse',
                texto: 'Pertenece a otro usuario',
                tipo: PostCategory.alerta,
                urgente: true,
              ),
            ),
          ]),
        ),
      ],
    );
    addTearDown(container.dispose);

    final state = await container.read(feedProvider.future);

    expect(state.posts, hasLength(2));
    expect(state.posts.first.titulo, 'Publicacion local pendiente');
    expect(state.posts.first.status, FeedPostStatus.pendingSync);
    expect(state.posts.first.pendingLocalId, 'local-1');
    expect(state.posts.last.id, 'remote-1');
  });

  testWidgets('discards pending post from feed actions', (WidgetTester tester) async {
    final sessionRepository = _StaticSessionRepository(
      const AppSession(
        isAuthenticated: true,
        authUid: 'user-1',
        nombre: 'Carlos',
        apellido: 'Ramirez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );
    final queue = _MutablePendingPostQueue([
      PendingPost(
        localId: 'local-1',
        queuedAt: DateTime(2026, 5, 26, 9),
        input: const CreatePostInput(
          uid: 'user-1',
          coloniaId: 'bo_el_centro',
          coloniaNombre: 'Bo. El Centro',
          autor: 'Carlos Ramirez',
          titulo: 'Publicacion local pendiente',
          texto: 'Sin conexion por ahora',
          tipo: PostCategory.comunidad,
          urgente: false,
        ),
      ),
    ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(sessionRepository),
          coloniaRepositoryProvider.overrideWithValue(const SeedColoniaRepository()),
          feedRepositoryProvider.overrideWithValue(
            const _StaticFeedRepository(
              FeedPage(
                items: [],
                hasMore: false,
              ),
            ),
          ),
          pendingPostQueueProvider.overrideWithValue(queue),
          postRepositoryProvider.overrideWithValue(const _FakePostRepository()),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Publicacion local pendiente'), findsOneWidget);
    expect(find.text('Cola de envio'), findsOneWidget);
    expect(find.text('Tienes 1 publicacion pendiente de envio.'), findsOneWidget);
    expect(find.text('Reintentar pendientes'), findsOneWidget);
    expect(find.text('Descartar'), findsOneWidget);

    await tester.ensureVisible(find.text('Descartar'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Descartar'));
    await tester.pumpAndSettle();

    expect(find.text('Publicacion local pendiente'), findsNothing);
    expect(find.text('Cola de envio'), findsNothing);
    expect(queue.items, isEmpty);
    expect(find.text('Publicacion pendiente descartada.'), findsOneWidget);
  });
}

class _StaticSessionRepository implements SessionRepository {
  _StaticSessionRepository(this.session);

  final AppSession session;

  @override
  Future<void> clearSession() async {}

  @override
  Future<AppSession> restoreSession() async {
    return session;
  }

  @override
  Future<AppSession> restoreSessionForUid(String uid) async {
    return session;
  }

  @override
  Future<void> saveSession(AppSession session) async {}
}

class _StaticFeedRepository implements FeedRepository {
  const _StaticFeedRepository(this.page);

  final FeedPage page;

  @override
  Future<FeedPage> fetchFeed({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    DateTime? ownStartAfter,
    DateTime? neighborStartAfter,
    int limit = 20,
  }) async {
    return page;
  }

  @override
  Future<FeedPost?> fetchPostById({
    required String postId,
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
  }) async {
    for (final item in page.items) {
      if (item.id == postId) {
        return item;
      }
    }

    return null;
  }
}

class _StaticPendingPostQueue implements PendingPostQueue {
  const _StaticPendingPostQueue(this.items);

  final List<PendingPost> items;

  @override
  Future<void> enqueue(PendingPost post) async {}

  @override
  Future<List<PendingPost>> listPending() async {
    return items;
  }

  @override
  Future<void> remove(String localId) async {}
}

class _MutablePendingPostQueue implements PendingPostQueue {
  _MutablePendingPostQueue(List<PendingPost> initialItems) : items = List<PendingPost>.from(initialItems);

  final List<PendingPost> items;

  @override
  Future<void> enqueue(PendingPost post) async {
    items.add(post);
  }

  @override
  Future<List<PendingPost>> listPending() async {
    return List<PendingPost>.from(items);
  }

  @override
  Future<void> remove(String localId) async {
    items.removeWhere((post) => post.localId == localId);
  }
}

class _FakePostRepository implements PostRepository {
  const _FakePostRepository();

  @override
  Future<PostCreateResult> createPost(CreatePostInput input) async {
    return const PostCreateResult.published();
  }

  @override
  Future<int> syncPendingPosts() async {
    return 0;
  }
}