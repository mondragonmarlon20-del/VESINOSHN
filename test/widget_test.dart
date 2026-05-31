import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vecino_hn/app/app.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/auth/domain/auth_service.dart';
import 'package:vecino_hn/features/admin/data/firestore_admin_audit_log_repository.dart';
import 'package:vecino_hn/features/admin/domain/admin_audit_log_entry.dart';
import 'package:vecino_hn/features/admin/domain/admin_audit_log_repository.dart';
import 'package:vecino_hn/features/feed/data/firestore_daily_summary_repository.dart';
import 'package:vecino_hn/features/feed/presentation/feed_home_page.dart';
import 'package:vecino_hn/features/feed/data/seed_feed_repository.dart';
import 'package:vecino_hn/features/feed/domain/daily_summary.dart';
import 'package:vecino_hn/features/feed/domain/daily_summary_repository.dart';
import 'package:vecino_hn/features/feed/domain/feed_page.dart';
import 'package:vecino_hn/features/feed/domain/feed_post.dart';
import 'package:vecino_hn/features/feed/domain/feed_repository.dart';
import 'package:vecino_hn/features/moderation/application/moderation_queue_provider.dart';
import 'package:vecino_hn/features/moderation/data/firestore_moderation_repository.dart';
import 'package:vecino_hn/features/moderation/domain/moderation_decision.dart';
import 'package:vecino_hn/features/moderation/domain/moderation_queue_item.dart';
import 'package:vecino_hn/features/moderation/domain/moderation_queue_repository.dart';
import 'package:vecino_hn/features/moderation/domain/moderation_repository.dart';
import 'package:vecino_hn/features/notifications/data/firestore_notification_repository.dart';
import 'package:vecino_hn/features/notifications/domain/app_notification.dart';
import 'package:vecino_hn/features/notifications/domain/notification_repository.dart';
import 'package:vecino_hn/features/profile/data/colonia_repository.dart';
import 'package:vecino_hn/features/profile/data/firestore_profile_repository.dart';
import 'package:vecino_hn/features/profile/domain/user_profile.dart';
import 'package:vecino_hn/features/posts/data/firestore_post_repository.dart';
import 'package:vecino_hn/features/posts/data/isar_post_draft_repository.dart';
import 'package:vecino_hn/features/posts/data/isar_pending_post_queue.dart';
import 'package:vecino_hn/features/posts/domain/create_post_input.dart';
import 'package:vecino_hn/features/posts/domain/pending_post.dart';
import 'package:vecino_hn/features/posts/domain/pending_post_queue.dart';
import 'package:vecino_hn/features/posts/domain/post_create_result.dart';
import 'package:vecino_hn/features/posts/domain/post_draft.dart';
import 'package:vecino_hn/features/posts/domain/post_draft_repository.dart';
import 'package:vecino_hn/features/posts/domain/post_repository.dart';
import 'package:vecino_hn/features/reports/data/firestore_report_repository.dart';
import 'package:vecino_hn/features/reports/data/report_review_tracker.dart';
import 'package:vecino_hn/features/reports/domain/create_report_input.dart';
import 'package:vecino_hn/features/reports/domain/pending_report_review.dart';
import 'package:vecino_hn/features/reports/domain/report_repository.dart';

class _FailingReportRepository implements ReportRepository {
  const _FailingReportRepository(this.failure);

  final ReportFailure failure;

  @override
  Future<void> createReport(CreateReportInput input) async {
    throw failure;
  }
}

class _SuccessfulReportRepository implements ReportRepository {
  final List<CreateReportInput> inputs = <CreateReportInput>[];

  @override
  Future<void> createReport(CreateReportInput input) async {
    inputs.add(input);
  }
}

class _InMemoryReportReviewTracker implements ReportReviewTracker {
  final Map<String, List<PendingReportReview>> _itemsByUid = <String, List<PendingReportReview>>{};

  @override
  Future<void> dismissPendingReview({required String uid, required String postId}) async {
    final current = _itemsByUid[uid] ?? <PendingReportReview>[];
    _itemsByUid[uid] = current.where((item) => item.postId != postId).toList();
  }

  @override
  Future<void> dismissPendingReviews({required String uid, required Set<String> postIds}) async {
    final current = _itemsByUid[uid] ?? <PendingReportReview>[];
    _itemsByUid[uid] = current.where((item) => !postIds.contains(item.postId)).toList();
  }

  @override
  Future<List<PendingReportReview>> listPendingReviews({required String uid}) async {
    return List<PendingReportReview>.from(_itemsByUid[uid] ?? const <PendingReportReview>[]);
  }

  @override
  Future<void> recordPendingReview(PendingReportReview review) async {
    final current = _itemsByUid[review.uid] ?? <PendingReportReview>[];
    _itemsByUid[review.uid] = [
      review,
      ...current.where((item) => item.postId != review.postId),
    ];
  }
}

class _FakeDailySummaryRepository implements DailySummaryRepository {
  const _FakeDailySummaryRepository(this.summary);

  final DailySummary? summary;

  @override
  Future<DailySummary?> fetchSummary({required String coloniaId}) async {
    return summary;
  }
}

class _FakeModerationQueueRepository implements ModerationQueueRepository {
  _FakeModerationQueueRepository(this.items);

  List<ModerationQueueItem> items;

  @override
  Future<List<ModerationQueueItem>> fetchQueue() async {
    return List<ModerationQueueItem>.from(items);
  }
}

class _FakeModerationRepository implements ModerationRepository {
  _FakeModerationRepository(this.queueRepository);

  final _FakeModerationQueueRepository queueRepository;
  final List<({
    String queueId,
    String postId,
    String reportId,
    String reviewerUid,
    ModerationDecision decision,
  })> calls = [];

  @override
  Future<void> resolveCase({
    required String queueId,
    required String postId,
    required String reportId,
    required String reviewerUid,
    required ModerationDecision decision,
  }) async {
    calls.add((
      queueId: queueId,
      postId: postId,
      reportId: reportId,
      reviewerUid: reviewerUid,
      decision: decision,
    ));
    queueRepository.items = queueRepository.items
        .map(
          (item) => item.id == queueId
              ? item.copyWith(estado: decision.queueStatus)
              : item,
        )
        .toList();
  }
}

class _PagedFeedRepository implements FeedRepository {
  _PagedFeedRepository(this._posts);

  final List<FeedPost> _posts;

  @override
  Future<FeedPage> fetchFeed({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    DateTime? ownStartAfter,
    DateTime? neighborStartAfter,
    int limit = 20,
  }) async {
    final ownItems = _posts
        .where((post) => post.coloniaId == ownColoniaId)
        .where((post) => ownStartAfter == null || post.createdAt.isBefore(ownStartAfter))
        .take(limit)
        .toList();
    final remaining = limit - ownItems.length;
    final neighborItems = remaining > 0
        ? _posts
            .where((post) => neighborColoniaIds.contains(post.coloniaId))
            .where((post) => neighborStartAfter == null || post.createdAt.isBefore(neighborStartAfter))
            .take(remaining)
            .toList()
        : const <FeedPost>[];

    return FeedPage(
      items: [...ownItems, ...neighborItems],
      hasMore: ownItems.length == limit || neighborItems.length == remaining,
      nextOwnCursor: ownItems.isEmpty ? ownStartAfter : ownItems.last.createdAt,
      nextNeighborCursor: neighborItems.isEmpty ? neighborStartAfter : neighborItems.last.createdAt,
    );
  }

