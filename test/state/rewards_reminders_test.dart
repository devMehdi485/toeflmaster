import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:toefl_master/data/remote/token_store.dart';
import 'package:toefl_master/domain/gamification.dart';
import 'package:toefl_master/domain/models.dart';
import 'package:toefl_master/services/reminder_service.dart';
import 'package:toefl_master/state/account_providers.dart';
import 'package:toefl_master/state/progress_providers.dart';
import 'package:toefl_master/state/providers.dart';
import 'package:toefl_master/state/reminder_providers.dart';

import '../helpers/quiet.dart';

class _SignedIn extends AuthNotifier {
  @override
  AuthState build() => const AuthState(
    account: Account(id: 'u1', email: 'sam@example.com', displayName: 'Sam'),
    restored: true,
  );
}

/// A full-marks Complete the Words: 30 XP.
SessionRecord _s(DateTime at) => SessionRecord(
  type: TaskType.completeTheWords,
  title: 't',
  level: 1,
  band: 4,
  createdAt: at,
  points: 1,
  maxPoints: 1,
);

/// The app's state without its screens: the history comes from [history],
/// the time from [clock].
class _Harness {
  _Harness(this.prefs, {this.signedIn = true});
  final SharedPreferences prefs;
  final bool signedIn;
  final history = StreamController<List<SessionRecord>>();
  final reminders = FakeReminderScheduler();
  DateTime now = DateTime(2026, 12, 23, 10);

  late final container = ProviderContainer(
    overrides: [
      sharedPreferencesProvider.overrideWithValue(prefs),
      sessionsProvider.overrideWith((ref) => history.stream),
      diagnosticDoneProvider.overrideWith((ref) => Stream.value(false)),
      clockProvider.overrideWithValue(() => now),
      reminderSchedulerProvider.overrideWithValue(reminders),
      if (signedIn) authProvider.overrideWith(_SignedIn.new),
    ],
  );

  /// Keeps the rewards alive and returns what is queued.
  List<Reward> get rewards => container.read(rewardsProvider);

  Future<void> load(List<SessionRecord> sessions) async {
    container.listen(rewardsProvider, (_, _) {});
    history.add(sessions);
    for (var i = 0; i < 5; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  void dispose() {
    container.dispose();
    unawaited(history.close());
  }
}

void main() {
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({'languageCode': 'en'});
    prefs = await SharedPreferences.getInstance();
  });

  group('rewards', () {
    test('what was just earned is queued once, in order', () async {
      final h = _Harness(prefs);
      addTearDown(h.dispose);
      final at = h.now.subtract(const Duration(minutes: 1));

      await h.load(const []);
      expect(h.rewards, isEmpty, reason: 'an empty history is a baseline');

      await h.load([_s(at)]);
      expect(h.rewards.single, isA<BadgeReward>());
      expect((h.rewards.single as BadgeReward).badge, BadgeId.firstSteps);

      // 4 × 30 XP: level 2 and the 60 XP goal of a 30-minute day.
      await h.load([for (var i = 0; i < 4; i++) _s(at)]);
      expect(h.rewards.map((r) => r.runtimeType), [
        BadgeReward,
        LevelReward,
        GoalReward,
      ]);
      expect((h.rewards[1] as LevelReward).level, 2);
      expect((h.rewards[2] as GoalReward).xp, 120);

      h.container.read(rewardsProvider.notifier).shown(2);
      expect(h.rewards.single, isA<GoalReward>());

      // A fifth session the same day: no second goal, but 150 Reading XP
      // reach the next mastery tier.
      await h.load([for (var i = 0; i < 5; i++) _s(at)]);
      expect(h.rewards.map((r) => r.runtimeType), [GoalReward, TierReward]);
      final tier = h.rewards[1] as TierReward;
      expect(
        (tier.skill, tier.tier),
        (Skill.reading, MasteryTier.intermediate),
      );
    });

    test(
      'history from another phone or an old install is not celebrated',
      () async {
        final h = _Harness(prefs);
        addTearDown(h.dispose);
        final old = DateTime(2026, 12, 1, 9);

        // First launch: 40 sessions arrive at once.
        await h.load([for (var i = 0; i < 40; i++) _s(old)]);
        expect(h.rewards, isEmpty);

        // A later sync brings more old work: still silent.
        await h.load([for (var i = 0; i < 80; i++) _s(old)]);
        expect(h.rewards, isEmpty);

        // The next session made here only shows what it changed.
        await h.load([
          for (var i = 0; i < 80; i++) _s(old),
          _s(h.now.subtract(const Duration(minutes: 2))),
        ]);
        expect(h.rewards.whereType<BadgeReward>(), isEmpty);
      },
    );

    test(
      'what was celebrated stays seen after a restart, until sign-out',
      () async {
        final at = DateTime(2026, 12, 23, 9, 59);
        final first = _Harness(prefs);
        await first.load(const []);
        await first.load([for (var i = 0; i < 4; i++) _s(at)]);
        expect(first.rewards, isNotEmpty);
        first.dispose();

        final again = _Harness(prefs)..now = DateTime(2026, 12, 23, 10, 5);
        addTearDown(again.dispose);
        await again.load([for (var i = 0; i < 4; i++) _s(at)]);
        expect(again.rewards, isEmpty);

        again.container.read(rewardsProvider.notifier).reset();
        expect(prefs.getString('rewardsSeen'), isNull);
      },
    );
  });

