/// Every tappable element is at least 48 × 48 dp (Android's accessibility
/// guideline), on every screen, scrolled from top to bottom, in the offered
/// languages (English and French). Layouts in the other languages are
/// checked with real fonts by test/screenshots: the test font draws every
/// letter as a square, which overflows long German words that fit on a
/// phone.
library;

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toefl_master/app.dart';
import 'package:toefl_master/data/database.dart';
import 'package:toefl_master/data/remote/token_store.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/domain/rule_based_coach.dart';
import 'package:toefl_master/features/session/session_sheet.dart';
import 'package:toefl_master/features/session/session_summary_screen.dart';
import 'package:toefl_master/features/tasks/task_kit.dart';
import 'package:toefl_master/l10n/app_localizations.dart';
import 'package:toefl_master/l10n/languages.dart';
import 'package:toefl_master/router.dart';
import 'package:toefl_master/services/analysis/analysis_service.dart';
import 'package:toefl_master/state/account_providers.dart';
import 'package:toefl_master/state/app_gate.dart';
import 'package:toefl_master/state/providers.dart';
import 'package:toefl_master/ui/widgets.dart';

import '../helpers/fake_analysis.dart';
import '../helpers/quiet.dart';

late AppDatabase db;

class _Auth extends AuthNotifier {
  _Auth({required this.signedIn});
  final bool signedIn;
  @override
  AuthState build() => AuthState(
    restored: true,
    account: signedIn
        ? const Account(id: 'u1', email: 'sam@example.com', displayName: 'Sam')
        : null,
  );
}

class _Gate extends AppGateNotifier {
  @override
  AppGate build() => const AppGate(splashDone: true);
}

Future<ProviderContainer> _pump(
  WidgetTester tester, {
  bool signedIn = true,
  bool onboarded = true,
  String? language,
  List<Override> overrides = const [],
}) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 2.75;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({
    'onboardingDone': onboarded,
    'diagnosticCompleted': onboarded,
    'userName': 'Sam',
    'languageCode': ?language,
  });
  final p = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(p),
        ...quietOverrides(),
        databaseProvider.overrideWithValue(db),
        authProvider.overrideWith(() => _Auth(signedIn: signedIn)),
        appGateProvider.overrideWith(_Gate.new),
        ...overrides,
      ],
      child: const ToeflMasterApp(),
    ),
  );
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 10));
  });
  await _settle(tester);
  return ProviderScope.containerOf(tester.element(find.byType(ToeflMasterApp)));
}

/// Lets assets and SQLite load. Spinners never settle, so no pumpAndSettle.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 40; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 50));
  }
  await tester.pump(const Duration(seconds: 1));
}

/// The screen's main list: the tallest vertical scrollable.
ScrollableState? _mainScrollable(WidgetTester tester) {
  ScrollableState? best;
  var height = 0.0;
  for (final e in find.byType(Scrollable).evaluate()) {
    final s = (e as StatefulElement).state as ScrollableState;
    if (s.position.axis != Axis.vertical || !s.position.hasViewportDimension) {
      continue;
    }
    if (s.position.viewportDimension > height) {
      height = s.position.viewportDimension;
      best = s;
    }
  }
  return best;
}

/// Checks the screen at every scroll position, top to bottom.
Future<void> _check(
  WidgetTester tester,
  String screen,
  List<String> failures,
) async {
  for (var page = 0; page < 30; page++) {
    final result = await androidTapTargetGuideline.evaluate(tester);
    if (!result.passed) {
      failures.add('$screen (page ${page + 1}):\n${result.reason}');
    }
    final list = _mainScrollable(tester);
    if (list == null) return;
    final position = list.position;
    if (position.pixels >= position.maxScrollExtent - 1) return;
    position.jumpTo(
      (position.pixels + position.viewportDimension * 0.6).clamp(
        0,
        position.maxScrollExtent,
      ),
    );
    await tester.pump(const Duration(milliseconds: 300));
  }
}

