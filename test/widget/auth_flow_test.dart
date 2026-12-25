import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toefl_master/app.dart';
import 'package:toefl_master/data/database.dart';
import 'package:toefl_master/features/auth/login_screen.dart';
import 'package:toefl_master/features/auth/splash_screen.dart';
import 'package:toefl_master/state/account_providers.dart';
import 'package:toefl_master/state/app_gate.dart';
import 'package:toefl_master/state/providers.dart';

import '../helpers/quiet.dart';

late AppDatabase db;

class SignedOut extends AuthNotifier {
  SignedOut({this.expired = false});
  final bool expired;
  @override
  AuthState build() => AuthState(restored: true, expired: expired);
}

Future<void> pumpSignedOut(
  WidgetTester tester, {
  bool expired = false,
  Map<String, Object> prefs = const {},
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
        authProvider.overrideWith(() => SignedOut(expired: expired)),
      ],
      child: const ToeflMasterApp(),
    ),
  );
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(milliseconds: 10));
  });
}

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    rootBundle.clear();
  });
  tearDown(() async => db.close());

  testWidgets(
    'the splash traces the logo, then a signed-out user must sign in',
    (tester) async {
      await pumpSignedOut(tester);
      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.byType(LoginScreen), findsNothing);

      await tester.pump(const Duration(milliseconds: 1200));
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.text('Continue with Google'), findsOneWidget);
      expect(find.text('Welcome'), findsOneWidget);
      expect(
        find.textContaining('not endorsed or approved by ETS'),
        findsOneWidget,
      );
      // No way into the app without an account.
      expect(find.text('Home'), findsNothing);
    },
  );

  testWidgets('an expired session says so on the login screen', (tester) async {
    await pumpSignedOut(tester, expired: true);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.textContaining('Your session has expired'), findsOneWidget);
  });

  testWidgets('the login screen follows the chosen language', (tester) async {
    await pumpSignedOut(tester, prefs: const {'languageCode': 'fr'});
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Continuer avec Google'), findsOneWidget);
    expect(find.text('Bienvenue'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('appRedirect', () {
    String? go(
      String at, {
      bool ready = true,
      bool signedIn = true,
      OnboardingStage stage = OnboardingStage.done,
    }) => appRedirect(
      location: at,
      ready: ready,
      signedIn: signedIn,
      stage: stage,
    );

    test('waits on the splash until ready', () {
      expect(go('/', ready: false), '/splash');
      expect(go('/splash', ready: false), isNull);
    });

    test('sends signed-out users to the login screen, wherever they go', () {
      expect(go('/splash', signedIn: false), '/login');
      expect(go('/practice', signedIn: false), '/login');
      expect(go('/login', signedIn: false), isNull);
    });

    test('first sign-in goes through the welcome screen', () {
      const stage = OnboardingStage.diagnostic;
      expect(go('/login', stage: stage), '/welcome');
      expect(go('/welcome', stage: stage), isNull);
      expect(go('/diagnostic', stage: stage), isNull);
    });

    test('the level test must be finished before anything else', () {
      const stage = OnboardingStage.diagnostic;
      for (final at in ['/', '/practice', '/stats', '/goal', '/program']) {
        expect(go(at, stage: stage), '/welcome', reason: at);
      }
    });

    test('after the level test, the goal comes before the app', () {
      const stage = OnboardingStage.goal;
      expect(go('/', stage: stage), '/goal');
      expect(go('/welcome', stage: stage), '/goal');
      expect(go('/goal', stage: stage), isNull);
      expect(go('/diagnostic/results', stage: stage), isNull);
    });

    test('a signed-in learner never sees the gates again', () {
      expect(go('/login'), '/');
      expect(go('/splash'), '/');
      expect(go('/welcome'), '/');
      expect(go('/practice'), isNull);
      expect(go('/program'), isNull);
      expect(go('/goal'), isNull);
    });
  });
}
