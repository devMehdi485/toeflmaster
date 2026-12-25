import 'models.dart';
import 'score_mapper.dart';

/// The stages of a program, from the first day to the exam.
enum ProgramPhase {
  /// Guided practice on the weakest skills and their blockers.
  foundations,

  /// More timed work, both weak skills, the blockers that keep coming back.
  strengthening,

  /// Timed sections in every skill, as on exam day.
  simulation,

  /// The last week: short timed sections and reviews, a light day before
  /// the exam.
  finalStretch,
}

/// One week of the program.
class ProgramWeek {
  const ProgramWeek({
    required this.number,
    required this.start,
    required this.end,
    required this.phase,
    required this.focus,
  });

  /// 1 for the first week.
  final int number;

  /// First and last day (dates at midnight, both included).
  final DateTime start;
  final DateTime end;
  final ProgramPhase phase;

  /// The skill this week works on most.
  final Skill focus;

  int get days => end.difference(start).inDays + 1;

  bool contains(DateTime day) => !day.isBefore(start) && !day.isAfter(end);
}

/// The learner's program, from the day it was made to the exam date.
///
/// It is a pure function of its inputs (see [StudyProgram.build]), so it
/// is recomputed whenever the results, the goal or the date change, and is
/// the same on every phone.
class StudyProgram {
  const StudyProgram._({
    required this.start,
    required this.end,
    required this.examDate,
    required this.today,
    required this.targetBand,
    required this.currentBand,
    required this.dailyMinutes,
    required this.weeks,
  });

  /// Weeks shown when there is no exam date yet; the program grows by four
  /// weeks whenever the learner gets within two weeks of its end.
  static const openWeeks = 8;

  /// Band gained per week above which the goal is called ambitious.
  static const ambitiousPace = 0.25;

  final DateTime start;

  /// The exam date, or the end of the open program.
  final DateTime end;
  final DateTime? examDate;
  final DateTime today;
  final double targetBand;

  /// Overall band from the latest results; null before any result.
  final double? currentBand;
  final int dailyMinutes;
  final List<ProgramWeek> weeks;

  static DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

  /// Builds the program.
  ///
  /// - [start]: the day the program was made (the goal was set).
  /// - [examDate]: optional; without it the program is open-ended.
  /// - [bands]: the latest band per skill; the weakest skills, compared
  ///   with [targetBand], get the most weeks.
  static StudyProgram build({
    required DateTime start,
    required DateTime? examDate,
    required double targetBand,
    required Map<Skill, double> bands,
    required int dailyMinutes,
    required DateTime today,
  }) {
    final first = _day(start);
    final now = _day(today);
    final exam = examDate == null ? null : _day(examDate);
    final hasExam = exam != null && !exam.isBefore(first);

    // Week boundaries. With an exam date they are counted back from it, so
    // the last week ends on exam day and the first one may be shorter.
    final ranges = <(DateTime, DateTime)>[];
    if (hasExam) {
      var end = exam;
      while (!end.isBefore(first)) {
        final begin = end.subtract(const Duration(days: 6));
        ranges.insert(0, (begin.isBefore(first) ? first : begin, end));
        end = begin.subtract(const Duration(days: 1));
      }
    } else {
      final elapsedWeeks = now.isBefore(first)
          ? 0
          : now.difference(first).inDays ~/ 7;
      var count = openWeeks;
      while (count - elapsedWeeks <= 2) {
        count += 4;
      }
      for (var i = 0; i < count; i++) {
        final begin = first.add(Duration(days: 7 * i));
        ranges.add((begin, begin.add(const Duration(days: 6))));
      }
    }

    final phases = _phases(ranges.length, hasExam: hasExam);
    final focus = _focusPerWeek(ranges.length, bands, targetBand);
    final weeks = [
      for (var i = 0; i < ranges.length; i++)
        ProgramWeek(
          number: i + 1,
          start: ranges[i].$1,
          end: ranges[i].$2,
          phase: phases[i],
          focus: focus[i],
        ),
    ];
    return StudyProgram._(
      start: first,
      end: ranges.last.$2,
      examDate: hasExam ? exam : null,
      today: now,
      targetBand: targetBand,
      currentBand: bands.isEmpty ? null : ScoreMapper.overallBand(bands),
      dailyMinutes: dailyMinutes,
      weeks: weeks,
    );
  }

