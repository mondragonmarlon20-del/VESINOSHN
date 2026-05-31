import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/auth/domain/session_repository.dart';
import 'package:vecino_hn/features/posts/data/alert_post_policy.dart';
import 'package:vecino_hn/features/posts/data/firestore_post_repository.dart';
import 'package:vecino_hn/features/posts/data/isar_post_draft_repository.dart';
import 'package:vecino_hn/features/posts/domain/create_post_input.dart';
import 'package:vecino_hn/features/posts/domain/post_create_result.dart';
import 'package:vecino_hn/features/posts/domain/post_draft.dart';
import 'package:vecino_hn/features/posts/domain/post_draft_repository.dart';
import 'package:vecino_hn/features/posts/domain/post_repository.dart';
import 'package:vecino_hn/features/posts/presentation/create_post_page.dart';

void main() {
  testWidgets('shows clean alert policy message when alert limit is reached', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(
            _StaticSessionRepository(
              const AppSession(
                isAuthenticated: true,
                authUid: 'uid-123',
                nombre: 'Marta',
                apellido: 'Lopez',
                coloniaId: 'bo_san_rafael',
                coloniaNombre: 'Bo. San Rafael',
                ciudad: 'Trojes',
                depto: 'El Paraiso',
              ),
            ),
          ),
          postDraftRepositoryProvider.overrideWithValue(_InMemoryPostDraftRepository()),
          postRepositoryProvider.overrideWithValue(
            const _FailingPostRepository(
              PostPolicyException('Ya alcanzaste el maximo de 2 alertas por hora para tu colonia.'),
            ),
          ),
        ],
        child: const MaterialApp(home: CreatePostPage()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextFormField, 'Titulo'), 'Alerta seria');
    await tester.enterText(find.widgetWithText(TextFormField, 'Que esta pasando?'), 'Hay una fuga fuerte de agua en la calle principal.');
    await tester.scrollUntilVisible(
      find.text('Publicar'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Publicar'));
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.text('Ya alcanzaste el maximo de 2 alertas por hora para tu colonia.'), findsOneWidget);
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

class _InMemoryPostDraftRepository implements PostDraftRepository {
  final Map<String, PostDraft> _drafts = <String, PostDraft>{};

  @override
  Future<void> clearDraft({required String uid, required String coloniaId}) async {
    _drafts.remove('$uid|$coloniaId');
  }

  @override
  Future<PostDraft?> fetchDraft({required String uid, required String coloniaId}) async {
    return _drafts['$uid|$coloniaId'];
  }

  @override
  Future<void> saveDraft(PostDraft draft) async {
    _drafts['${draft.uid}|${draft.coloniaId}'] = draft;
  }
}

class _FailingPostRepository implements PostRepository {
  const _FailingPostRepository(this.error);

  final Object error;

  @override
  Future<PostCreateResult> createPost(CreatePostInput input) async {
    throw error;
  }

  @override
  Future<int> syncPendingPosts() async {
    return 0;
  }
}