  @override
  Future<FeedPost?> fetchPostById({
    required String postId,
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
  }) async {
    final visibleColonias = {ownColoniaId, ...neighborColoniaIds};
    for (final post in _posts) {
      if (post.id == postId && visibleColonias.contains(post.coloniaId)) {
        return post;
      }
    }

    return null;
  }
}

class _PartialFeedRepository implements FeedRepository {
  _PartialFeedRepository({
    required this.firstPageItems,
    required this.allPosts,
  });

  final List<FeedPost> firstPageItems;
  final List<FeedPost> allPosts;

  @override
  Future<FeedPage> fetchFeed({
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
    DateTime? ownStartAfter,
    DateTime? neighborStartAfter,
    int limit = 20,
  }) async {
    return FeedPage(
      items: firstPageItems,
      hasMore: false,
    );
  }

  @override
  Future<FeedPost?> fetchPostById({
    required String postId,
    required String ownColoniaId,
    List<String> neighborColoniaIds = const [],
  }) async {
    final visibleColonias = {ownColoniaId, ...neighborColoniaIds};
    for (final post in allPosts) {
      if (post.id == postId && visibleColonias.contains(post.coloniaId)) {
        return post;
      }
    }

    return null;
  }
}

class _FakeNotificationRepository implements NotificationRepository {
  _FakeNotificationRepository(this.items);

  final List<AppNotification> items;

  @override
  Future<List<AppNotification>> fetchNotifications({required String uid}) async {
    return items.where((item) => item.uid == uid).toList();
  }

  @override
  Future<void> markAsRead({required String notificationId}) async {
    for (var index = 0; index < items.length; index++) {
      final item = items[index];
      if (item.id == notificationId) {
        items[index] = AppNotification(
          id: item.id,
          uid: item.uid,
          tipo: item.tipo,
          postId: item.postId,
          coloniaId: item.coloniaId,
          titulo: item.titulo,
          cuerpo: item.cuerpo,
          prioridad: item.prioridad,
          leida: true,
          createdAt: item.createdAt,
          createdAtLabel: item.createdAtLabel,
        );
      }
    }
  }

  @override
  Future<void> markAllAsRead({required String uid}) async {
    for (var index = 0; index < items.length; index++) {
      final item = items[index];
      if (item.uid == uid) {
        items[index] = AppNotification(
          id: item.id,
          uid: item.uid,
          tipo: item.tipo,
          postId: item.postId,
          coloniaId: item.coloniaId,
          titulo: item.titulo,
          cuerpo: item.cuerpo,
          prioridad: item.prioridad,
          leida: true,
          createdAt: item.createdAt,
          createdAtLabel: item.createdAtLabel,
        );
      }
    }
  }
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

class _InMemoryPendingPostQueue implements PendingPostQueue {
  _InMemoryPendingPostQueue({List<PendingPost>? items}) : items = items ?? <PendingPost>[];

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

class _FakeAuthService implements AuthService {
  const _FakeAuthService({this.result});

  final AuthSessionResult? result;

  @override
  Future<AuthSessionResult> signInAnonymously() async {
    return result ??
        const AuthSessionResult(
          isAuthenticated: true,
          provider: AppAuthProvider.local,
          uid: 'guest-uid',
        );
  }

  @override
  Future<AuthSessionResult> signInWithEmailPassword({required String email, required String password}) async {
    return result ??
        const AuthSessionResult(
          isAuthenticated: true,
          provider: AppAuthProvider.local,
          uid: 'login-uid',
        );
  }

  @override
  Future<AuthSessionResult> registerWithEmailPassword({required String email, required String password}) async {
    return result ??
        const AuthSessionResult(
          isAuthenticated: true,
          provider: AppAuthProvider.local,
          uid: 'register-uid',
        );
  }

  @override
  Future<void> signOut() async {}
}

class _HydratingSessionRepository extends InMemorySessionRepository {
  _HydratingSessionRepository(this.hydratedSession);

  final AppSession hydratedSession;

  @override
  Future<AppSession> restoreSessionForUid(String uid) async {
    return hydratedSession;
  }
}

class _InMemoryAdminAuditLogRepository implements AdminAuditLogRepository {
  final List<Map<String, Object?>> entries = <Map<String, Object?>>[];

  @override
  Future<List<AdminAuditLogEntry>> fetchRecentActions({int limit = 10}) async {
    return entries
        .take(limit)
        .map(
          (entry) => AdminAuditLogEntry(
            id: (entry['id'] as String?) ?? '${entry['action']}-${entry['target_uid']}',
            actorUid: entry['actor_uid'] as String? ?? '',
            action: entry['action'] as String? ?? '',
            targetUid: entry['target_uid'] as String? ?? '',
            targetType: entry['target_type'] as String? ?? '',
            summary: entry['summary'] as String? ?? '',
            createdAt: entry['created_at'] as DateTime? ?? DateTime(2026, 5, 30, 12, 0),
          ),
        )
        .toList();
  }

