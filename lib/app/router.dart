import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:vecino_hn/features/admin/presentation/admin_dashboard_page.dart';
import 'package:vecino_hn/features/auth/application/session_controller.dart';
import 'package:vecino_hn/features/auth/presentation/welcome_page.dart';
import 'package:vecino_hn/features/feed/presentation/feed_home_page.dart';
import 'package:vecino_hn/features/moderation/presentation/moderation_queue_page.dart';
import 'package:vecino_hn/features/notifications/presentation/notifications_page.dart';
import 'package:vecino_hn/features/posts/presentation/create_post_page.dart';
import 'package:vecino_hn/features/posts/presentation/pending_posts_page.dart';
import 'package:vecino_hn/features/verification/presentation/verification_page.dart';
import 'package:vecino_hn/features/profile/presentation/colonia_setup_page.dart';
import 'package:vecino_hn/features/profile/presentation/profile_setup_page.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final sessionAsync = ref.watch(sessionControllerProvider);

  return GoRouter(
    initialLocation: '/welcome',
    redirect: (context, state) {
      if (sessionAsync.isLoading) {
        return state.matchedLocation == '/welcome' ? null : '/welcome';
      }

      if (sessionAsync.hasError) {
        return '/welcome';
      }

      final session = sessionAsync.value ?? const AppSession();
      final location = state.matchedLocation;
      final target = switch (session.stage) {
        SessionStage.welcome => '/welcome',
        SessionStage.profile => '/profile/setup',
        SessionStage.colonia => '/profile/colonia',
        SessionStage.ready => '/feed',
      };

      if (session.stage == SessionStage.ready &&
          (location == '/feed' ||
              location == '/posts/new' ||
              location == '/posts/pending' ||
              location == '/verification' ||
              location == '/moderation' ||
              location == '/notifications' ||
              location == '/admin')) {
        return null;
      }

      if (location == target) {
        return null;
      }

      return target;
    },
    routes: [
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomePage(),
      ),
      GoRoute(
        path: '/profile/setup',
        builder: (context, state) => const ProfileSetupPage(),
      ),
      GoRoute(
        path: '/profile/colonia',
        builder: (context, state) => const ColoniaSetupPage(),
      ),
      GoRoute(
        path: '/feed',
        builder: (context, state) => FeedHomePage(
          focusedPostId: state.uri.queryParameters['postId'],
          focusSource: parseFeedFocusSource(state.uri.queryParameters['focusSource']),
        ),
      ),
      GoRoute(
        path: '/posts/new',
        builder: (context, state) => const CreatePostPage(),
      ),
      GoRoute(
        path: '/posts/pending',
        builder: (context, state) => const PendingPostsPage(),
      ),
      GoRoute(
        path: '/verification',
        builder: (context, state) => const VerificationPage(),
      ),
      GoRoute(
        path: '/moderation',
        builder: (context, state) => const ModerationQueuePage(),
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsPage(),
      ),
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminDashboardPage(),
      ),
    ],
  );
});
