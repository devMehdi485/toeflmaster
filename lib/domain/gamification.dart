import 'dart:math' as math;

import 'models.dart';
import 'score_mapper.dart';

/// Experience, levels, mastery tiers, the daily goal, the streak and the
/// badges, all derived from the session history.
///
/// Nothing here is stored: the sessions are synced, so a learner sees the
/// same XP and badges on every phone. The rules reward effort and harder
/// work, never punish: tiers never go down, and one missed day a week does
/// not break the streak.
abstract final class Gamification {
  // ---- Experience -----------------------------------------------------------

  /// XP for one finished task: a base for the effort (Writing and Speaking
  /// tasks take longest), up to 20 more for accuracy, and +10 % per level
  /// above the first. From 10 XP (a short task with nothing right, level 1)
  /// to 70 XP (a perfect Writing task at level 5).
  static int xpFor(SessionRecord s) {
    final effort = s.type.isCoached
        ? 30
        : switch (s.type) {
            TaskType.readAcademicPassage || TaskType.listenAcademicTalk => 15,
            _ => 10,
          };
    final level = s.level.clamp(1, 5);
    return ((effort + 20 * s.accuracy.clamp(0.0, 1.0)) *
            (1 + 0.1 * (level - 1)))
        .round();
  }

  static int totalXp(Iterable<SessionRecord> sessions) =>
      sessions.fold(0, (n, s) => n + xpFor(s));

  static Map<Skill, int> xpBySkill(Iterable<SessionRecord> sessions) {
    final out = {for (final s in Skill.values) s: 0};
    for (final s in sessions) {
      out[s.skill] = out[s.skill]! + xpFor(s);
    }
    return out;
  }

  // ---- Overall level --------------------------------------------------------

  /// XP needed to reach [level]: 0, 100, 300, 600, 1000… (50·n·(n−1)).
  static int xpForLevel(int level) => 50 * level * (level - 1);

  static int levelFor(int xp) {
    var level = 1;
    while (xpForLevel(level + 1) <= xp) {
      level++;
    }
    return level;
  }

  // ---- Mastery tiers --------------------------------------------------------

  /// XP in a skill needed for each tier.
  static const tierXp = {
    MasteryTier.foundations: 0,
    MasteryTier.intermediate: 150,
    MasteryTier.advanced: 500,
    MasteryTier.expert: 1200,
    MasteryTier.mastery: 2500,
  };

  static MasteryTier tierFor(int skillXp) {
    var tier = MasteryTier.foundations;
    for (final t in MasteryTier.values) {
      if (skillXp >= tierXp[t]!) tier = t;
    }
    return tier;
  }

  /// Share of the way to the next tier (1 at the last tier).
  static double tierProgress(int skillXp) {
    final tier = tierFor(skillXp);
    if (tier == MasteryTier.mastery) return 1;
    final from = tierXp[tier]!;
    final to = tierXp[MasteryTier.values[tier.index + 1]]!;
    return (skillXp - from) / (to - from);
  }

  // ---- Daily goal -----------------------------------------------------------

  /// The day's XP goal follows the time the learner gives: 30 XP for
  /// 10 minutes, 60 for 30 minutes, 120 for an hour.
  static int dailyGoal(int sessionMinutes) => switch (sessionMinutes) {
    <= 10 => 30,
    <= 30 => 60,
    _ => 120,
  };

  static int xpOn(Iterable<SessionRecord> sessions, DateTime day) => sessions
      .where((s) => _sameDay(s.createdAt, day))
      .fold(0, (n, s) => n + xpFor(s));

  /// Days whose XP reached the goal of [sessionMinutes].
  static int goalDays(Iterable<SessionRecord> sessions, int sessionMinutes) {
    final byDay = <DateTime, int>{};
    for (final s in sessions) {
      final d = _day(s.createdAt);
      byDay[d] = (byDay[d] ?? 0) + xpFor(s);
    }
    final goal = dailyGoal(sessionMinutes);
    return byDay.values.where((xp) => xp >= goal).length;
  }

  // ---- Streak ---------------------------------------------------------------

  /// Days in a row with at least one session, ending today or yesterday.
  /// One missed day per calendar week (Monday to Sunday) is a rest day: it
  /// does not count, but it does not break the streak either.
  static int streak(Iterable<DateTime> sessionDates, DateTime now) {
    final days = {for (final d in sessionDates) _day(d)};
    final today = _day(now);
    // Today still counts as open: the run may end yesterday, or even the
    // day before if yesterday was the week's rest day.
    final start = days.contains(today) ? today : _prev(today);
    return _runEndingAt(days, start, leadingRest: !days.contains(today));
  }

  /// The longest streak ever, with the same rest-day rule.
  static int bestStreak(Iterable<DateTime> sessionDates) {
    final days = {for (final d in sessionDates) _day(d)};
    var best = 0;
    for (final d in days) {
      best = math.max(best, _runEndingAt(days, d));
    }
    return best;
  }