  group('reminder planner', () {
    final now = DateTime(2026, 12, 23, 10);

    test('one a day for a week, from today if it is still ahead', () {
      final t = ReminderPlanner.times(
        now: now,
        minutes: 19 * 60,
        studiedToday: false,
      );
      expect(t, hasLength(ReminderPlanner.days));
      expect(t.first, DateTime(2026, 12, 23, 19));
      expect(t.last, DateTime(2026, 12, 29, 19));
    });

    test('skips today once studied or once the time has passed', () {
      expect(
        ReminderPlanner.times(
          now: now,
          minutes: 19 * 60,
          studiedToday: true,
        ).first,
        DateTime(2026, 12, 24, 19),
      );
      expect(
        ReminderPlanner.times(
          now: now,
          minutes: 8 * 60,
          studiedToday: false,
        ).first,
        DateTime(2026, 12, 24, 8),
      );
    });
  });

  group('reminder controller', () {
    test('schedules the week with the right texts', () async {
      final h = _Harness(prefs);
      addTearDown(h.dispose);
      await h.load([_s(DateTime(2026, 12, 22, 18))]);
      await h.container.read(reminderControllerProvider).apply();

      final slots = h.reminders.slots;
      expect(slots, hasLength(7));
      expect(slots.first.id, ReminderPlanner.firstId);
      expect(slots.first.at, DateTime(2026, 12, 23, 19));
      expect(slots.first.title, 'Your TOEFL session is ready');
      expect(slots.first.body, contains('1-day streak'));
      expect(slots[1].body, contains('30 min'));
    });

    test('counts down in the last two weeks before the exam', () async {
      await prefs.setString('examDate', '2026-12-26');
      final h = _Harness(prefs);
      addTearDown(h.dispose);
      await h.load(const []);
      await h.container.read(reminderControllerProvider).apply();

      final bodies = [for (final s in h.reminders.slots) s.body];
      expect(bodies[0], contains('3 days'));
      expect(bodies[2], startsWith('Exam tomorrow'));
      expect(bodies[3], startsWith('Exam day'));
      expect(bodies[4], isNot(contains('Exam')));
    });

    test('nothing is scheduled when turned off or signed out', () async {
      await prefs.setBool('reminderOn', false);
      final off = _Harness(prefs);
      addTearDown(off.dispose);
      off.reminders.slots = [
        ReminderSlot(id: 1, at: DateTime(2026), title: '', body: ''),
      ];
      await off.load(const []);
      await off.container.read(reminderControllerProvider).apply();
      expect(off.reminders.slots, isEmpty);

      await prefs.setBool('reminderOn', true);
      final out = _Harness(prefs, signedIn: false);
      addTearDown(out.dispose);
      out.reminders.slots = off.reminders.slots;
      await out.load(const []);
      await out.container.read(reminderControllerProvider).apply();
      expect(out.reminders.slots, isEmpty);
    });

    test('asks for the permission only once', () async {
      final h = _Harness(prefs);
      addTearDown(h.dispose);
      await h.load(const []);
      final c = h.container.read(reminderControllerProvider);
      await c.start();
      await c.start();
      expect(h.reminders.permissionAsks, 1);
    });
  });
}
