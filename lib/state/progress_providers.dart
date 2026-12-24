import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/gamification.dart';
import '../domain/models.dart';
import 'providers.dart';

/// Whether a diagnostic was ever completed (synced like sessions).
final diagnosticDoneProvider = StreamProvider<bool>(
  (ref) => ref
      .watch(databaseProvider)
      .watchDiagnostics()
      .map((list) => list.isNotEmpty),
);

/// The clock, replaceable in tests.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

/// XP, level, tiers, streak, daily goal and badges. Null until the history
/// has loaded.
final progressProvider = Provider<ProgressSnapshot?>((ref) {
  final sessions = ref.watch(sessionsProvider).value;
  if (sessions == null) return null;
  return ProgressSnapshot(
    sessions: sessions,
    diagnosticDone: ref.watch(diagnosticDoneProvider).value ?? false,
    sessionMinutes: ref.watch(settingsProvider.select((s) => s.sessionMinutes)),
    now: ref.watch(clockProvider)(),
  );
});

/// Days left before the exam (0 on the day), or null when no date is set or
/// it has passed.
final examCountdownProvider = Provider<int?>((ref) {
  final exam = ref.watch(settingsProvider.select((s) => s.examDate));
  if (exam == null) return null;
  final now = ref.watch(clockProvider)();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(exam.year, exam.month, exam.day);
  final left = day.difference(today).inDays;
  return left < 0 ? null : left;
});

/// Within two weeks of the exam: sessions are timed and the plan leans on
/// timed sections.
final intensiveModeProvider = Provider<bool>((ref) {
  final left = ref.watch(examCountdownProvider);
  return left != null && left <= 14;
});

// ---- Rewards ----------------------------------------------------------------

sealed class Reward {
  const Reward();

  /// Which one leads when several come at once.
  int get rank => switch (this) {
    LevelReward() => 0,
    TierReward() => 1,
    BadgeReward() => 2,
    GoalReward() => 3,
  };
}

class LevelReward extends Reward {
  const LevelReward(this.level);
  final int level;
}

class TierReward extends Reward {
  const TierReward(this.skill, this.tier);
  final Skill skill;
  final MasteryTier tier;
}

class BadgeReward extends Reward {
  const BadgeReward(this.badge);
  final BadgeId badge;
}

class GoalReward extends Reward {
  const GoalReward(this.xp);
  final int xp;
}

/// What has already been celebrated, kept on the phone.
class _Seen {
  _Seen({
    required this.level,
    required this.tiers,
    required this.badges,
    required this.goalDay,
  });

  factory _Seen.of(ProgressSnapshot p, String today) => _Seen(
    level: p.level,
    tiers: {for (final s in Skill.values) s: p.tier(s)},
    badges: {...p.badges},
    goalDay: p.goalReached ? today : null,
  );

  factory _Seen.fromJson(Map<String, dynamic> j) => _Seen(
    level: j['level'] as int,
    tiers: {
      for (final e in (j['tiers'] as Map<String, dynamic>).entries)
        ?Skill.values.asNameMap()[e.key]:
            MasteryTier.values.asNameMap()[e.value] ?? MasteryTier.foundations,
    },
    badges: {
      for (final b in (j['badges'] as List).cast<String>())
        ?BadgeId.values.asNameMap()[b],
    },
    goalDay: j['goalDay'] as String?,
  );

  int level;
  Map<Skill, MasteryTier> tiers;
  Set<BadgeId> badges;
  String? goalDay;

  Map<String, dynamic> toJson() => {
    'level': level,
    'tiers': {for (final e in tiers.entries) e.key.name: e.value.name},
    'badges': [for (final b in badges) b.name],
    'goalDay': goalDay,
  };
}

/// Queues what the learner just earned: a level, a mastery tier, a badge or
/// the daily goal. Only progress made on this phone a moment ago is
/// celebrated: history arriving from another phone, or loaded at first
/// launch, is marked as seen silently.
class RewardsNotifier extends Notifier<List<Reward>> {
  static const _key = 'rewardsSeen';

  /// How recent the newest session must be for its rewards to show.
  static const fresh = Duration(minutes: 10);

  _Seen? _seen;

  @override
  List<Reward> build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final raw = prefs.getString(_key);
    if (raw != null) {
      try {
        _seen = _Seen.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      } catch (_) {}
    }
    ref.listen(progressProvider, (_, p) {
      if (p != null) _update(p);
    }, fireImmediately: true);
    return const [];
  }

  String _today() {
    final n = ref.read(clockProvider)();
    return '${n.year}-${n.month}-${n.day}';
  }

  bool _justNow() {
    final sessions = ref.read(sessionsProvider).value;
    if (sessions == null || sessions.isEmpty) return false;
    final newest = sessions
        .map((s) => s.createdAt)
        .reduce((a, b) => a.isAfter(b) ? a : b);
    return ref.read(clockProvider)().difference(newest) < fresh;
  }

  void _update(ProgressSnapshot p) {
    final today = _today();
    final seen = _seen;
    if (seen == null || !_justNow()) {
      _save(_Seen.of(p, today)..badges.addAll(seen?.badges ?? const {}));
      return;
    }
    final out = <Reward>[];
    if (p.level > seen.level) out.add(LevelReward(p.level));
    for (final s in Skill.values) {
      final tier = p.tier(s);
      if (tier.index > (seen.tiers[s] ?? MasteryTier.foundations).index) {
        out.add(TierReward(s, tier));
      }
    }
    for (final b in BadgeId.values) {
      if (p.badges.contains(b) && !seen.badges.contains(b)) {
        out.add(BadgeReward(b));
      }
    }
    if (p.goalReached && seen.goalDay != today) out.add(GoalReward(p.todayXp));
    _save(
      _Seen(
        level: p.level > seen.level ? p.level : seen.level,
        tiers: {
          for (final s in Skill.values)
            s: p.tier(s).index > (seen.tiers[s]?.index ?? 0)
                ? p.tier(s)
                : seen.tiers[s] ?? MasteryTier.foundations,
        },
        badges: {...seen.badges, ...p.badges},
        goalDay: p.goalReached ? today : seen.goalDay,
      ),
    );
    if (out.isNotEmpty) state = [...state, ...out];
  }

  void _save(_Seen seen) {
    _seen = seen;
    ref
        .read(sharedPreferencesProvider)
        .setString(_key, jsonEncode(seen.toJson()));
  }

  /// Removes the first [count] rewards, once they are on screen.
  void shown([int count = 1]) {
    if (state.isNotEmpty) state = state.sublist(count.clamp(0, state.length));
  }

  /// Forgets everything (sign-out).
  void reset() {
    _seen = null;
    ref.read(sharedPreferencesProvider).remove(_key);
    state = const [];
  }
}

final rewardsProvider = NotifierProvider<RewardsNotifier, List<Reward>>(
  RewardsNotifier.new,
);
