// What the learner sees while an answer is analysed on the server: the
// 0-100 % screen, the strip above the tabs once they leave it, and the
// banner (or the automatic redirect) at 100 %.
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
import 'package:toefl_master/router.dart';
import 'package:toefl_master/services/analysis/analysis_service.dart';
import 'package:toefl_master/state/account_providers.dart';
import 'package:toefl_master/state/app_gate.dart';
import 'package:toefl_master/state/providers.dart';
import 'package:toefl_master/ui/widgets.dart';

import '../helpers/fake_analysis.dart';
import '../helpers/quiet.dart';

late AppDatabase db;
late FakeRemote remote;

class _SignedIn extends AuthNotifier {
  @override
  AuthState build() => const AuthState(
    account: Account(id: 'u1', email: 'sam@example.com', displayName: 'Sam'),
    restored: true,
  );
}

class _SplashDone extends AppGateNotifier {
  @override
  AppGate build() => const AppGate(splashDone: true);
}

Future<ProviderContainer> _pump(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1080, 2340);
  tester.view.devicePixelRatio = 2.75;
  addTearDown(tester.view.reset);
  SharedPreferences.setMockInitialValues({
    'onboardingDone': true,
    'diagnosticCompleted': true,
    'userName': 'Sam',
  });
  final p = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(p),
        ...quietOverrides(),
        databaseProvider.overrideWithValue(db),
        authProvider.overrideWith(_SignedIn.new),
        appGateProvider.overrideWith(_SplashDone.new),
        analysisRemoteProvider.overrideWithValue(remote),
        coachServiceProvider.overrideWithValue(FakeCoach()),
        connectivityCheckProvider.overrideWithValue(() async => true),
      ],
      child: const ToeflMasterApp(),
    ),
  );
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 10));
  });
  await _settle(tester);
  final c = ProviderScope.containerOf(
    tester.element(find.byType(ToeflMasterApp)),
  );
  c.read(analysisServerEnabledProvider.notifier).set(true);
  return c;
}

/// Lets SQLite and assets finish; the poll timer advances with the clock.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 60; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 15)),
    );
    await tester.pump(const Duration(milliseconds: 50));
    if (i > 10 && find.byType(WaitingNote).evaluate().isEmpty) break;
  }
  await tester.pump(const Duration(milliseconds: 400));
}

/// Writes an answer to an academic discussion and submits it.
Future<String> _submit(WidgetTester tester, ProviderContainer c) async {
  c.read(routerProvider).push('/task/academicDiscussion?mode=guided');
  await _settle(tester);
  await tester.scrollUntilVisible(
    find.byType(TextField),
    300,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.enterText(
    find.byType(TextField),
    'I agree with Maya because working from home saves time. For example, '
    'my cousin no longer drives two hours a day, so she has more energy for '
    'her job. However, teams should still meet in person once a week.',
  );
  await tester.pump(const Duration(seconds: 1));
  await tester.tap(find.text('Submit for AI Coach Analysis'));
  await _settle(tester);
  if (find.text('Submit a short answer?').evaluate().isNotEmpty) {
    await tester.tap(find.text('Submit').last);
    await _settle(tester);
  }
  await _settle(tester);
  return remote.bodies.single['id'] as String;
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    remote = FakeRemote();
    rootBundle.clear();
  });
  tearDown(() async => db.close());

  testWidgets('the learner leaves, follows the strip, then opens the banner', (
    tester,
  ) async {
    final c = await _pump(tester);
    final id = await _submit(tester, c);

    // The waiting screen: the real steps and a figure, never a spinner.
    expect(find.text('Answer analysis'), findsOneWidget);
    expect(find.text('Preparing your answer'), findsOneWidget);
    expect(find.text('Sending your answer'), findsOneWidget);
    expect(find.text('Checking grammar and structure'), findsOneWidget);
    expect(find.text('Updating your program'), findsOneWidget);
    expect(find.text('2 answers ahead of yours.'), findsOneWidget);
    expect(find.text('40%'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);

    await tester.tap(find.text('Continue in the background'));
    await _settle(tester);
    expect(find.text('Answer analysis'), findsNothing);
    expect(find.text('Analysing your answer • 40%'), findsOneWidget);

    remote.run(id, 50);
    await tester.pump(AnalysisService.pollEvery);
    await _settle(tester);
    expect(find.text('Analysing your answer • 63%'), findsOneWidget);

    remote.succeed(id);
    await tester.pump(AnalysisService.pollEvery);
    await _settle(tester);
    expect(find.text('Your feedback is ready'), findsOneWidget);
    expect(find.textContaining('Academic Discussion'), findsWidgets);
    expect(find.textContaining('Analysing your answer'), findsNothing);

    await tester.tap(find.text('Open'));
    await _settle(tester);
    expect(find.text('AI Coaching Feedback'), findsOneWidget);
    expect(find.text('Pedagogical Analysis Engine'), findsOneWidget);
    expect(find.text('Clear opinion'), findsOneWidget);
  });

  testWidgets('on the waiting screen, 100 % opens the feedback by itself', (
    tester,
  ) async {
    final c = await _pump(tester);
    final id = await _submit(tester, c);
    expect(find.text('Answer analysis'), findsOneWidget);

    remote.succeed(id);
    await tester.pump(AnalysisService.pollEvery);
    await _settle(tester);
    expect(find.text('AI Coaching Feedback'), findsOneWidget);
    // Already on screen: no banner on top.
    expect(find.text('Your feedback is ready'), findsNothing);
  });

  testWidgets('the banner waits until a timed section is over', (tester) async {
    final c = await _pump(tester);
    final id = await _submit(tester, c);
    await tester.tap(find.text('Continue in the background'));
    await _settle(tester);

    c.read(routerProvider).push('/section/reading');
    await _settle(tester);
    remote.succeed(id);
    await tester.pump(AnalysisService.pollEvery);
    await _settle(tester);
    expect(find.text('Your feedback is ready'), findsNothing);

    c.read(routerProvider).pop();
    await _settle(tester);
    expect(find.text('Your feedback is ready'), findsOneWidget);
  });
}
