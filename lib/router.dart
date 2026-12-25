import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'domain/models.dart';
import 'features/analysis/analysis_screen.dart';
import 'features/analysis/analysis_widgets.dart';
import 'features/auth/login_screen.dart';
import 'features/auth/splash_screen.dart';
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
import 'features/program/goal_screen.dart';
import 'features/program/program_screen.dart';
import 'features/section/section_flow_screen.dart';
import 'features/session/session_flow_screen.dart';
import 'features/session/session_summary_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/stats/stats_screen.dart';
import 'features/tasks/task_screens.dart';
import 'state/account_providers.dart';
import 'state/app_gate.dart';
import 'state/program_providers.dart';
import 'l10n/app_localizations.dart';
import 'ui/labels.dart';

bool _inApp(Ref ref) {
  final auth = ref.read(authProvider);
  return ref.read(appGateProvider).splashDone &&
      auth.restored &&
      auth.signedIn &&
      !auth.busy &&
      ref.read(onboardingStageProvider) == OnboardingStage.done;
}

/// Opens [route] now, or once the learner is signed in and past the
/// splash (a notification tapped while the app was closed).
void openRoute(Ref ref, String route) {
  if (_inApp(ref)) {
    ref.read(routerProvider).push(route);
  } else {
    ref.read(appGateProvider.notifier).setPending(route);
  }
}

final Provider<GoRouter> routerProvider = Provider<GoRouter>((ref) {
  // Re-runs the redirect whenever the start-up state changes.
  final refresh = ValueNotifier<int>(0);
  void changed() {
    refresh.value++;
    if (_inApp(ref) && ref.read(appGateProvider).pendingRoute != null) {
      final route = ref.read(appGateProvider.notifier).takePending()!;
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => ref.read(routerProvider).push(route),
      );
    }
  }

  ref.listen(onboardingStageProvider, (_, _) => changed());
  ref.listen(
    authProvider.select((a) => (a.restored, a.signedIn, a.busy)),
    (_, _) => changed(),
  );
  ref.listen(appGateProvider.select((g) => g.splashDone), (_, _) {
    changed();
  });
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authProvider);
      final stage = ref.read(onboardingStageProvider);
      return appRedirect(
        location: state.matchedLocation,
        // The history must be loaded to know whether the diagnostic is done.
        ready:
            ref.read(appGateProvider).splashDone &&
            auth.restored &&
            stage != null,
        // While signing in, stay on the login screen until the account's
        // data is in, so a returning learner never sees the welcome screen.
        signedIn: auth.signedIn && !auth.busy,
        stage: stage ?? OnboardingStage.diagnostic,
      );
    },
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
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
                routes: [
                  GoRoute(
                    path: 'coach',
                    builder: (_, _) => const CoachPackScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(path: '/welcome', builder: (_, _) => const WelcomeScreen()),
      GoRoute(path: '/goal', builder: (_, _) => const GoalScreen()),
      GoRoute(path: '/program', builder: (_, _) => const ProgramScreen()),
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
        path: '/session',
        builder: (_, state) => SessionFlowScreen(
          minutes:
              int.tryParse(state.uri.queryParameters['minutes'] ?? '') ?? 30,
        ),
      ),
      GoRoute(
        path: '/session/summary',
        builder: (_, state) =>
            SessionSummaryScreen(args: state.extra as SessionSummaryArgs?),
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
      GoRoute(
        path: '/analysis/:id',
        builder: (_, state) =>
            AnalysisScreen(analysisId: state.pathParameters['id']!),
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Answers being analysed, on every tab.
            const AnalysisStrip(),
            _navigation(context, l),
          ],
        ),
      ),
    );
  }

  Widget _navigation(BuildContext context, AppLocalizations l) => NavigationBar(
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
  );
}
