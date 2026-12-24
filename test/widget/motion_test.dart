/// Micro-interactions: gauges fill up, scores count up, the exam timer
/// empties its ring, turns red and pulses. All of it is skipped when the
/// phone asks for reduced motion.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toefl_master/l10n/app_localizations.dart';
import 'package:toefl_master/ui/theme.dart';
import 'package:toefl_master/ui/widgets.dart';

Future<void> _pump(
  WidgetTester tester,
  Widget child, {
  bool reducedMotion = false,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: const [Locale('en')],
      home: MediaQuery(
        data: MediaQueryData(disableAnimations: reducedMotion),
        child: Scaffold(body: Center(child: child)),
      ),
    ),
  );
}

double _bar(WidgetTester tester) => tester
    .widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
    .value!;

double _scale(WidgetTester tester) => tester
    .widget<ScaleTransition>(
      find.descendant(
        of: find.byType(TimerPill),
        matching: find.byType(ScaleTransition),
      ),
    )
    .scale
    .value;

Color? _pillColour(WidgetTester tester) {
  final box = tester.widget<AnimatedContainer>(
    find.descendant(
      of: find.byType(Pill),
      matching: find.byType(AnimatedContainer),
    ),
  );
  return (box.decoration! as BoxDecoration).color;
}

void main() {
  group('gauges', () {
    testWidgets('a progress bar fills up to its value', (tester) async {
      await _pump(tester, const ThinProgress(value: 0.8));
      expect(_bar(tester), 0);
      await tester.pump(const Duration(milliseconds: 300));
      expect(_bar(tester), allOf(greaterThan(0.2), lessThan(0.8)));
      await tester.pumpAndSettle();
      expect(_bar(tester), 0.8);
    });

    testWidgets('it glides to a new value instead of jumping', (tester) async {
      await _pump(tester, const ThinProgress(value: 0.2));
      await tester.pumpAndSettle();
      await _pump(tester, const ThinProgress(value: 0.6));
      expect(_bar(tester), closeTo(0.2, 0.001));
      await tester.pump(const Duration(milliseconds: 300));
      expect(_bar(tester), allOf(greaterThan(0.3), lessThan(0.6)));
      await tester.pumpAndSettle();
      expect(_bar(tester), closeTo(0.6, 0.001));
    });

    testWidgets('screen readers get the final value at once', (tester) async {
      final semantics = tester.ensureSemantics();
      await _pump(
        tester,
        const ThinProgress(value: 0.8, semanticsLabel: 'Plan'),
      );
      expect(
        tester.getSemantics(find.byType(LinearProgressIndicator)),
        matchesSemantics(label: 'Plan', value: '80%'),
      );
      await tester.pumpAndSettle();
      semantics.dispose();
    });

    testWidgets('a score counts up to its value', (tester) async {
      final semantics = tester.ensureSemantics();
      await _pump(tester, const BandFigure(band: 4.5));
      expect(find.text('1.0'), findsOneWidget);
      expect(find.bySemanticsLabel('4.5 / 6.0'), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.text('1.0'), findsNothing);
      expect(find.text('4.5'), findsNothing);
      await tester.pumpAndSettle();
      expect(find.text('4.5'), findsOneWidget);
      semantics.dispose();
    });

    testWidgets('reduced motion shows the values at once', (tester) async {
      await _pump(
        tester,
        const Column(
          children: [ThinProgress(value: 0.8), BandFigure(band: 4.5)],
        ),
        reducedMotion: true,
      );
      await tester.pump();
      expect(_bar(tester), 0.8);
      expect(find.text('4.5'), findsOneWidget);
    });
  });

  group('exam timer', () {
    testWidgets('the ring empties between ticks, not in steps', (tester) async {
      final countdown = Countdown(100)..start();
      addTearDown(countdown.dispose);
      await _pump(tester, TimerPill(countdown: countdown));
      final ring = find.byType(CountdownRing);
      double shown() => tester
          .widget<TweenAnimationBuilder<double>>(
            find.descendant(
              of: ring,
              matching: find.byType(TweenAnimationBuilder<double>),
            ),
          )
          .tween
          .end!;
      expect(shown(), 1);

      CustomPainter painter() => tester
          .widget<CustomPaint>(
            find.descendant(of: ring, matching: find.byType(CustomPaint)),
          )
          .painter!;

      await tester.pump(const Duration(seconds: 1));
      expect(countdown.remaining, 99);
      expect(shown(), closeTo(0.99, 0.0001));
      final atTick = painter();
      // Half-way to the next tick, the ring has already moved on.
      await tester.pump(const Duration(milliseconds: 500));
      final halfway = painter();
      expect(halfway.shouldRepaint(atTick), isTrue);
      // Nothing moves once it has reached the time left.
      await tester.pump(const Duration(milliseconds: 499));
      final settled = painter();
      await tester.pump(Duration.zero);
      expect(painter().shouldRepaint(settled), isFalse);
      countdown.stop();
    });

    testWidgets('it turns red for the last minute', (tester) async {
      final countdown = Countdown(62)..start();
      addTearDown(countdown.dispose);
      await _pump(tester, TimerPill(countdown: countdown));
      final context = tester.element(find.byType(TimerPill));
      expect(_pillColour(tester), context.brand.amberTint);
      await tester.pump(const Duration(seconds: 2));
      await tester.pump(const Duration(milliseconds: 300));
      expect(countdown.remaining, 60);
      expect(_pillColour(tester), context.colors.errorContainer);
      countdown.stop();
    });

    testWidgets('it pulses at each of the last 10 seconds only', (
      tester,
    ) async {
      final countdown = Countdown(12)..start();
      addTearDown(countdown.dispose);
      await _pump(tester, TimerPill(countdown: countdown));

      await tester.pump(const Duration(seconds: 1)); // 11 left
      expect(_scale(tester), 1);
      await tester.pump(const Duration(seconds: 1)); // 10 left
      expect(_scale(tester), greaterThan(1));
      await tester.pump(const Duration(milliseconds: 400));
      expect(_scale(tester), 1);
      await tester.pump(const Duration(milliseconds: 600)); // 9 left
      expect(_scale(tester), greaterThan(1));
      countdown.stop();
      await tester.pumpAndSettle();
    });

    testWidgets('no pulse with reduced motion', (tester) async {
      final countdown = Countdown(5)..start();
      addTearDown(countdown.dispose);
      await _pump(tester, TimerPill(countdown: countdown), reducedMotion: true);
      await tester.pump(const Duration(seconds: 1));
      expect(countdown.remaining, 4);
      expect(_scale(tester), 1);
      countdown.stop();
    });
  });
}