  @override
  Future<void> recordAction({
    required String actorUid,
    required String action,
    required String targetUid,
    required String targetType,
    required String summary,
    Map<String, Object?> details = const {},
  }) async {
    entries.add({
      'actor_uid': actorUid,
      'action': action,
      'target_uid': targetUid,
      'target_type': targetType,
      'summary': summary,
      'details': details,
      'created_at': DateTime(2026, 5, 30, 12, 0),
    });
  }
}

void main() {
  testWidgets('completes onboarding flow before feed', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
        ],
        child: VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Lo que importa esta cerca.'), findsOneWidget);

    await tester.ensureVisible(find.text('Continuar como invitado'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continuar como invitado'));
    await tester.pumpAndSettle();

    expect(find.text('Tu perfil'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).first, 'Carlos');
    await tester.enterText(find.byType(TextFormField).last, 'Ramirez');
    await tester.tap(find.text('Guardar y seguir'));
    await tester.pumpAndSettle();

    expect(find.text('Tu colonia'), findsOneWidget);

    await tester.tap(find.text('Bo. El Centro'));
    await tester.pumpAndSettle();

    expect(find.text('VecinoHN'), findsOneWidget);
    expect(find.text('Bo. El Centro, Trojes'), findsOneWidget);
    expect(find.textContaining('Bienvenido, Carlos Ramirez'), findsOneWidget);
  });

  testWidgets('signs in with email and recognizes superadmin role', (WidgetTester tester) async {
    final sessionRepository = _HydratingSessionRepository(
      const AppSession(
        isAuthenticated: true,
        authUid: 'admin-uid',
        nombre: 'Admin',
        apellido: 'Principal',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    final profileRepository = InMemoryProfileRepository({
      'admin-uid': const UserProfile(
        uid: 'admin-uid',
        nombre: 'Admin',
        apellido: 'Principal',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
        rol: 'admin',
      ),
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authServiceProvider.overrideWithValue(
            const _FakeAuthService(
              result: AuthSessionResult(
                isAuthenticated: true,
                provider: AppAuthProvider.local,
                uid: 'admin-uid',
              ),
            ),
          ),
          sessionRepositoryProvider.overrideWithValue(sessionRepository),
          profileRepositoryProvider.overrideWithValue(profileRepository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextFormField, 'Correo'), 'admin@vecinohn.hn');
    await tester.enterText(find.widgetWithText(TextFormField, 'Contrasena'), 'secreto123');
    await tester.tap(find.text('Entrar'));
    await tester.pumpAndSettle();

    expect(find.text('VecinoHN'), findsOneWidget);
    expect(find.text('Superadmin'), findsOneWidget);
    expect(find.byTooltip('Panel admin'), findsOneWidget);
  });

  testWidgets('opens admin panel for admin role', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'admin-uid',
        nombre: 'Admin',
        apellido: 'Principal',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          profileRepositoryProvider.overrideWithValue(
            InMemoryProfileRepository({
              'admin-uid': const UserProfile(
                uid: 'admin-uid',
                nombre: 'Admin',
                apellido: 'Principal',
                coloniaId: 'bo_el_centro',
                coloniaNombre: 'Bo. El Centro',
                ciudad: 'Trojes',
                depto: 'El Paraiso',
                rol: 'admin',
                estadoCuenta: 'activa',
                nivelVerificacion: 'telefono',
              ),
            }),
          ),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Panel admin'));
    await tester.pumpAndSettle();

    expect(find.text('Panel admin'), findsOneWidget);
    expect(find.text('Control operativo'), findsOneWidget);
    expect(find.text('admin'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('admin-uid'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('admin-uid'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Abrir cola de moderacion'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('Abrir cola de moderacion'), findsOneWidget);
  });

  testWidgets('approves pending verification request from admin panel', (
    WidgetTester tester,
  ) async {
    final sessionRepository = InMemorySessionRepository();
    await sessionRepository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'admin-uid',
        nombre: 'Admin',
        apellido: 'Principal',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );
    final profileRepository = InMemoryProfileRepository({
      'admin-uid': const UserProfile(
        uid: 'admin-uid',
        nombre: 'Admin',
        apellido: 'Principal',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
        rol: 'admin',
        estadoCuenta: 'activa',
        nivelVerificacion: 'telefono',
      ),
      'vecino-uid': const UserProfile(
        uid: 'vecino-uid',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
        nivelVerificacion: 'recibo_pendiente',
      ),
    });
    final auditRepository = _InMemoryAdminAuditLogRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(sessionRepository),
          profileRepositoryProvider.overrideWithValue(profileRepository),
          adminAuditLogRepositoryProvider.overrideWithValue(auditRepository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Panel admin'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Solicitudes de verificacion'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('Solicitudes de verificacion'), findsOneWidget);
    expect(find.text('Marta Lopez'), findsOneWidget);

    await tester.tap(find.text('Aprobar verificacion'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('Sin solicitudes pendientes'), findsOneWidget);
    expect(find.text('Aprobar verificacion'), findsNothing);

    final updatedProfile = await profileRepository.fetchByUid('vecino-uid');
    expect(updatedProfile?.nivelVerificacion, 'recibo_aprobado');
    expect(auditRepository.entries, hasLength(1));
    expect(auditRepository.entries.single['action'], 'approve_verification');
    expect(auditRepository.entries.single['target_uid'], 'vecino-uid');
  });

  testWidgets('shows recent admin activity in admin panel', (
    WidgetTester tester,
  ) async {
    final sessionRepository = InMemorySessionRepository();
    await sessionRepository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'admin-uid',
        nombre: 'Admin',
        apellido: 'Principal',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );
    final profileRepository = InMemoryProfileRepository({
      'admin-uid': const UserProfile(
        uid: 'admin-uid',
        nombre: 'Admin',
        apellido: 'Principal',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
        rol: 'admin',
        estadoCuenta: 'activa',
      ),
    });
    final auditRepository = _InMemoryAdminAuditLogRepository();
    auditRepository.entries.add({
      'id': 'audit-1',
      'actor_uid': 'admin-uid',
      'action': 'update_account_state',
      'target_uid': 'vecino-uid',
      'target_type': 'user_profile',
      'summary': 'Cambio de estado de cuenta en panel admin.',
      'created_at': DateTime(2026, 5, 30, 12, 0),
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(sessionRepository),
          profileRepositoryProvider.overrideWithValue(profileRepository),
          adminAuditLogRepositoryProvider.overrideWithValue(auditRepository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Panel admin'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Actividad admin reciente'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('Actividad admin reciente'), findsOneWidget);
    expect(find.text('Cambio de estado de cuenta en panel admin.'), findsOneWidget);
    expect(find.text('update_account_state'), findsOneWidget);
    expect(find.text('vecino-uid'), findsOneWidget);
  });

  testWidgets('updates neighbor account state from admin panel', (
    WidgetTester tester,
  ) async {
    final sessionRepository = InMemorySessionRepository();
    await sessionRepository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'admin-uid',
        nombre: 'Admin',
        apellido: 'Principal',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );
    final profileRepository = InMemoryProfileRepository({
      'admin-uid': const UserProfile(
        uid: 'admin-uid',
        nombre: 'Admin',
        apellido: 'Principal',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
        rol: 'admin',
        estadoCuenta: 'activa',
        nivelVerificacion: 'telefono',
      ),
      'vecino-uid': const UserProfile(
        uid: 'vecino-uid',
        nombre: 'Carlos',
        apellido: 'Ramirez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
        rol: 'vecino',
        estadoCuenta: 'activa',
      ),
    });
    final auditRepository = _InMemoryAdminAuditLogRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(sessionRepository),
          profileRepositoryProvider.overrideWithValue(profileRepository),
          adminAuditLogRepositoryProvider.overrideWithValue(auditRepository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Panel admin'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Usuarios operables'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('Usuarios operables'), findsWidgets);

    await tester.scrollUntilVisible(
      find.text('Carlos Ramirez'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    expect(find.text('Carlos Ramirez'), findsOneWidget);
    expect(find.text('Estado actual'), findsOneWidget);
    expect(find.text('activa'), findsWidgets);

    await tester.ensureVisible(find.text('Suspendida'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Suspendida'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    final updatedProfile = await profileRepository.fetchByUid('vecino-uid');
    expect(updatedProfile?.estadoCuenta, 'suspendida');
    expect(find.textContaining('Estado de cuenta actualizado a suspendida'), findsOneWidget);
    expect(auditRepository.entries, hasLength(1));
    expect(auditRepository.entries.single['action'], 'update_account_state');
    expect(auditRepository.entries.single['target_uid'], 'vecino-uid');
  });

  testWidgets('rehydrates persisted session into feed', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_san_rafael',
        coloniaNombre: 'Bo. San Rafael',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('VecinoHN'), findsOneWidget);
    expect(find.text('Bo. San Rafael, Trojes'), findsOneWidget);
    expect(find.textContaining('Bienvenido, Marta Lopez'), findsOneWidget);
  });

  testWidgets('opens create post page from feed', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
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
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Publicar'));
    await tester.pumpAndSettle();

    expect(find.text('Nueva publicacion'), findsOneWidget);
    expect(find.text('Categoria'), findsOneWidget);
    expect(find.text('Titulo'), findsOneWidget);
  });

  testWidgets('limits urgent toggle to alert category in composer', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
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
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(const SeedColoniaRepository()),
          feedRepositoryProvider.overrideWithValue(SeedFeedRepository()),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Publicar'));
    await tester.pumpAndSettle();

    expect(find.textContaining('2 alertas por hora'), findsOneWidget);
    expect(tester.widget<SwitchListTile>(find.byType(SwitchListTile)).onChanged, isNotNull);

    await tester.tap(find.byType(DropdownButtonFormField<PostCategory>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Comunidad').last);
    await tester.pumpAndSettle();

    expect(find.textContaining('2 alertas por hora'), findsNothing);
    expect(find.text('Disponible solo para publicaciones tipo alerta.'), findsOneWidget);
    expect(tester.widget<SwitchListTile>(find.byType(SwitchListTile)).onChanged, isNull);
  });

  testWidgets('restores local post draft when reopening composer', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    final draftRepository = _InMemoryPostDraftRepository();
    await repository.saveSession(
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
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          postDraftRepositoryProvider.overrideWithValue(draftRepository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Publicar'));
    await tester.pumpAndSettle();

    await tester.enterText(find.widgetWithText(TextFormField, 'Titulo'), 'Corte de energia');
    await tester.enterText(find.widgetWithText(TextFormField, 'Que esta pasando?'), 'Se fue la energia en toda la calle principal.');
    await tester.tap(find.text('Marcar como urgente'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Publicar'));
    await tester.pumpAndSettle();

    expect(find.text('Corte de energia'), findsOneWidget);
    expect(find.text('Se fue la energia en toda la calle principal.'), findsOneWidget);
    expect(tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value, isTrue);
  });

  testWidgets('shows clean duplicate report message', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
          reportRepositoryProvider.overrideWithValue(
            const _FailingReportRepository(
              ReportFailure('Ya reportaste esta publicacion.'),
            ),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Reportar').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reportar').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Spam o publicidad engañosa'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Ya reportaste esta publicacion.'), findsOneWidget);
  });

  testWidgets('shows clean low reputation report limit message', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
          reportRepositoryProvider.overrideWithValue(
            const _FailingReportRepository(
              ReportFailure('Tu cuenta tiene reportes limitados por actividad previa.'),
            ),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Reportar').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reportar').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Spam o publicidad engañosa'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Tu cuenta tiene reportes limitados por actividad previa.'), findsOneWidget);
  });

  testWidgets('disables report action in post detail for low reputation users', (
    WidgetTester tester,
  ) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );
    final reportRepository = _SuccessfulReportRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          profileRepositoryProvider.overrideWithValue(
            InMemoryProfileRepository({
              'uid-123': const UserProfile(
                uid: 'uid-123',
                nombre: 'Marta',
                apellido: 'Lopez',
                coloniaId: 'bo_el_centro',
                coloniaNombre: 'Bo. El Centro',
                ciudad: 'Trojes',
                depto: 'El Paraiso',
                reputacionBase: 30,
              ),
            }),
          ),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
          reportRepositoryProvider.overrideWithValue(reportRepository),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Corte de agua manana').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Corte de agua manana').first);
    await tester.pumpAndSettle();

    expect(find.text('Detalle de publicacion'), findsOneWidget);
    expect(find.text('Tu cuenta tiene reportes limitados por actividad previa.'), findsOneWidget);

    final reportButton = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Reportar esta publicacion'),
    );
    expect(reportButton.onPressed, isNull);
    expect(reportRepository.inputs, isEmpty);
  });

  testWidgets('hides reported post from feed immediately after success', (
    WidgetTester tester,
  ) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );
    final reportRepository = _SuccessfulReportRepository();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
          reportRepositoryProvider.overrideWithValue(reportRepository),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Corte de agua manana'), findsOneWidget);

    await tester.ensureVisible(find.text('Corte de agua manana').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Corte de agua manana').first);
    await tester.pumpAndSettle();

    expect(find.text('Detalle de publicacion'), findsOneWidget);

    await tester.tap(find.text('Reportar esta publicacion'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Spam o publicidad engañosa'));
    await tester.pumpAndSettle();

    expect(reportRepository.inputs, hasLength(1));
    expect(reportRepository.inputs.single.postId, '1');
    expect(
      find.text('Reporte enviado. La publicacion saldra del feed mientras se revisa.'),
      findsOneWidget,
    );
    expect(find.text('Corte de agua manana'), findsNothing);
  });

  testWidgets('shows pending review signal in notifications after report success', (
    WidgetTester tester,
  ) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );
    final reportRepository = _SuccessfulReportRepository();
    final reviewTracker = _InMemoryReportReviewTracker();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
          reportRepositoryProvider.overrideWithValue(reportRepository),
          reportReviewTrackerProvider.overrideWithValue(reviewTracker),
          notificationRepositoryProvider.overrideWithValue(
            _FakeNotificationRepository(const []),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Corte de agua manana').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Corte de agua manana').first);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Reportar esta publicacion'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Spam o publicidad engañosa'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Notificaciones'));
    await tester.pumpAndSettle();

    expect(find.text('Contenido en revision'), findsOneWidget);
    expect(find.text('Corte de agua manana'), findsOneWidget);
    expect(find.text('Tu reporte fue enviado. Esta publicacion salio del feed mientras moderacion la revisa.'), findsOneWidget);
    expect(find.text('Entendido'), findsOneWidget);

    await tester.tap(find.text('Entendido'));
    await tester.pumpAndSettle();

    expect(find.text('Contenido en revision'), findsNothing);
    expect(find.text('Corte de agua manana'), findsNothing);
  });