/// Scrolls the main list down until [finder] is built.
Future<void> _scrollTo(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 30 && finder.evaluate().isEmpty; i++) {
    final position = _mainScrollable(tester)!.position;
    position.jumpTo(
      (position.pixels + position.viewportDimension * 0.6).clamp(
        0,
        position.maxScrollExtent,
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _storeProgress(WidgetTester tester) async {
  await tester.runAsync(() async {
    final task = WritingTask.fromJson(const {
      'id': 't',
      'type': 'academicDiscussion',
      'level': 3,
      'title': 'Remote work',
      'scenario': 'Your professor is teaching a class on business.',
      'modelAnswer':
          'I agree with Maya because flexible work keeps teams productive.',
      'professor': {
        'author': 'Dr. Diaz',
        'text': 'Is remote work good for companies?',
      },
      'students': [
        {'author': 'Maya', 'text': 'Yes, it saves time.'},
        {'author': 'Leo', 'text': 'No, people feel isolated.'},
      ],
    });
    final feedback = const RuleBasedCoach().evaluateWriting(
      task,
      'I agree with Maya. For example, my cousin works at home and saves two '
      'hours a day.',
    );
    await db.addSession(coachedRecord(WritingContent(task), feedback));
    await db.addSession(
      SessionRecord(
        type: TaskType.readAcademicPassage,
        title: 'Bees',
        level: 2,
        band: 4.0,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        points: 4,
        maxPoints: 5,
        blockers: const [Blocker.inference],
      ),
    );
  });
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    rootBundle.clear();
  });
  tearDown(() async => db.close());

  for (final language in reviewedLanguages) {
    group('in $language', () {
      testWidgets('sign-in, welcome and the language picker', (tester) async {
        final semantics = tester.ensureSemantics();
        final failures = <String>[];

        await _pump(tester, signedIn: false, language: language);
        await _check(tester, 'login', failures);
        await tester.tap(find.byIcon(Icons.language).first);
        await _settle(tester);
        await _check(tester, 'language picker', failures);
        await tester.pumpWidget(const SizedBox());

        await _pump(tester, onboarded: false, language: language);
        await _check(tester, 'welcome', failures);

        semantics.dispose();
        expect(failures, isEmpty, reason: failures.join('\n\n'));
      });

      testWidgets('the five tabs, notifications and lessons', (tester) async {
        final semantics = tester.ensureSemantics();
        final failures = <String>[];
        await _storeProgress(tester);
        final container = await _pump(tester, language: language);
        final router = container.read(routerProvider);

        for (final (route, name) in [
          ('/', 'home'),
          ('/practice', 'practice'),
          ('/coach', 'coach'),
          ('/stats', 'stats'),
          ('/settings', 'settings'),
          ('/settings/coach', 'offline pack'),
          ('/notifications', 'notifications'),
          ('/courses', 'lessons'),
          ('/feedback/1', 'coach feedback'),
          ('/result/2', 'result'),
          ('/diagnostic', 'diagnostic'),
          ('/section/reading', 'reading section'),
        ]) {
          router.go(route);
          await _settle(tester);
          await _check(tester, name, failures);
        }

        semantics.dispose();
        expect(failures, isEmpty, reason: failures.join('\n\n'));
      });

      testWidgets('the daily session: time, brief, celebration, summary', (
        tester,
      ) async {
        final semantics = tester.ensureSemantics();
        final failures = <String>[];
        await _storeProgress(tester);
        final container = await _pump(tester, language: language);
        final router = container.read(routerProvider);
        final l = lookupAppLocalizations(languageByCode(language)!.locale);

        final start = find.text(l.sessionStart(durationLabel(l, 30)));
        await tester.tap(
          start.evaluate().isEmpty ? find.text(l.sessionAgain) : start,
        );
        await _settle(tester);
        await _check(tester, 'session time sheet', failures);
        await tester.tap(find.text(l.actionStart).last);
        await _settle(tester);
        await _check(tester, 'session brief', failures);

        router.go('/');
        await _settle(tester);
        final records = [
          for (final type in [
            TaskType.completeTheWords,
            TaskType.listenChooseResponse,
            TaskType.readDailyLife,
          ])
            SessionRecord(
              type: type,
              title: type.name,
              level: 3,
              band: 4.5,
              createdAt: DateTime.now(),
              points: 5,
              maxPoints: 5,
            ),
        ];
        final results = <SessionResult>[];
        for (final r in records) {
          final id = await tester.runAsync(() => db.addSession(r));
          results.add(SessionResult(type: r.type, id: id, record: r));
          await tester.pump(const Duration(milliseconds: 50));
        }
        router.push(
          '/session/summary',
          extra: SessionSummaryArgs(minutes: 30, results: results),
        );
        await _settle(tester);
        await _check(tester, 'celebration', failures);
        await tester.tap(find.text(l.actionContinue));
        await _settle(tester);
        await _check(tester, 'session summary', failures);

        semantics.dispose();
        expect(failures, isEmpty, reason: failures.join('\n\n'));
      });

      testWidgets('an analysis: waiting, failed, and the strip', (
        tester,
      ) async {
        final semantics = tester.ensureSemantics();
        final failures = <String>[];
        final remote = FakeRemote();
        var online = false;
        final container = await _pump(
          tester,
          language: language,
          overrides: [
            analysisRemoteProvider.overrideWithValue(remote),
            coachServiceProvider.overrideWithValue(FakeCoach()),
            connectivityCheckProvider.overrideWithValue(() async => online),
          ],
        );
        container.read(analysisServerEnabledProvider.notifier).set(true);
        await container
            .read(settingsProvider.notifier)
            .update((s) => s.copyWith(ruleFallback: false));
        final service = container.read(analysisServiceProvider.notifier);
        final router = container.read(routerProvider);

        // Offline, no pack: the answer waits for the network.
        final job = (await tester.runAsync(
          () => service.submit(sampleAnswer()),
        ))!;
        await _settle(tester);
        await _check(tester, 'home with the analysis strip', failures);
        router.push('/analysis/${job.id}');
        await _settle(tester);
        final l = AppLocalizations.of(
          tester.element(find.byType(Scaffold).last),
        );
        expect(find.text(l.analysisWaitingNetwork), findsOneWidget);
        expect(find.text(l.analysisUseEstimate), findsOneWidget);
        await _check(tester, 'analysis (waiting for the network)', failures);

        // Back online, the server fails and the rubric is off.
        online = true;
        remote.submitError = Exception('server down');
        await tester.runAsync(() async {
          service.networkBack();
          await Future<void>.delayed(const Duration(milliseconds: 200));
        });
        await _settle(tester);
        expect(find.text(l.analysisFailedBody), findsOneWidget);
        expect(find.text(l.actionRetry), findsOneWidget);
        await _check(tester, 'analysis (failed)', failures);
        router.go('/');
        await _settle(tester);

        semantics.dispose();
        expect(failures, isEmpty, reason: failures.join('\n\n'));
      });

      testWidgets('every task, guided and timed', (tester) async {
        final semantics = tester.ensureSemantics();
        final failures = <String>[];
        final container = await _pump(tester, language: language);
        final router = container.read(routerProvider);

        for (final type in TaskType.values) {
          for (final mode in PracticeMode.values) {
            // As the app does: tasks are pushed, so each gets its own page.
            router.go('/');
            await _settle(tester);
            router.push('/task/${type.name}?mode=${mode.name}');
            await _settle(tester);
            await _check(tester, '${type.name} (${mode.name})', failures);
          }
        }

        // After an answer: the explanation, the hint and "Next". Listening
        // sets use the same widgets, once their audio has played.
        for (final type in [
          TaskType.readDailyLife,
          TaskType.readAcademicPassage,
        ]) {
          router.go('/');
          await _settle(tester);
          router.push('/task/${type.name}?mode=guided');
          await _settle(tester);
          await _scrollTo(tester, find.byType(OptionCard));
          final l = AppLocalizations.of(
            tester.element(find.byType(OptionCard).first),
          );
          await tester.ensureVisible(find.byType(OptionCard).first);
          await tester.tap(find.byType(OptionCard).first);
          await tester.pump();
          await tester.tap(find.text(l.checkAnswer));
          await _settle(tester);
          expect(find.byType(ExplanationPanel), findsWidgets);
          final hint = find.widgetWithText(ActionChip, l.hint);
          if (hint.evaluate().isNotEmpty) {
            await tester.ensureVisible(hint.first);
            await tester.tap(hint.first);
            await _settle(tester);
          }
          _mainScrollable(tester)?.position.jumpTo(0);
          await tester.pump();
          await _check(tester, '${type.name} (answered)', failures);
        }
        router.go('/');
        await _settle(tester);

        semantics.dispose();
        expect(failures, isEmpty, reason: failures.join('\n\n'));
      });
    });
  }
}
