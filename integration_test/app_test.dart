/// A complete learner journey through the real app: first launch, welcome
/// screen, dashboard, a guided reading set, its result, then the stats.
///
/// On a phone or an emulator:
///
///     flutter test integration_test/app_test.dart -d <device id>
///
/// The Google account and the network are replaced by a signed-in test
/// account and an in-memory database, so the journey runs offline.
library;

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toefl_master/app.dart';
import 'package:toefl_master/data/database.dart';
import 'package:toefl_master/data/remote/token_store.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/features/rewards/rewards_host.dart';
import 'package:toefl_master/state/account_providers.dart';
import 'package:toefl_master/state/app_gate.dart';
import 'package:toefl_master/state/providers.dart';
import 'package:toefl_master/ui/widgets.dart';

import '../test/helpers/quiet.dart';

class SignedIn extends AuthNotifier {
  @override
  AuthState build() => const AuthState(
    account: Account(id: 'u1', email: 'lina@example.com', displayName: 'Lina'),
    restored: true,
  );
}

class SplashDone extends AppGateNotifier {
  @override
  AppGate build() => const AppGate(splashDone: true);
}

/// Lets real I/O finish, then pumps until no screen is still loading.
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

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  testWidgets('first launch to a corrected reading set and the stats', (
    tester,
  ) async {
    // A common phone: 1080 x 2340 pixels.
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    rootBundle.clear();
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    SharedPreferences.setMockInitialValues(const {});
    final prefs = await SharedPreferences.getInstance();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          ...quietOverrides(),
          databaseProvider.overrideWithValue(db),
          authProvider.overrideWith(SignedIn.new),
          appGateProvider.overrideWith(SplashDone.new),
        ],
        child: const ToeflMasterApp(),
      ),
    );
    addTearDown(() async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(milliseconds: 10));
    });
    await settle(tester);

    // 1. First launch: the welcome screen asks for a first name.
    expect(find.text('Find your TOEFL level'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Lina');
    await tester.ensureVisible(find.text('Skip for now'));
    await tester.tap(find.text('Skip for now'));
    await settle(tester);

    // 2. The dashboard greets the learner and has no score yet.
    expect(find.text('Hello, Lina'), findsOneWidget);
    expect(
      find.text('Take the diagnostic to get your first estimate.'),
      findsOneWidget,
    );

    // 3. Practice: a guided Read in Daily Life set, answered to the end.
    await tester.tap(find.text('Practice'));
    await settle(tester);
    await tester.tap(find.text('Read in Daily Life'));
    await settle(tester);
    for (var i = 0; i < 10 && find.text('Results').evaluate().isEmpty; i++) {
      await tester.ensureVisible(find.byType(OptionCard).first);
      await tester.pump();
      await tester.tap(find.byType(OptionCard).first);
      await tester.pump();
      await tester.tap(find.text('Check'));
      await tester.pump(const Duration(milliseconds: 300));
      // Every answer is explained, right or wrong.
      expect(find.byType(ExplanationPanel), findsOneWidget);
      final next = find.text('Next').evaluate().isNotEmpty
          ? find.text('Next')
          : find.text('See Results');
      await tester.tap(next);
      await settle(tester);
    }

    // 4. The result screen gives a band, and the session is stored.
    expect(find.text('Results'), findsOneWidget);
    expect(find.text('Estimated Band'), findsOneWidget);
    final sessions = await tester.runAsync(() => db.watchSessions().first);
    expect(sessions!.single.type, TaskType.readDailyLife);

    // 5. A first finished set earns a badge: the learner closes the
    // celebration, goes back to the dashboard, and opens the stats.
    await tester.pump(const Duration(seconds: 2));
    await settle(tester);
    final sheet = find.byType(CelebrationSheet);
    if (sheet.evaluate().isNotEmpty) {
      await tester.tap(
        find.descendant(of: sheet, matching: find.byType(FilledButton)),
      );
      await settle(tester);
    }
    await tester.tap(find.text('Back to Dashboard'));
    await settle(tester);
    expect(find.text('Hello, Lina'), findsOneWidget);
    await tester.tap(find.text('Stats'));
    await settle(tester);
    expect(find.text('Score Evolution'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Read in Daily Life'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Read in Daily Life'), findsWidgets);
  });
}
