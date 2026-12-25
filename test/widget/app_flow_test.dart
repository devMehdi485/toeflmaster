import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toefl_master/app.dart';
import 'package:toefl_master/data/database.dart';
import 'package:toefl_master/data/remote/token_store.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/domain/rule_based_coach.dart';
import 'package:toefl_master/features/rewards/rewards_host.dart';
import 'package:toefl_master/features/session/session_summary_screen.dart';
import 'package:toefl_master/features/tasks/task_kit.dart';
import 'package:toefl_master/router.dart';
import 'package:toefl_master/state/account_providers.dart';
import 'package:toefl_master/state/app_gate.dart';
import 'package:toefl_master/state/progress_providers.dart';
import 'package:toefl_master/state/providers.dart';
import 'package:toefl_master/ui/widgets.dart';

import '../helpers/quiet.dart';

late AppDatabase db;

/// Signed in, past the splash: the app as a returning learner sees it.
class SignedIn extends AuthNotifier {
  @override
  AuthState build() => const AuthState(
    account: Account(id: 'u1', email: 'sam@example.com', displayName: 'Sam'),
    restored: true,
  );
}

class SplashDone extends AppGateNotifier {
  @override
  AppGate build() => const AppGate(splashDone: true);
}

Future<ProviderContainer> pumpApp(
  WidgetTester tester, {
  Map<String, Object> prefs = const {
    'onboardingDone': true,
    'diagnosticCompleted': true,
    'userName': 'Sam',
  },
}) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 2.75;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues(prefs);
  final p = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(p),
        ...quietOverrides(),
        databaseProvider.overrideWithValue(db),
        authProvider.overrideWith(SignedIn.new),
        appGateProvider.overrideWith(SplashDone.new),
      ],
      child: const ToeflMasterApp(),
    ),
  );
  addTearDown(() => finish(tester));
  await settle(tester);
  return ProviderScope.containerOf(tester.element(find.byType(ToeflMasterApp)));
}

/// Unmounts the app so Drift's stream clean-up timers run inside the test.
Future<void> finish(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump(const Duration(milliseconds: 10));
}

/// Lets real I/O (assets, SQLite) finish, then pumps until no screen is
/// still loading. A live progress bar never settles, so pumpAndSettle
/// cannot be used alone.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 150; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 50));
    if (find.byType(WaitingNote).evaluate().isEmpty) break;
  }
  await tester.pump(const Duration(milliseconds: 400));
  await tester.pump(const Duration(milliseconds: 400));
}

