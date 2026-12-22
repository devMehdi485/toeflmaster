import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'domain/models.dart';
import 'features/coach/coach_screen.dart';
import 'features/coach/feedback_screen.dart';
import 'features/courses/courses_screen.dart';
import 'features/diagnostic/diagnostic_flow_screen.dart';
import 'features/diagnostic/diagnostic_plan.dart';
import 'features/diagnostic/diagnostic_results_screen.dart';
import 'features/diagnostic/welcome_screen.dart';
import 'features/home/home_screen.dart';
import 'features/notifications/notifications_screen.dart';
import 'features/practice/practice_hub_screen.dart';
import 'features/section/section_flow_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/stats/stats_screen.dart';
import 'features/tasks/task_screens.dart';
import 'state/providers.dart';
import 'ui/labels.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final onboarded = ValueNotifier<bool>(
    ref.read(settingsProvider).onboardingDone,
  );
  ref.listen(
    settingsProvider.select((s) => s.onboardingDone),
    (_, v) => onboarded.value = v,
  );
  ref.onDispose(onboarded.dispose);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: onboarded,
    redirect: (context, state) {
      final atWelcome = state.matchedLocation == '/welcome';
      if (!onboarded.value && !atWelcome) return '/welcome';
      if (onboarded.value && atWelcome) return '/';
      return null;
    },
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [GoRoute(path: '/', builder: (_, _) => const HomeScreen())],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/practice',
                builder: (_, _) => const PracticeHubScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/coach', builder: (_, _) => const CoachScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/stats', builder: (_, _) => const StatsScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/settings',
                builder: (_, _) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(path: '/welcome', builder: (_, _) => const WelcomeScreen()),
      GoRoute(
        path: '/diagnostic',
        builder: (_, _) => const DiagnosticFlowScreen(),
      ),
      GoRoute(
        path: '/diagnostic/results',
        builder: (_, state) =>
            DiagnosticResultsScreen(result: state.extra as DiagnosticResult?),
      ),
      GoRoute(
        path: '/task/:type',
        builder: (_, state) => TaskHostScreen(
          type: TaskType.values.byName(state.pathParameters['type']!),
          mode:
              PracticeMode.values
                  .asNameMap()[state.uri.queryParameters['mode']] ??
              PracticeMode.guided,
          planDay: int.tryParse(state.uri.queryParameters['day'] ?? ''),
        ),
      ),
      GoRoute(
        path: '/section/:skill',
        builder: (_, state) => SectionFlowScreen(
          skill: Skill.values.byName(state.pathParameters['skill']!),
          planDay: int.tryParse(state.uri.queryParameters['day'] ?? ''),
        ),
      ),
      GoRoute(
        path: '/result/:id',
        builder: (_, state) => ResultScreen(
          sessionId: int.parse(state.pathParameters['id']!),
          args: state.extra as ResultArgs?,
        ),
      ),
      GoRoute(
        path: '/notifications',
        builder: (_, _) => const NotificationsScreen(),
      ),
      GoRoute(path: '/courses', builder: (_, _) => const CoursesScreen()),
      GoRoute(
        path: '/courses/:id',
        builder: (_, state) =>
            CourseScreen(courseId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/feedback/:id',
        builder: (_, state) =>
            FeedbackScreen(sessionId: int.parse(state.pathParameters['id']!)),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(),
      body: Center(child: Text(context.l10n.loadError)),
    ),
  );
});

/// Bottom navigation with the five tabs from the mockups.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.shell});
  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      body: shell,
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: Theme.of(context).colorScheme.outlineVariant,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: shell.currentIndex,
          onDestinationSelected: (i) =>
              shell.goBranch(i, initialLocation: i == shell.currentIndex),
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home),
              label: l.navHome,
            ),
            NavigationDestination(
              icon: const Icon(Icons.school_outlined),
              selectedIcon: const Icon(Icons.school),
              label: l.navPractice,
            ),
            NavigationDestination(
              icon: const Icon(Icons.auto_awesome_outlined),
              selectedIcon: const Icon(Icons.auto_awesome),
              label: l.navCoach,
            ),
            NavigationDestination(
              icon: const Icon(Icons.insights_outlined),
              selectedIcon: const Icon(Icons.insights),
              label: l.navStats,
            ),
            NavigationDestination(
              icon: const Icon(Icons.settings_outlined),
              selectedIcon: const Icon(Icons.settings),
              label: l.navSettings,
            ),
          ],
        ),
      ),
    );
  }
}
