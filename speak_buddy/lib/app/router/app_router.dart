import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/home/home_screen.dart';
import '../../features/practice/practice_screen.dart';
import '../../features/practice/conversation_screen.dart';
import '../../features/roleplay/roleplay_screen.dart';
import '../../features/progress/progress_screen.dart';
import '../../features/vocabulary/vocabulary_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/feedback/summary_screen.dart';
import '../../shared/widgets/bottom_nav_bar.dart';

/// App route paths.
class AppRoutes {
  static const home = '/';
  static const practice = '/practice';
  static const conversation = '/conversation';
  static const roleplay = '/roleplay';
  static const progress = '/progress';
  static const vocabulary = '/vocabulary';
  static const profile = '/profile';
  static const summary = '/summary';
}

/// Shell with bottom navigation for the 5 main tabs.
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: AppRoutes.home,
  routes: [
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => AppShell(child: child),
      routes: [
        GoRoute(
          path: AppRoutes.home,
          pageBuilder: (context, state) => const NoTransitionPage(
            child: HomeScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.practice,
          pageBuilder: (context, state) => const NoTransitionPage(
            child: PracticeScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.progress,
          pageBuilder: (context, state) => const NoTransitionPage(
            child: ProgressScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.vocabulary,
          pageBuilder: (context, state) => const NoTransitionPage(
            child: VocabularyScreen(),
          ),
        ),
        GoRoute(
          path: AppRoutes.profile,
          pageBuilder: (context, state) => const NoTransitionPage(
            child: ProfileScreen(),
          ),
        ),
      ],
    ),
    // Full-screen routes (outside the shell / no bottom nav)
    GoRoute(
      path: AppRoutes.conversation,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) {
        final scenarioId = state.uri.queryParameters['scenarioId'];
        return ConversationScreen(scenarioId: scenarioId);
      },
    ),
    GoRoute(
      path: AppRoutes.roleplay,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const RoleplayScreen(),
    ),
    GoRoute(
      path: AppRoutes.summary,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (context, state) => const SummaryScreen(),
    ),
  ],
);

/// App shell with bottom navigation and animated child.
class AppShell extends StatelessWidget {
  final Widget child;
  const AppShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: const AppBottomNavBar(),
    );
  }
}
