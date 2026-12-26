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
import 'package:toefl_master/state/account_providers.dart';
import 'package:toefl_master/state/app_gate.dart';
import 'package:toefl_master/state/providers.dart';
import 'package:toefl_master/ui/widgets.dart';

import '../helpers/quiet.dart';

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

/// A screen format: its size in logical pixels, its density and text scale.
class Format {
  const Format(this.name, this.size, this.ratio, {this.textScale = 1.0});
  final String name;
  final Size size;
  final double ratio;
  final double textScale;
}

const formats = [
  Format('small phone, 360 x 640 dp', Size(360, 640), 2.0),
  Format('large phone, 412 x 915 dp', Size(412, 915), 2.625),
  Format('tablet, 800 x 1280 dp', Size(800, 1280), 2.0),
  Format('small phone, text at 130 %', Size(360, 640), 2.0, textScale: 1.3),
  Format('landscape phone, 915 x 412 dp', Size(915, 412), 2.625),
];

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
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    rootBundle.clear();
  });
  tearDown(() async => db.close());

  for (final format in formats) {
    // An overflow or a layout error fails the test on its own.
    testWidgets('the five tabs lay out on a ${format.name}', (tester) async {
      tester.view.physicalSize = format.size * format.ratio;
      tester.view.devicePixelRatio = format.ratio;
      tester.platformDispatcher.textScaleFactorTestValue = format.textScale;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      SharedPreferences.setMockInitialValues(const {
        'onboardingDone': true,
        'userName': 'Sam',
      });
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
      expect(find.text('Hello, Sam'), findsOneWidget);

      for (final tab in ['Practice', 'AI Coach', 'Stats', 'Settings', 'Home']) {
        await tester.tap(find.text(tab).last);
        await settle(tester);
        expect(tester.takeException(), isNull, reason: '$tab tab');
      }
      expect(find.byType(NavigationBar), findsOneWidget);
    });
  }
}