  /// Counts active days backwards from [end], skipping at most one missed
  /// day per calendar week when the day before it was active. With
  /// [leadingRest], [end] itself may be that missed day.
  static int _runEndingAt(
    Set<DateTime> days,
    DateTime end, {
    bool leadingRest = false,
  }) {
    var count = 0;
    var cursor = end;
    final restUsed = <int>{};
    while (true) {
      if (days.contains(cursor)) {
        count++;
        cursor = _prev(cursor);
        continue;
      }
      final week = _weekKey(cursor);
      final before = _prev(cursor);
      final bridgeable = count > 0 || (leadingRest && cursor == end);
      if (bridgeable && !restUsed.contains(week) && days.contains(before)) {
        restUsed.add(week);
        cursor = before;
        continue;
      }
      return count;
    }
  }

  // ---- Badges ---------------------------------------------------------------

  /// The badges earned by this history.
  static Set<BadgeId> badges({
    required List<SessionRecord> sessions,
    required bool diagnosticDone,
    required int sessionMinutes,
  }) {
    final xp = totalXp(sessions);
    final bySkill = xpBySkill(sessions);
    final tiers = bySkill.values.map(tierFor).toList();
    final best = bestStreak(sessions.map((s) => s.createdAt));
    final overall = ScoreMapper.overallBand(_currentBands(sessions));
    return {
      if (sessions.isNotEmpty) BadgeId.firstSteps,
      if (diagnosticDone) BadgeId.diagnostic,
      if (Skill.values.every((k) => sessions.any((s) => s.skill == k)))
        BadgeId.allSkills,
      if (best >= 3) BadgeId.streak3,
      if (best >= 7) BadgeId.streak7,
      if (best >= 30) BadgeId.streak30,
      if (sessions.any((s) => s.maxPoints >= 5 && s.points >= s.maxPoints))
        BadgeId.flawless,
      if (sessions.where((s) => s.type.isCoached).length >= 10)
        BadgeId.coached10,
      if (xp >= 1000) BadgeId.xp1000,
      if (xp >= 5000) BadgeId.xp5000,
      if (tiers.any((t) => t.index >= MasteryTier.advanced.index))
        BadgeId.advanced,
      if (tiers.contains(MasteryTier.mastery)) BadgeId.mastery,
      if (overall >= 4.0) BadgeId.band4,
      if (overall >= 5.0) BadgeId.band5,
      if (goalDays(sessions, sessionMinutes) >= 7) BadgeId.goal7,
    };
  }

  /// Mean band of the latest three sessions per skill, all four skills
  /// needed (otherwise 0).
  static Map<Skill, double> _currentBands(List<SessionRecord> sessions) {
    final out = <Skill, double>{};
    for (final skill in Skill.values) {
      final recent = sessions.where((s) => s.skill == skill).toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      if (recent.isEmpty) return const {};
      final top = recent.take(3);
      out[skill] = top.map((s) => s.band).reduce((a, b) => a + b) / top.length;
    }
    return out;
  }

  // ---- Dates ----------------------------------------------------------------

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);
  static DateTime _prev(DateTime d) => DateTime(d.year, d.month, d.day - 1);
  static DateTime _mondayOf(DateTime d) =>
      DateTime(d.year, d.month, d.day - (d.weekday - 1));
  static int _weekKey(DateTime d) {
    final m = _mondayOf(d);
    return m.year * 10000 + m.month * 100 + m.day;
  }

  static bool _sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}

/// Per-skill mastery, earned with that skill's XP. Never goes down.
enum MasteryTier { foundations, intermediate, advanced, expert, mastery }

/// The badges, sober and academic.
enum BadgeId {
  firstSteps,
  diagnostic,
  allSkills,
  streak3,
  streak7,
  streak30,
  flawless,
  coached10,
  xp1000,
  xp5000,
  advanced,
  mastery,
  band4,
  band5,
  goal7,
}

/// Everything the progress screens show, computed once per change.
class ProgressSnapshot {
  ProgressSnapshot({
    required List<SessionRecord> sessions,
    required bool diagnosticDone,
    required this.sessionMinutes,
    required DateTime now,
  }) : xp = Gamification.totalXp(sessions),
       skillXp = Gamification.xpBySkill(sessions),
       todayXp = Gamification.xpOn(sessions, now),
       streak = Gamification.streak(sessions.map((s) => s.createdAt), now),
       studiedToday = sessions.any(
         (s) =>
             s.createdAt.year == now.year &&
             s.createdAt.month == now.month &&
             s.createdAt.day == now.day,
       ),
       badges = Gamification.badges(
         sessions: sessions,
         diagnosticDone: diagnosticDone,
         sessionMinutes: sessionMinutes,
       );

  final int sessionMinutes;
  final int xp;
  final Map<Skill, int> skillXp;
  final int todayXp;
  final int streak;
  final bool studiedToday;
  final Set<BadgeId> badges;

  int get level => Gamification.levelFor(xp);
  int get levelStartXp => Gamification.xpForLevel(level);
  int get nextLevelXp => Gamification.xpForLevel(level + 1);
  double get levelProgress =>
      (xp - levelStartXp) / (nextLevelXp - levelStartXp);

  int get dailyGoal => Gamification.dailyGoal(sessionMinutes);
  bool get goalReached => todayXp >= dailyGoal;
  double get goalProgress => (todayXp / dailyGoal).clamp(0.0, 1.0);

  MasteryTier tier(Skill skill) => Gamification.tierFor(skillXp[skill] ?? 0);
  double tierProgress(Skill skill) =>
      Gamification.tierProgress(skillXp[skill] ?? 0);
}
