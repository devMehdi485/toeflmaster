/// Renders the main screens in every language, with real fonts, to
/// `build/screenshots/<language>/`. Used to check layouts (long German words,
/// right-to-left Arabic) and attached to the translators' review sheets.
///
///     SCREENSHOTS=1 flutter test test/screenshots \
///       --dart-define=SHOW_UNREVIEWED_LANGUAGES=true
///
/// SCREENSHOT_LANGS=fr,ar limits the languages. Needs the Noto fonts of a
/// desktop Linux (fonts-noto-core, fonts-noto-cjk).
library;

import 'dart:io';
import 'dart:ui' as ui;

import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toefl_master/app.dart';
import 'package:toefl_master/data/database.dart';
import 'package:toefl_master/data/remote/token_store.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/features/session/session_sheet.dart';
import 'package:toefl_master/features/session/session_summary_screen.dart';
import 'package:toefl_master/l10n/app_localizations.dart';
import 'package:toefl_master/l10n/languages.dart';
import 'package:toefl_master/router.dart';
import 'package:toefl_master/services/analysis/analysis_service.dart';
import 'package:toefl_master/state/account_providers.dart';
import 'package:toefl_master/state/app_gate.dart';
import 'package:toefl_master/state/providers.dart';
import 'package:toefl_master/ui/theme.dart';

import '../helpers/fake_analysis.dart';
import '../helpers/quiet.dart';

final _enabled = Platform.environment['SCREENSHOTS'] == '1';
final _only = Platform.environment['SCREENSHOT_LANGS']?.split(',').toSet();

class _Auth extends AuthNotifier {
  _Auth(this.signedIn);
  final bool signedIn;
  @override
  AuthState build() => AuthState(
    restored: true,
    account: signedIn
        ? const Account(
            id: 'u1',
            email: 'lina@example.com',
            displayName: 'Lina',
          )
        : null,
  );
}

class _Gate extends AppGateNotifier {
  @override
  AppGate build() => const AppGate(splashDone: true);
}

Future<void> _font(String family, List<String> files) async {
  final loader = FontLoader(family);
  for (final f in files) {
    loader.addFont(File(f).readAsBytes().then((b) => ByteData.view(b.buffer)));
  }
  await loader.load();
}

Future<void> _loadFonts() async {
  final flutterRoot =
      Platform.environment['FLUTTER_ROOT'] ??
      File(Platform.resolvedExecutable)
          .parent
          .parent
          .parent
          .parent
          .parent
          .parent
          .path;
  final material = '$flutterRoot/bin/cache/artifacts/material_fonts';
  await _font('Jost', [
    'assets/fonts/Jost-600.ttf',
    'assets/fonts/Jost-700.ttf',
  ]);
  await _font('InstrumentSans', [
    'assets/fonts/InstrumentSans-400.ttf',
    'assets/fonts/InstrumentSans-600.ttf',
  ]);
  await _font('SourceCodePro', ['assets/fonts/SourceCodePro-600.ttf']);
  await _font('MaterialIcons', ['$material/MaterialIcons-Regular.otf']);
  await _font('Roboto', [
    '$material/Roboto-Regular.ttf',
    '$material/Roboto-Medium.ttf',
    '$material/Roboto-Bold.ttf',
  ]);
  AppTheme.debugSystemFont = 'Roboto';
}

const _noto = '/usr/share/fonts/truetype/noto';