/// Like [settle], until [finder] shows: the content bank loads from the
/// assets in real time, slower on a busy machine.
Future<void> settleUntil(WidgetTester tester, Finder finder) async {
  for (var i = 0; i < 20 && finder.evaluate().isEmpty; i++) {
    await settle(tester);
  }
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    // Asset loads are cached across tests; a load begun in another test's
    // fake-async zone may never complete in this one.
    rootBundle.clear();
  });
  tearDown(() async => db.close());

  testWidgets('first launch: the level test must be taken; leaving pauses it', (
    tester,
  ) async {
    await pumpApp(tester, prefs: const {});
    expect(find.text('Find your TOEFL level'), findsOneWidget);
    expect(find.text('Level Test'), findsOneWidget);
    expect(find.text('Skip for now'), findsNothing);
    await tester.enterText(find.byType(TextField), 'Lina');
    await tester.ensureVisible(find.text('Start the Test'));
    await tester.tap(find.text('Start the Test'));
    await settleUntil(tester, find.textContaining('Level Test • Part 1 of'));
    expect(find.textContaining('Level Test • Part 1 of'), findsOneWidget);

    // Leaving keeps the test: the welcome screen offers to pick it up.
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);
    expect(find.text('Pause the test?'), findsOneWidget);
    await tester.tap(find.text('Pause'));
    await settle(tester);
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Exercises done: 0 / 8'), findsOneWidget);

    // Nothing else opens before the test is finished.
    final container = ProviderScope.containerOf(
      tester.element(find.byType(ToeflMasterApp)),
    );
    container.read(routerProvider).go('/practice');
    await settle(tester);
    expect(find.text('Welcome back'), findsOneWidget);

    await tester.tap(find.text('Resume the Test'));
    await settleUntil(tester, find.textContaining('Level Test • Part 1 of'));
    expect(find.textContaining('Level Test • Part 1 of'), findsOneWidget);
  });

  testWidgets('the interface follows the chosen language', (tester) async {
    await pumpApp(
      tester,
      prefs: const {
        'onboardingDone': true,
        'diagnosticCompleted': true,
        'userName': 'Sam',
        'languageCode': 'fr',
      },
    );
    expect(find.text('Bonjour, Sam'), findsOneWidget);
    expect(find.text('Accueil'), findsOneWidget);
    await tester.tap(find.text('Réglages'));
    await settle(tester);
    // The list builds lazily: scroll the row into the tree, then to the top.
    await tester.scrollUntilVisible(
      find.text('Langue'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(find.text('Langue'));
    await settle(tester);
    await tester.tap(find.text('Langue'));
    await settle(tester);
    await tester.tap(find.text('English'));
    await settle(tester);
    await tester.tap(find.text('Home'));
    await settle(tester);
    expect(find.text('Hello, Sam'), findsOneWidget);
  });

  testWidgets('a guided reading set ends on the result screen and is stored', (
    tester,
  ) async {
    await pumpApp(tester);
    await tester.tap(find.text('Practice'));
    await settle(tester);
    // A skill opens a sheet with its exercises.
    await tester.tap(find.byKey(const ValueKey('skill-reading')));
    await settle(tester);
    await tester.tap(find.text('Read in Daily Life'));
    await settle(tester);
    expect(find.text('Read in Daily Life'.toUpperCase()), findsOneWidget);

    for (var i = 0; i < 10 && find.text('Results').evaluate().isEmpty; i++) {
      await tester.ensureVisible(find.byType(OptionCard).first);
      await tester.pump();
      await tester.tap(find.byType(OptionCard).first);
      await tester.pump();
      await tester.tap(find.text('Check'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byType(ExplanationPanel), findsOneWidget);
      final next = find.text('Next').evaluate().isNotEmpty
          ? find.text('Next')
          : find.text('See Results');
      await tester.tap(next);
      await settle(tester);
    }
    expect(find.text('Results'), findsOneWidget);
    expect(find.text('Estimated Band'), findsOneWidget);
    final sessions = await tester.runAsync(() => db.watchSessions().first);
    expect(sessions!.single.type, TaskType.readDailyLife);
  });

  testWidgets('a writing task is corrected by the rubric fallback', (
    tester,
  ) async {
    final container = await pumpApp(tester);
    container.read(routerProvider).push('/task/writeEmail?mode=guided');
    await settle(tester);
    await tester.scrollUntilVisible(
      find.byType(TextField),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.enterText(
      find.byType(TextField),
      'Dear Professor Lee,\n\nI am writing because I missed the lab on Tuesday. '
      'For example, I was sick and stayed home. Could you please tell me how to make it up? '
      'I would also like to ask about the report deadline, because I want to submit good work.\n\n'
      'Thank you for your help.\nBest regards,\nSam',
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Submit for AI Coach Analysis'));
    await settle(tester);
    if (find.text('Submit a short answer?').evaluate().isNotEmpty) {
      await tester.tap(find.text('Submit').last);
      await settle(tester);
    }
    await settle(tester);
    expect(find.text('AI Coaching Feedback'), findsOneWidget);
    expect(find.text('What You Did Well'), findsOneWidget);
    expect(find.text('Rule-based rubric'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Priority Improvements'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.scrollUntilVisible(
      find.text('Model Reformulation'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Model Reformulation'), findsOneWidget);
  });

  testWidgets('stats, coach and settings tabs show stored progress', (
    tester,
  ) async {
    final bank = await tester.runAsync(() async {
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
        'I agree with Maya. For example, my cousin works at home and saves two hours a day.',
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
      return true;
    });
    expect(bank, isTrue);
    await pumpApp(tester);
    expect(find.text('Dual Estimated Score'), findsOneWidget);

    await tester.tap(find.text('Stats'));
    await settle(tester);
    expect(find.text('Score Evolution'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Write for an Academic Discussion'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Write for an Academic Discussion'), findsWidgets);

    await tester.tap(find.text('AI Coach'));
    await settle(tester);
    expect(find.text('Coached tasks'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Inference'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Inference'), findsOneWidget);

    await tester.tap(find.text('Settings'));
    await settle(tester);
    await tester.scrollUntilVisible(
      find.textContaining('registered trademarks of ETS'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.textContaining('registered trademarks of ETS'), findsOneWidget);
    // The offline pack has its own page, which says first what is sent to
    // the server.
    await tester.scrollUntilVisible(
      find.text('Offline Analysis Pack'),
      -300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Offline Analysis Pack'));
    await settle(tester);
    expect(find.text('Pedagogical Analysis Engine'), findsOneWidget);
    expect(find.textContaining('Your voice is never sent'), findsOneWidget);
    expect(find.text('Pack version'), findsOneWidget);
  });

  testWidgets('the daily session follows the time chosen', (tester) async {
    final container = await pumpApp(tester);
    await tester.tap(find.text('Start a 30 min Session'));
    await settle(tester);
    expect(find.text('How much time do you have?'), findsOneWidget);
    await tester.tap(find.text('Flash'));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.text('Start').last);
    await settle(tester);

    expect(container.read(settingsProvider).sessionMinutes, 10);
    expect(find.text("Today's Session"), findsOneWidget);
    expect(find.text('Flash'), findsOneWidget);
    expect(find.text('Guided Practice'), findsOneWidget);
    await tester.tap(find.text('Start'));
    await settle(tester);
    expect(find.textContaining('Item 1 of'), findsOneWidget);

    // Leaving before any answer goes straight back home.
    await tester.tap(find.byIcon(Icons.close).first);
    await settle(tester);
    await tester.tap(find.text('Leave'));
    await settle(tester);
    expect(find.text('Start a 10 min Session'), findsOneWidget);
  });

  testWidgets('the summary counts the XP; a new badge is celebrated', (
    tester,
  ) async {
    final container = await pumpApp(tester);
    final record = SessionRecord(
      type: TaskType.completeTheWords,
      title: 'Complete the Words',
      level: 1,
      band: 4,
      createdAt: DateTime.now(),
      points: 1,
      maxPoints: 1,
    );
    final id = await tester.runAsync(() => db.addSession(record));
    container
        .read(routerProvider)
        .push(
          '/session/summary',
          extra: SessionSummaryArgs(
            minutes: 10,
            results: [SessionResult(type: record.type, id: id, record: record)],
          ),
        );
    await settle(tester);
    await tester.pump(const Duration(seconds: 2));
    await settle(tester);

    expect(find.text('Session complete'), findsOneWidget);
    expect(find.text('+30 XP'), findsWidgets);
    expect(find.text('Daily goal'), findsWidgets);
    expect(find.byType(CelebrationSheet), findsOneWidget);
    expect(find.text('First Steps'), findsOneWidget);
    expect(container.read(rewardsProvider), isEmpty);
  });
}