  /// Phase of each week. With an exam date: the last week is the final
  /// stretch, the two before it simulations, and the weeks before those
  /// are split between foundations (the first 45 %) and strengthening.
  /// Without one: three weeks of foundations, then strengthening.
  static List<ProgramPhase> _phases(int count, {required bool hasExam}) {
    if (!hasExam) {
      return [
        for (var i = 0; i < count; i++)
          i < 3 ? ProgramPhase.foundations : ProgramPhase.strengthening,
      ];
    }
    final out = List.filled(count, ProgramPhase.strengthening);
    out[count - 1] = ProgramPhase.finalStretch;
    for (var i = count - 3; i < count - 1; i++) {
      if (i >= 0) out[i] = ProgramPhase.simulation;
    }
    final before = count - 3;
    if (before >= 2) {
      final foundations = (before * 0.45).floor().clamp(1, before - 1);
      for (var i = 0; i < foundations; i++) {
        out[i] = ProgramPhase.foundations;
      }
    }
    return out;
  }

  /// The focus skill of each week: skills further from the target get
  /// proportionally more weeks (highest averages method), never the same
  /// skill three weeks running.
  static List<Skill> _focusPerWeek(
    int count,
    Map<Skill, double> bands,
    double target,
  ) {
    double weight(Skill s) {
      final gap = target - (bands[s] ?? 1.0);
      return gap < 0.25 ? 0.25 : gap;
    }

    final given = {for (final s in Skill.values) s: 0};
    final out = <Skill>[];
    for (var i = 0; i < count; i++) {
      final ranked = Skill.values.toList()
        ..sort((a, b) {
          final cmp = (weight(b) / (given[b]! + 1)).compareTo(
            weight(a) / (given[a]! + 1),
          );
          return cmp != 0 ? cmp : a.index.compareTo(b.index);
        });
      var pick = ranked.first;
      final twice =
          out.length >= 2 &&
          out[out.length - 1] == pick &&
          out[out.length - 2] == pick;
      if (twice) pick = ranked[1];
      given[pick] = given[pick]! + 1;
      out.add(pick);
    }
    return out;
  }

  /// The week holding [today], or the first or last one outside the range.
  ProgramWeek get currentWeek {
    for (final w in weeks) {
      if (w.contains(today)) return w;
    }
    return today.isBefore(start) ? weeks.first : weeks.last;
  }

  ProgramPhase get phase => currentWeek.phase;

  /// The phases this program goes through, in order.
  List<ProgramPhase> get phases => [
    for (final p in ProgramPhase.values)
      if (weeks.any((w) => w.phase == p)) p,
  ];

  /// First and last day of [phase] in this program, or null.
  (DateTime, DateTime)? rangeOf(ProgramPhase phase) {
    final inPhase = weeks.where((w) => w.phase == phase).toList();
    if (inPhase.isEmpty) return null;
    return (inPhase.first.start, inPhase.last.end);
  }

  /// Days left until the exam (0 on exam day), or null without a date.
  int? get daysToExam => examDate?.difference(today).inDays;

  /// Share of the program behind us, 0–1.
  double get elapsed {
    final total = end.difference(start).inDays + 1;
    final done = today.difference(start).inDays;
    return (done / total).clamp(0.0, 1.0);
  }

  /// Bands still to gain overall; zero or less once the target is reached.
  double? get gap => currentBand == null ? null : targetBand - currentBand!;

  /// Weeks from the current one to the end, the current one included.
  int get weeksLeft => weeks.length - currentWeek.number + 1;

  /// The target needs more than [ambitiousPace] a week.
  bool get ambitious {
    final g = gap;
    return examDate != null && g != null && g / weeksLeft > ambitiousPace;
  }
}