  testWidgets('archives local pending review when moderation resolution arrives', (
    WidgetTester tester,
  ) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );
    final reviewTracker = _InMemoryReportReviewTracker();
    await reviewTracker.recordPendingReview(
      PendingReportReview(
        uid: 'uid-123',
        postId: 'post-1',
        postTitle: 'Publicacion reportada',
        coloniaNombre: 'Bo. El Centro',
        createdAt: DateTime(2026, 5, 26, 10, 0),
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          notificationRepositoryProvider.overrideWithValue(
            _FakeNotificationRepository([
              AppNotification(
                id: 'notif-1',
                uid: 'uid-123',
                tipo: 'moderacion_resuelta',
                postId: 'post-1',
                coloniaId: 'bo_el_centro',
                titulo: 'Tu publicacion fue revisada',
                cuerpo: 'Moderacion resolvio el caso asociado a tu reporte.',
                prioridad: 'normal',
                leida: false,
                createdAt: DateTime(2026, 5, 26, 10, 5),
                createdAtLabel: 'Ahora',
              ),
            ]),
          ),
          reportReviewTrackerProvider.overrideWithValue(reviewTracker),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Notificaciones'));
    await tester.pumpAndSettle();

    expect(find.text('Contenido en revision'), findsNothing);
    expect(find.text('Publicacion reportada'), findsNothing);
    expect(find.text('Tu publicacion fue revisada'), findsOneWidget);
    expect(
      await reviewTracker.listPendingReviews(uid: 'uid-123'),
      isEmpty,
    );
  });