/// The font Android uses for the language's script, if Roboto lacks it.
/// CJK faces come from tool/screenshots/extract_cjk.py: the test runner
/// cannot load the .ttc collections.
(String, List<String>)? _scriptFont(String lang) => switch (lang) {
  'ar' || 'fa' || 'ur' => (
    'Noto Sans Arabic',
    ['$_noto/NotoSansArabic-Regular.ttf', '$_noto/NotoSansArabic-Bold.ttf'],
  ),
  'hi' || 'ne' => (
    'Noto Sans Devanagari',
    [
      '$_noto/NotoSansDevanagari-Regular.ttf',
      '$_noto/NotoSansDevanagari-Bold.ttf',
    ],
  ),
  'bn' => (
    'Noto Sans Bengali',
    ['$_noto/NotoSansBengali-Regular.ttf', '$_noto/NotoSansBengali-Bold.ttf'],
  ),
  'th' => ('Noto Sans Thai', ['$_noto/NotoSansThai-Regular.ttf']),
  'zh' => ('Noto Sans CJK sc', ['build/screenshot_fonts/NotoSansCJK-sc.otf']),
  'zh_Hant' => (
    'Noto Sans CJK tc',
    ['build/screenshot_fonts/NotoSansCJK-tc.otf'],
  ),
  'ja' => ('Noto Sans CJK jp', ['build/screenshot_fonts/NotoSansCJK-jp.otf']),
  'ko' => ('Noto Sans CJK kr', ['build/screenshot_fonts/NotoSansCJK-kr.otf']),
  _ => null,
};

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  final boundary = GlobalKey();
  late AppDatabase db;
  late FakeRemote remote;

  setUpAll(() async {
    if (_enabled) await _loadFonts();
  });
  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    remote = FakeRemote();
    rootBundle.clear();
  });
  tearDown(() async => db.close());

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 25; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 20)),
      );
      await tester.pump(const Duration(milliseconds: 50));
    }
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> shoot(WidgetTester tester, String lang, String name) async {
    final render =
        boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    // Real I/O never completes in the test's fake time: run it for real.
    await tester.runAsync(() async {
      final image = await render.toImage(pixelRatio: 2);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      final file = File('build/screenshots/$lang/$name.png');
      await file.parent.create(recursive: true);
      await file.writeAsBytes(data!.buffer.asUint8List());
    });
  }

  Future<void> pump(
    WidgetTester tester,
    String lang, {
    required bool signedIn,
    bool onboarded = true,
  }) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);
    SharedPreferences.setMockInitialValues({
      'languageCode': lang,
      'onboardingDone': onboarded,
      'userName': 'Lina',
    });
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      RepaintBoundary(
        key: boundary,
        child: ProviderScope(
          key: UniqueKey(), // a fresh app for each screen
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            ...quietOverrides(),
            databaseProvider.overrideWithValue(db),
            authProvider.overrideWith(() => _Auth(signedIn)),
            appGateProvider.overrideWith(_Gate.new),
            analysisRemoteProvider.overrideWithValue(remote),
            coachServiceProvider.overrideWithValue(FakeCoach()),
            connectivityCheckProvider.overrideWithValue(() async => true),
          ],
          child: const ToeflMasterApp(),
        ),
      ),
    );
    await settle(tester);
  }

  final languages = [
    for (final l in visibleLanguages(showUnreviewed: true))
      if (_only?.contains(l.code) ?? true) l.code,
  ];

  for (final lang in languages) {
    testWidgets('screens in $lang', (tester) async {
      final script = _scriptFont(lang);
      if (script != null) {
        await tester.runAsync(() => _font(script.$1, script.$2));
      }
      AppTheme.debugFontFallback = ['Roboto', ?script?.$1];
      await pump(tester, lang, signedIn: false);
      await shoot(tester, lang, '01_login');

      await pump(tester, lang, signedIn: true, onboarded: false);
      await shoot(tester, lang, '02_welcome');
      // The progress is watched app-wide: unmount before writing, or the
      // second write waits on a query the fake clock never finishes.
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(milliseconds: 10));

      await tester.runAsync(() async {
        await db.addSession(
          SessionRecord(
            type: TaskType.readDailyLife,
            title: 'Library Notice',
            level: 2,
            band: 4.5,
            createdAt: DateTime.now(),
            points: 2,
            maxPoints: 2,
          ),
        );
        await db.setLevel(Skill.reading, 2);
      });
      await pump(tester, lang, signedIn: true);
      await shoot(tester, lang, '03_home');

      final tabs = find.byType(NavigationDestination);
      for (final (i, name) in [
        (1, '04_practice'),
        (2, '05_coach'),
        (3, '06_stats'),
        (4, '07_settings'),
      ]) {
        await tester.tap(tabs.at(i));
        await settle(tester);
        await shoot(tester, lang, name);
      }

      // A timed task: the timer, and English test material inside the
      // translated interface.
      ProviderScope.containerOf(tester.element(find.byType(ToeflMasterApp)))
          .read(routerProvider)
          .push('/task/completeTheWords?mode=timed');
      await settle(tester);
      await shoot(tester, lang, '08_complete_words');

      // An answer analysed on the server: the 0-100 % screen, then the
      // strip above the tabs once the learner leaves it.
      final app = ProviderScope.containerOf(
        tester.element(find.byType(ToeflMasterApp)),
      );
      final router = app.read(routerProvider)..go('/');
      app.read(analysisServerEnabledProvider.notifier).set(true);
      final analyses = app.read(analysisServiceProvider.notifier);
      final job = (await tester.runAsync(
        () => analyses.submit(sampleAnswer()),
      ))!;
      await settle(tester);
      remote.run(job.id, 50);
      analyses.setForeground(true);
      await settle(tester);
      router.push('/analysis/${job.id}');
      await settle(tester);
      await shoot(tester, lang, '09_analysis');
      router.pop();
      await settle(tester);
      await shoot(tester, lang, '10_analysis_strip');

      // The daily session: the time sheet, the brief, then the summary with
      // the celebration of what it earned.
      final l = lookupAppLocalizations(languageByCode(lang)!.locale);
      router.go('/');
      await settle(tester);
      // Studied today already: the card offers another session.
      final start = find.text(l.sessionStart(durationLabel(l, 30)));
      await tester.tap(
        start.evaluate().isEmpty ? find.text(l.sessionAgain) : start,
      );
      await settle(tester);
      await shoot(tester, lang, '11_session_time');
      await tester.tap(find.text(l.actionStart).last);
      await settle(tester);
      await shoot(tester, lang, '12_session_brief');
      router.go('/');
      await settle(tester);
      final records = [
        for (final (type, i) in [
          (TaskType.completeTheWords, 0),
          (TaskType.listenChooseResponse, 1),
          (TaskType.readAcademicPassage, 2),
        ])
          SessionRecord(
            type: type,
            title: type.name,
            level: 2,
            band: 4.5,
            createdAt: DateTime.now().subtract(Duration(minutes: 3 - i)),
            points: 4,
            maxPoints: 5,
          ),
      ];
      final ids = <int>[];
      for (final r in records) {
        ids.add((await tester.runAsync(() => db.addSession(r)))!);
        await tester.pump(const Duration(milliseconds: 50));
      }
      router.push(
        '/session/summary',
        extra: SessionSummaryArgs(
          minutes: 30,
          results: [
            for (final (i, r) in records.indexed)
              SessionResult(type: r.type, id: ids[i], record: r),
          ],
        ),
      );
      await settle(tester);
      await shoot(tester, lang, '13_celebration');
      await tester.tap(find.text(l.actionContinue));
      await settle(tester);
      await shoot(tester, lang, '14_session_summary');

      router.go('/stats');
      await settle(tester);
      await tester.scrollUntilVisible(
        find.text(l.badgesTitle),
        400,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -500));
      await settle(tester);
      await shoot(tester, lang, '15_badges');

      router.go('/settings');
      await settle(tester);
      await tester.scrollUntilVisible(
        find.text(l.studyHeader),
        400,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -150));
      await settle(tester);
      await shoot(tester, lang, '16_settings_study');

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(milliseconds: 10));
    }, skip: !_enabled);
  }
}
