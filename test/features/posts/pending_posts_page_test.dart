import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/auth/domain/session_repository.dart';
import 'package:vecino_hn/features/feed/data/seed_feed_repository.dart';
import 'package:vecino_hn/features/profile/data/colonia_repository.dart';
import 'package:vecino_hn/features/posts/data/firestore_post_repository.dart';
import 'package:vecino_hn/features/posts/data/isar_pending_post_queue.dart';
import 'package:vecino_hn/features/posts/domain/create_post_input.dart';
import 'package:vecino_hn/features/posts/domain/pending_post.dart';
import 'package:vecino_hn/features/posts/domain/pending_post_queue.dart';
import 'package:vecino_hn/features/posts/domain/post_create_result.dart';
import 'package:vecino_hn/features/posts/domain/post_repository.dart';
import 'package:vecino_hn/features/posts/presentation/pending_posts_page.dart';

void main() {
  testWidgets('shows empty state when no pending posts exist for current user', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(
            _StaticSessionRepository(
              const AppSession(
                isAuthenticated: true,
                authUid: 'user-1',
                coloniaId: 'bo_el_centro',
                coloniaNombre: 'Bo. El Centro',
                ciudad: 'Trojes',
                depto: 'El Paraiso',
              ),
            ),
          ),
          coloniaRepositoryProvider.overrideWithValue(const SeedColoniaRepository()),
          feedRepositoryProvider.overrideWithValue(SeedFeedRepository()),
          pendingPostQueueProvider.overrideWithValue(_MutablePendingPostQueue(const [])),
          postRepositoryProvider.overrideWithValue(const _FakePostRepository()),
        ],
        child: const MaterialApp(home: PendingPostsPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Cola de envio'), findsOneWidget);
    expect(find.text('Sin publicaciones pendientes'), findsOneWidget);
  });

  testWidgets('shows current user pending posts and allows discard', (WidgetTester tester) async {
    final queue = _MutablePendingPostQueue([
      PendingPost(
        localId: 'local-1',
        queuedAt: DateTime(2026, 5, 26, 9),
        input: const CreatePostInput(
          uid: 'user-1',
          coloniaId: 'bo_el_centro',
          coloniaNombre: 'Bo. El Centro',
          autor: 'Carlos Ramirez',
          titulo: 'Post pendiente',
          texto: 'Pendiente de enviar',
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
          titulo: 'No visible',
          texto: 'No debe aparecer',
          tipo: PostCategory.alerta,
          urgente: true,
        ),
      ),
    ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(
            _StaticSessionRepository(
              const AppSession(
                isAuthenticated: true,
                authUid: 'user-1',
                coloniaId: 'bo_el_centro',
                coloniaNombre: 'Bo. El Centro',
                ciudad: 'Trojes',
                depto: 'El Paraiso',
              ),
            ),
          ),
          coloniaRepositoryProvider.overrideWithValue(const SeedColoniaRepository()),
          feedRepositoryProvider.overrideWithValue(SeedFeedRepository()),
          pendingPostQueueProvider.overrideWithValue(queue),
          postRepositoryProvider.overrideWithValue(const _FakePostRepository()),
        ],
        child: const MaterialApp(home: PendingPostsPage()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Tienes 1 publicacion pendiente de envio.'), findsOneWidget);
    expect(find.text('Post pendiente'), findsOneWidget);
    expect(find.text('No visible'), findsNothing);

    await tester.tap(find.text('Descartar'));
    await tester.pumpAndSettle();

    expect(queue.items.where((item) => item.localId == 'local-1'), isEmpty);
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