  testWidgets('shows real daily summary content in feed', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
          dailySummaryRepositoryProvider.overrideWithValue(
            const _FakeDailySummaryRepository(
              DailySummary(
                id: 'bo_el_centro',
                coloniaId: 'bo_el_centro',
                fecha: '2026-05-24',
                resumenTexto: 'Corte de agua y robo reportado dominan el resumen local.',
                topPostIds: ['1', '2'],
              ),
            ),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Resumen del dia'), findsOneWidget);
    expect(find.text('Corte de agua y robo reportado dominan el resumen local.'), findsOneWidget);
    expect(find.text('• Corte de agua manana'), findsOneWidget);
  });

  testWidgets('shows unread notifications badge in feed', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
          dailySummaryRepositoryProvider.overrideWithValue(
            const _FakeDailySummaryRepository(null),
          ),
          notificationRepositoryProvider.overrideWithValue(
            _FakeNotificationRepository([
              AppNotification(
                id: 'notif-1',
                uid: 'uid-123',
                tipo: 'moderacion_resuelta',
                postId: 'post-1',
                coloniaId: 'bo_el_centro',
                titulo: 'Tu publicacion fue ocultada',
                cuerpo: 'Moderacion oculto una publicacion.',
                prioridad: 'alta',
                leida: false,
                createdAt: DateTime(2026, 5, 24, 12, 0),
                createdAtLabel: 'Ahora',
              ),
            ]),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('opens notifications page from feed', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
          dailySummaryRepositoryProvider.overrideWithValue(
            const _FakeDailySummaryRepository(null),
          ),
          notificationRepositoryProvider.overrideWithValue(
            _FakeNotificationRepository([
              AppNotification(
                id: 'notif-1',
                uid: 'uid-123',
                tipo: 'moderacion_resuelta',
                postId: 'post-1',
                coloniaId: 'bo_el_centro',
                titulo: 'Tu publicacion sigue visible',
                cuerpo: 'Moderacion reviso tu publicacion y la mantuvo visible.',
                prioridad: 'normal',
                leida: false,
                createdAt: DateTime(2026, 5, 24, 12, 0),
                createdAtLabel: 'Ahora',
              ),
            ]),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Notificaciones'));
    await tester.pumpAndSettle();

    expect(find.text('Notificaciones'), findsOneWidget);
    expect(find.text('Tu publicacion sigue visible'), findsOneWidget);
  });

  testWidgets('refreshes notifications and clears feed badge after mark all read', (
    WidgetTester tester,
  ) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );
    final notificationRepository = _FakeNotificationRepository([
      AppNotification(
        id: 'notif-1',
        uid: 'uid-123',
        tipo: 'moderacion_resuelta',
        postId: 'post-1',
        coloniaId: 'bo_el_centro',
        titulo: 'Tu publicacion sigue visible',
        cuerpo: 'Moderacion reviso tu publicacion y la mantuvo visible.',
        prioridad: 'normal',
        leida: false,
        createdAt: DateTime(2026, 5, 24, 12, 0),
        createdAtLabel: 'Ahora',
      ),
    ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
          dailySummaryRepositoryProvider.overrideWithValue(
            const _FakeDailySummaryRepository(null),
          ),
          notificationRepositoryProvider.overrideWithValue(notificationRepository),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);

    await tester.tap(find.byTooltip('Notificaciones'));
    await tester.pumpAndSettle();

    expect(find.text('Notificaciones'), findsOneWidget);
    expect(find.text('Tu publicacion sigue visible'), findsOneWidget);

    await tester.tap(find.text('Marcar leidas'));
    await tester.pumpAndSettle();

    expect(notificationRepository.items.first.leida, isTrue);
    expect(find.text('Sin leer'), findsNothing);

    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('1'), findsNothing);
  });

  testWidgets('opens kept visible moderation resolution in focused feed from notifications', (
    WidgetTester tester,
  ) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            _PagedFeedRepository([
              FeedPost(
                id: 'post-1',
                coloniaId: 'bo_el_centro',
                coloniaNombre: 'Bo. El Centro',
                tipo: FeedPostType.comunidad,
                titulo: 'Post revisado',
                descripcion: 'Moderacion mantuvo visible esta publicacion.',
                autor: 'Marta Lopez',
                urgente: false,
                createdAt: DateTime(2026, 5, 24, 8, 0),
                createdAtLabel: 'Ahora',
              ),
            ]),
          ),
          dailySummaryRepositoryProvider.overrideWithValue(
            const _FakeDailySummaryRepository(null),
          ),
          notificationRepositoryProvider.overrideWithValue(
            _FakeNotificationRepository([
              AppNotification(
                id: 'notif-1',
                uid: 'uid-123',
                tipo: 'moderacion_resuelta',
                postId: 'post-1',
                coloniaId: 'bo_el_centro',
                titulo: 'Tu publicacion sigue visible',
                cuerpo: 'Moderacion reviso "Post revisado" y decidio mantenerla visible.',
                prioridad: 'normal',
                leida: false,
                createdAt: DateTime(2026, 5, 24, 12, 0),
                createdAtLabel: 'Ahora',
              ),
            ]),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Notificaciones'));
    await tester.pumpAndSettle();

    expect(find.text('Visible tras revision'), findsOneWidget);
    expect(find.text('Ver decision en feed'), findsOneWidget);

    await tester.tap(find.text('Ver decision en feed'));
    await tester.pumpAndSettle();

    expect(find.text('Resultado de moderacion activo'), findsOneWidget);
    expect(
      find.text('Se resalto la publicacion revisada por moderacion: Post revisado'),
      findsOneWidget,
    );
    expect(find.text('Post revisado por moderacion'), findsOneWidget);
  });

  testWidgets('shows hidden moderation resolution without feed action', (
    WidgetTester tester,
  ) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );
    final notificationRepository = _FakeNotificationRepository([
      AppNotification(
        id: 'notif-1',
        uid: 'uid-123',
        tipo: 'moderacion_resuelta',
        postId: 'post-1',
        coloniaId: 'bo_el_centro',
        titulo: 'Tu publicacion fue ocultada',
        cuerpo: 'Moderacion oculto "Post retirado" despues de revisar un reporte.',
        prioridad: 'alta',
        leida: false,
        createdAt: DateTime(2026, 5, 24, 12, 0),
        createdAtLabel: 'Ahora',
      ),
    ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
          dailySummaryRepositoryProvider.overrideWithValue(
            const _FakeDailySummaryRepository(null),
          ),
          notificationRepositoryProvider.overrideWithValue(notificationRepository),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Notificaciones'));
    await tester.pumpAndSettle();

    expect(find.text('Ocultada del feed'), findsOneWidget);
    expect(find.text('Ver decision en feed'), findsNothing);
    expect(find.text('Marcar decision leida'), findsOneWidget);

    await tester.tap(find.text('Marcar decision leida'));
    await tester.pumpAndSettle();

    expect(notificationRepository.items.first.leida, isTrue);
    expect(find.text('Sin leer'), findsNothing);
  });

  testWidgets('opens verification page from feed', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          profileRepositoryProvider.overrideWithValue(
            InMemoryProfileRepository({
              'uid-123': const UserProfile(
                uid: 'uid-123',
                nombre: 'Marta',
                apellido: 'Lopez',
                coloniaId: 'bo_el_centro',
                coloniaNombre: 'Bo. El Centro',
                ciudad: 'Trojes',
                depto: 'El Paraiso',
                nivelVerificacion: 'telefono',
              ),
            }),
          ),
          coloniaRepositoryProvider.overrideWithValue(const SeedColoniaRepository()),
          feedRepositoryProvider.overrideWithValue(SeedFeedRepository()),
          dailySummaryRepositoryProvider.overrideWithValue(const _FakeDailySummaryRepository(null)),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Verificacion'), findsOneWidget);
    await tester.tap(find.text('Verificacion'));
    await tester.pumpAndSettle();

    expect(find.text('Estado actual'), findsOneWidget);
    expect(find.text('Solicitud basica'), findsOneWidget);
  });

  testWidgets('opens pending queue page from feed banner', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    final queue = _InMemoryPendingPostQueue(
      items: [
        PendingPost(
          localId: 'pending-1',
          queuedAt: DateTime(2026, 5, 26, 10),
          input: const CreatePostInput(
            uid: 'uid-123',
            coloniaId: 'bo_el_centro',
            coloniaNombre: 'Bo. El Centro',
            autor: 'Marta Lopez',
            titulo: 'Post pendiente desde feed',
            texto: 'Se quedo sin conexion',
            tipo: PostCategory.comunidad,
            urgente: false,
          ),
        ),
      ],
    );
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(const SeedColoniaRepository()),
          feedRepositoryProvider.overrideWithValue(SeedFeedRepository()),
          dailySummaryRepositoryProvider.overrideWithValue(const _FakeDailySummaryRepository(null)),
          pendingPostQueueProvider.overrideWithValue(queue),
          postRepositoryProvider.overrideWithValue(const _FakePostRepository()),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Cola de envio'), findsOneWidget);
    await tester.tap(find.text('Abrir cola'));
    await tester.pumpAndSettle();

    expect(find.text('Cola de envio'), findsWidgets);
    expect(find.text('Post pendiente desde feed'), findsOneWidget);
  });

  testWidgets('loads more feed posts when requested', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    final posts = List.generate(
      21,
      (index) => FeedPost(
        id: 'post-$index',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        tipo: FeedPostType.alerta,
        titulo: 'Post $index',
        descripcion: 'Descripcion $index',
        autor: 'Autor $index',
        urgente: index == 0,
        createdAt: DateTime(2026, 5, 24, 12, 0).subtract(Duration(minutes: index)),
        createdAtLabel: 'Hace $index min',
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            _PagedFeedRepository(posts),
          ),
          dailySummaryRepositoryProvider.overrideWithValue(
            const _FakeDailySummaryRepository(null),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Post 20'), findsNothing);
    expect(find.text('Cargar mas'), findsOneWidget);

    await tester.ensureVisible(find.text('Cargar mas'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cargar mas'));
    await tester.pump();
    await tester.pumpAndSettle();

    expect(find.text('Post 20'), findsOneWidget);
  });

  testWidgets('shows own colonia posts before vecinas autorizadas', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    final posts = [
      FeedPost(
        id: 'own-1',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        tipo: FeedPostType.alerta,
        titulo: 'Propio primero',
        descripcion: 'Post de la colonia propia',
        autor: 'Autor 1',
        urgente: true,
        createdAt: DateTime(2026, 5, 24, 11, 0),
        createdAtLabel: 'Hace 1 h',
      ),
      FeedPost(
        id: 'neighbor-1',
        coloniaId: 'bo_san_rafael',
        coloniaNombre: 'Bo. San Rafael',
        tipo: FeedPostType.comunidad,
        titulo: 'Vecina despues',
        descripcion: 'Post de colonia vecina',
        autor: 'Autor 2',
        urgente: false,
        createdAt: DateTime(2026, 5, 24, 11, 30),
        createdAtLabel: 'Hace 30 min',
      ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            _PagedFeedRepository(posts),
          ),
          dailySummaryRepositoryProvider.overrideWithValue(
            const _FakeDailySummaryRepository(null),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    final ownFinder = find.text('Propio primero');
    final neighborFinder = find.text('Vecina despues');

    expect(ownFinder, findsOneWidget);
    expect(neighborFinder, findsOneWidget);
    expect(tester.getTopLeft(ownFinder).dy, lessThan(tester.getTopLeft(neighborFinder).dy));
  });

  testWidgets('shows alertas recientes section before regular posts', (WidgetTester tester) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    final posts = [
      FeedPost(
        id: 'alerta-2',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        tipo: FeedPostType.alerta,
        titulo: 'Alerta preventiva',
        descripcion: 'Ruido sospechoso reportado por vecinos.',
        autor: 'Autor 0',
        urgente: false,
        createdAt: DateTime(2026, 5, 24, 11, 50),
        createdAtLabel: 'Hace 10 min',
      ),
      FeedPost(
        id: 'alerta-1',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        tipo: FeedPostType.alerta,
        titulo: 'Alerta de agua',
        descripcion: 'Fuga fuerte en la calle principal.',
        autor: 'Autor 1',
        urgente: true,
        createdAt: DateTime(2026, 5, 24, 11, 45),
        createdAtLabel: 'Hace 15 min',
      ),
      FeedPost(
        id: 'comunidad-1',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        tipo: FeedPostType.comunidad,
        titulo: 'Reunion vecinal',
        descripcion: 'Habra reunion en la cancha a las 6.',
        autor: 'Autor 2',
        urgente: false,
        createdAt: DateTime(2026, 5, 24, 11, 30),
        createdAtLabel: 'Hace 30 min',
      ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            _PagedFeedRepository(posts),
          ),
          dailySummaryRepositoryProvider.overrideWithValue(
            const _FakeDailySummaryRepository(null),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Alertas recientes'), findsOneWidget);
    expect(find.text('1 alerta urgente aparece primero para consulta rapida.'), findsOneWidget);
    expect(find.text('Publicaciones recientes'), findsOneWidget);
    expect(find.text('Alerta de agua'), findsOneWidget);
    expect(find.text('Alerta preventiva'), findsOneWidget);
    expect(find.text('Reunion vecinal'), findsOneWidget);
    expect(find.text('Atencion inmediata en tu zona'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Alerta de agua')).dy,
      lessThan(tester.getTopLeft(find.text('Alerta preventiva')).dy),
    );
    expect(
      tester.getTopLeft(find.text('Alerta preventiva')).dy,
      lessThan(tester.getTopLeft(find.text('Reunion vecinal')).dy),
    );
  });

  testWidgets('shows urgent alert banner and opens notifications from feed CTA', (
    WidgetTester tester,
  ) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    final posts = [
      FeedPost(
        id: 'alerta-1',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        tipo: FeedPostType.alerta,
        titulo: 'Incendio cercano',
        descripcion: 'Vecinos reportan humo en la salida principal.',
        autor: 'Autor 1',
        urgente: true,
        createdAt: DateTime(2026, 5, 24, 11, 45),
        createdAtLabel: 'Hace 15 min',
      ),
    ];
    final notificationRepository = _FakeNotificationRepository([
      AppNotification(
        id: 'notif-1',
        uid: 'uid-123',
        tipo: 'alerta_critica_confirmada',
        postId: 'alerta-1',
        coloniaId: 'bo_el_centro',
        titulo: 'Confirma la alerta de incendio',
        cuerpo: 'Hay una actualizacion importante sobre la alerta cercana.',
        prioridad: 'alta',
        leida: false,
        createdAt: DateTime(2026, 5, 24, 12, 0),
        createdAtLabel: 'Ahora',
      ),
      AppNotification(
        id: 'notif-2',
        uid: 'uid-123',
        tipo: 'alerta_critica_actualizacion',
        postId: 'alerta-1',
        coloniaId: 'bo_el_centro',
        titulo: 'Actualizacion de la alerta de incendio',
        cuerpo: 'Bomberos van en camino y la calle principal sigue cerrada.',
        prioridad: 'alta',
        leida: false,
        createdAt: DateTime(2026, 5, 24, 12, 5),
        createdAtLabel: 'Hace 5 min',
      ),
      AppNotification(
        id: 'notif-3',
        uid: 'uid-123',
        tipo: 'alerta_critica_cierre',
        postId: 'alerta-1',
        coloniaId: 'bo_el_centro',
        titulo: 'Cierre de la alerta de incendio',
        cuerpo: 'La emergencia fue controlada y la via ya esta habilitada.',
        prioridad: 'alta',
        leida: false,
        createdAt: DateTime(2026, 5, 24, 12, 10),
        createdAtLabel: 'Hace 10 min',
      ),
    ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            _PagedFeedRepository(posts),
          ),
          dailySummaryRepositoryProvider.overrideWithValue(
            const _FakeDailySummaryRepository(null),
          ),
          notificationRepositoryProvider.overrideWithValue(
            notificationRepository,
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Centro rapido de alertas'), findsOneWidget);
    expect(find.text('Abrir bandeja'), findsOneWidget);

    await tester.ensureVisible(find.text('Abrir bandeja'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Abrir bandeja'));
    await tester.pumpAndSettle();

    expect(find.text('Notificaciones'), findsOneWidget);
    expect(find.text('Alertas criticas'), findsOneWidget);
    expect(find.text('Confirma la alerta de incendio'), findsOneWidget);
    expect(find.text('Actualizacion de la alerta de incendio'), findsOneWidget);
    expect(find.text('Ir al feed'), findsOneWidget);
    expect(find.text('Marcar revisadas'), findsOneWidget);
    expect(find.text('Seguir alerta en feed'), findsOneWidget);
    expect(find.text('Ver actualizacion en feed'), findsOneWidget);
    expect(find.text('Marcar confirmacion revisada'), findsOneWidget);

    await tester.tap(find.text('Seguir alerta en feed'));
    await tester.pumpAndSettle();

    expect(find.text('Seguimiento de alerta activo'), findsOneWidget);
    expect(find.text('Se resalto la publicacion relacionada: Incendio cercano'), findsOneWidget);
    expect(find.text('Post relacionado con esta alerta'), findsOneWidget);

    await tester.tap(find.text('Incendio cercano').first);
    await tester.pumpAndSettle();

    expect(find.text('Detalle de publicacion'), findsOneWidget);
    expect(find.text('Autor: Autor 1'), findsOneWidget);
    expect(find.text('Colonia: Bo. El Centro'), findsOneWidget);
    expect(find.text('Reportar esta publicacion'), findsOneWidget);

    await tester.tap(find.text('Cerrar'));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Notificaciones'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Marcar confirmacion revisada'));
    await tester.pumpAndSettle();

    expect(find.text('Marcar confirmacion revisada'), findsNothing);
    expect(notificationRepository.items.where((item) => item.leida), hasLength(1));
    expect(notificationRepository.items.firstWhere((item) => item.id == 'notif-1').leida, isTrue);

    await tester.tap(find.text('Marcar revisadas'));
    await tester.pumpAndSettle();

    expect(notificationRepository.items.where((item) => item.leida), hasLength(3));
    expect(find.text('Sin leer'), findsNothing);

    await tester.scrollUntilVisible(
      find.text('Confirmada'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(find.text('Cierre de la alerta de incendio'), findsOneWidget);
    expect(find.text('Alerta critica'), findsNWidgets(3));
    expect(find.text('Alta prioridad'), findsNWidgets(3));
    expect(find.text('Confirmada'), findsOneWidget);
    expect(find.text('Actualizacion'), findsOneWidget);
    expect(find.text('Cierre'), findsOneWidget);
    expect(find.text('Ver cierre en feed'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Ir al feed'),
      -200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ir al feed'));
    await tester.pumpAndSettle();

    expect(find.text('VecinoHN'), findsOneWidget);
    expect(find.text('Centro rapido de alertas'), findsOneWidget);
  });

  testWidgets('resolves focused post even when it is outside the first feed page', (
    WidgetTester tester,
  ) async {
    final repository = InMemorySessionRepository();
    await repository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'uid-123',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    final posts = [
      FeedPost(
        id: 'visible-1',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        tipo: FeedPostType.comunidad,
        titulo: 'Publicacion visible',
        descripcion: 'Esta llega en la primera pagina.',
        autor: 'Autor 1',
        urgente: false,
        createdAt: DateTime(2026, 5, 24, 12, 0),
        createdAtLabel: 'Ahora',
      ),
      FeedPost(
        id: 'focus-1',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        tipo: FeedPostType.alerta,
        titulo: 'Post fuera de pagina',
        descripcion: 'Solo debe aparecer cuando se resuelve por postId.',
        autor: 'Autor 2',
        urgente: true,
        createdAt: DateTime(2026, 5, 24, 11, 50),
        createdAtLabel: 'Hace 10 min',
      ),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          coloniaRepositoryProvider.overrideWithValue(const SeedColoniaRepository()),
          feedRepositoryProvider.overrideWithValue(
            _PartialFeedRepository(
              firstPageItems: [posts.first],
              allPosts: posts,
            ),
          ),
        ],
        child: const MaterialApp(
          home: FeedHomePage(focusedPostId: 'focus-1'),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Seguimiento de alerta activo'), findsOneWidget);
    expect(find.text('Se resalto la publicacion relacionada: Post fuera de pagina'), findsOneWidget);
    expect(find.text('Post relacionado con esta alerta'), findsOneWidget);
  });

  testWidgets('blocks post creation from limited account', (WidgetTester tester) async {
    final sessionRepository = InMemorySessionRepository();
    await sessionRepository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'limitado-uid',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    final profileRepository = InMemoryProfileRepository({
      'limitado-uid': const UserProfile(
        uid: 'limitado-uid',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
        estadoCuenta: 'limitada',
      ),
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(sessionRepository),
          profileRepositoryProvider.overrideWithValue(profileRepository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
          dailySummaryRepositoryProvider.overrideWithValue(
            const _FakeDailySummaryRepository(null),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Publicar'));
    await tester.pumpAndSettle();

    expect(find.text('Tu cuenta esta limitada. No puedes publicar por ahora.'), findsOneWidget);
    expect(find.text('Nueva publicacion'), findsNothing);
  });

  testWidgets('blocks report action from suspended account', (WidgetTester tester) async {
    final sessionRepository = InMemorySessionRepository();
    await sessionRepository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'suspendido-uid',
        nombre: 'Carlos',
        apellido: 'Ramirez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    final profileRepository = InMemoryProfileRepository({
      'suspendido-uid': const UserProfile(
        uid: 'suspendido-uid',
        nombre: 'Carlos',
        apellido: 'Ramirez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
        estadoCuenta: 'suspendida',
      ),
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(sessionRepository),
          profileRepositoryProvider.overrideWithValue(profileRepository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
          dailySummaryRepositoryProvider.overrideWithValue(
            const _FakeDailySummaryRepository(null),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Reportar').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reportar').first);
    await tester.pumpAndSettle();

    expect(find.text('Tu cuenta esta suspendida. No puedes interactuar por ahora.'), findsOneWidget);
  });

  testWidgets('keeps post detail open when suspended account tries to report', (
    WidgetTester tester,
  ) async {
    final sessionRepository = InMemorySessionRepository();
    await sessionRepository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'suspendido-uid',
        nombre: 'Carlos',
        apellido: 'Ramirez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    final profileRepository = InMemoryProfileRepository({
      'suspendido-uid': const UserProfile(
        uid: 'suspendido-uid',
        nombre: 'Carlos',
        apellido: 'Ramirez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
        estadoCuenta: 'suspendida',
      ),
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(sessionRepository),
          profileRepositoryProvider.overrideWithValue(profileRepository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
          dailySummaryRepositoryProvider.overrideWithValue(
            const _FakeDailySummaryRepository(null),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Corte de agua manana').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Corte de agua manana').first);
    await tester.pumpAndSettle();

    expect(find.text('Detalle de publicacion'), findsOneWidget);

    await tester.tap(find.text('Reportar esta publicacion'));
    await tester.pumpAndSettle();

    expect(find.text('Tu cuenta esta suspendida. No puedes interactuar por ahora.'), findsOneWidget);
    expect(find.text('Detalle de publicacion'), findsOneWidget);
    expect(find.text('Reportar publicacion'), findsNothing);
  });

  testWidgets('shows moderation access for moderador role', (WidgetTester tester) async {
    final sessionRepository = InMemorySessionRepository();
    await sessionRepository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'moderador-uid',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    final profileRepository = InMemoryProfileRepository({
      'moderador-uid': const UserProfile(
        uid: 'moderador-uid',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
        rol: 'moderador',
      ),
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(sessionRepository),
          profileRepositoryProvider.overrideWithValue(profileRepository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.gavel_outlined), findsOneWidget);
  });

  testWidgets('shows enriched moderation case and resolves it from queue', (
    WidgetTester tester,
  ) async {
    final sessionRepository = InMemorySessionRepository();
    await sessionRepository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'moderador-uid',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    final profileRepository = InMemoryProfileRepository({
      'moderador-uid': const UserProfile(
        uid: 'moderador-uid',
        nombre: 'Marta',
        apellido: 'Lopez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
        rol: 'moderador',
      ),
    });
    final moderationFeedPosts = [
      FeedPost(
        id: 'post-1',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        tipo: FeedPostType.comunidad,
        titulo: 'Publicacion conflictiva',
        descripcion: 'Vecinos reportan mensajes ofensivos en la publicacion original.',
        autor: 'Carlos Ramirez',
        urgente: false,
        createdAt: DateTime(2026, 5, 26, 9, 55),
        createdAtLabel: 'Hace 5 min',
      ),
    ];
    final queueRepository = _FakeModerationQueueRepository([
      const ModerationQueueItem(
        id: 'queue-1',
        postId: 'post-1',
        uid: 'autor-uid',
        postTitulo: 'Publicacion conflictiva',
        postResumen: 'Vecinos reportan mensajes ofensivos en la publicacion original.',
        postAutor: 'Carlos Ramirez',
        coloniaNombre: 'Bo. El Centro',
        motivoSistema: 'lenguajeOfensivo',
        severidad: 'media',
        estado: 'pending_review',
        createdAtLabel: 'Hace 5 min',
        reportId: 'report-1',
        reportCount: 2,
        lastReporterUid: 'reporter-2',
      ),
    ]);
    final moderationRepository = _FakeModerationRepository(queueRepository);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(sessionRepository),
          profileRepositoryProvider.overrideWithValue(profileRepository),
          coloniaRepositoryProvider.overrideWithValue(const SeedColoniaRepository()),
          feedRepositoryProvider.overrideWithValue(_PagedFeedRepository(moderationFeedPosts)),
          moderationQueueRepositoryProvider.overrideWithValue(queueRepository),
          moderationRepositoryProvider.overrideWithValue(moderationRepository),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Cola de moderacion'));
    await tester.pumpAndSettle();

    expect(find.text('Publicacion conflictiva'), findsOneWidget);
    expect(find.text('2 reportes acumulados'), findsOneWidget);
    expect(find.text('Lenguaje ofensivo'), findsOneWidget);
    expect(find.text('Autor de la publicacion: Carlos Ramirez'), findsOneWidget);
    expect(find.text('Colonia: Bo. El Centro'), findsOneWidget);

    await tester.tap(find.text('Abrir post en feed'));
    await tester.pumpAndSettle();

    expect(find.text('Revision de moderacion activa'), findsOneWidget);
    expect(find.text('Se resalto la publicacion a revisar: Publicacion conflictiva'), findsOneWidget);
    await tester.ensureVisible(find.text('Post en revision de moderacion'));
    await tester.pumpAndSettle();
    expect(find.text('Post en revision de moderacion'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Ver detalle del caso'));
    await tester.pumpAndSettle();

    expect(find.text('Impacto de la decision'), findsOneWidget);
    expect(find.text('Reporte origen: report-1'), findsOneWidget);

    await tester.ensureVisible(find.text('Ocultar del feed'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Ocultar del feed'));
    await tester.pumpAndSettle();

    expect(moderationRepository.calls, hasLength(1));
    expect(moderationRepository.calls.single.queueId, 'queue-1');
    expect(moderationRepository.calls.single.decision, ModerationDecision.hidePost);
    expect(find.text('Post ocultado y caso resuelto.'), findsOneWidget);
    expect(find.text('Caso resuelto: Oculto.'), findsOneWidget);
  });

  testWidgets('hides moderation access for vecino role', (WidgetTester tester) async {
    final sessionRepository = InMemorySessionRepository();
    await sessionRepository.saveSession(
      const AppSession(
        isAuthenticated: true,
        authUid: 'vecino-uid',
        nombre: 'Carlos',
        apellido: 'Ramirez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
      ),
    );

    final profileRepository = InMemoryProfileRepository({
      'vecino-uid': const UserProfile(
        uid: 'vecino-uid',
        nombre: 'Carlos',
        apellido: 'Ramirez',
        coloniaId: 'bo_el_centro',
        coloniaNombre: 'Bo. El Centro',
        ciudad: 'Trojes',
        depto: 'El Paraiso',
        rol: 'vecino',
      ),
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(sessionRepository),
          profileRepositoryProvider.overrideWithValue(profileRepository),
          coloniaRepositoryProvider.overrideWithValue(
            const SeedColoniaRepository(),
          ),
          feedRepositoryProvider.overrideWithValue(
            SeedFeedRepository(),
          ),
        ],
        child: const VecinoHNApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.gavel_outlined), findsNothing);
  });
}
