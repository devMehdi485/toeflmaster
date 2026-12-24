import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/daily_session.dart';
import '../../domain/models.dart';
import '../../domain/revision_plan.dart';
import '../../services/sound_service.dart';
import '../../state/progress_providers.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import '../tasks/task_kit.dart';
import '../tasks/task_screens.dart';
import 'session_sheet.dart';
import 'session_summary_screen.dart';

/// The daily session: a few exercises chosen for the time the learner has,
/// the day of the plan and their weak points, one after the other.
class SessionFlowScreen extends ConsumerStatefulWidget {
  const SessionFlowScreen({super.key, required this.minutes});
  final int minutes;

  @override
  ConsumerState<SessionFlowScreen> createState() => _SessionFlowScreenState();
}

class _SessionFlowScreenState extends ConsumerState<SessionFlowScreen> {
  List<SessionStep>? _steps;
  List<TaskContent> _content = const [];
  RevisionDay? _day;
  bool _started = false;
  bool _finishing = false;
  int _index = 0;
  final List<SessionResult> _results = [];

  void _prepare() {
    final bank = ref.read(contentBankProvider).value!;
    final levels = ref.read(levelsProvider).value ?? const <Skill, int>{};
    final plan = ref.read(planProvider).value ?? const <RevisionDay>[];
    _day = RevisionPlanner.today(plan);
    final steps = DailySessionPlanner.build(
      minutes: widget.minutes,
      today: _day,
      levels: levels,
      bands: ref.read(bandsProvider),
      intensive: ref.read(intensiveModeProvider),
      minutesOf: DailySessionPlanner.typicalMinutes,
    );
    final seen = {...ref.read(seenIdsProvider)};
    final content = <TaskContent>[];
    for (final s in steps) {
      final c = pickContent(bank, s.type, s.level, seen: seen);
      seen.addAll(c.ids);
      content.add(c);
    }
    _steps = steps;
    _content = content;
  }

  /// Minutes step [i] takes: the official time when timed; in guided
  /// practice, the usual pace with hints and explanations, which is longer.
  int _minutes(int i) => _steps![i].mode == PracticeMode.timed
      ? (_content[i].seconds / 60).ceil()
      : DailySessionPlanner.typicalMinutes(_steps![i].type).ceil();

  /// Minutes the whole session takes, rounded up to 5.
  int get _length {
    final minutes = [for (var i = 0; i < _content.length; i++) _minutes(i)]
        .fold(0, (a, b) => a + b);
    return (minutes / 5).ceil() * 5;
  }

  Future<void> _quit() async {
    if (!await confirmQuit(context) || !mounted) return;
    if (_results.isEmpty) {
      context.pop();
    } else {
      await _finish();
    }
  }

  Future<void> _stepDone(TaskOutcome? outcome) async {
    final record = outcome?.record;
    if (record != null) {
      final id = await ref.read(sessionRecorderProvider).record(record);
      _results.add(SessionResult(type: record.type, id: id, record: record));
    } else if (outcome?.analysisId != null) {
      _results.add(
        SessionResult(
          type: _steps![_index].type,
          analysisId: outcome!.analysisId,
        ),
      );
    }
    if (!mounted) return;
    if (_index < _content.length - 1) {
      setState(() => _index++);
    } else {
      await _finish();
    }
  }

  Future<void> _finish() async {
    if (_finishing) return;
    setState(() => _finishing = true);
    final day = _day;
    if (day != null && _results.isNotEmpty) {
      await ref.read(databaseProvider).markDayDone(day.day);
    }
    if (_results.isNotEmpty) {
      unawaited(ref.read(soundServiceProvider).play(Sfx.moduleDone));
    }
    if (!mounted) return;
    context.pushReplacement(
      '/session/summary',
      extra: SessionSummaryArgs(minutes: widget.minutes, results: _results),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    if (_steps == null) {
      final bank = ref.watch(contentBankProvider);
      final levels = ref.watch(levelsProvider);
      final plan = ref.watch(planProvider);
      if (bank.hasError) {
        return Scaffold(
          appBar: AppBar(),
          body: Center(child: Text(l.loadError)),
        );
      }
      if (!bank.hasValue || !levels.hasValue || !plan.hasValue) {
        return const Scaffold(body: SafeArea(child: WaitingNote()));
      }
      _prepare();
    }
    if (_finishing) {
      return const Scaffold(body: SafeArea(child: WaitingNote()));
    }
    if (!_started) return _brief(context);
    final step = _steps![_index];
    return taskView(
      _content[_index],
      TaskViewArgs(
        mode: step.mode,
        badge:
            '${l.itemOf(_index + 1, _content.length)} • ${l.levelN(_content[_index].level)}',
        onDone: _stepDone,
        onQuit: _quit,
        onSkip: () => _stepDone(null),
      ),
      key: ValueKey(_index),
    );
  }

  /// What the session holds, before it starts.
  Widget _brief(BuildContext context) {
    final l = context.l10n;
    final steps = _steps!;
    final timed = steps.isNotEmpty && steps.first.mode == PracticeMode.timed;
    final intensive = ref.watch(intensiveModeProvider);
    final countdown = ref.watch(examCountdownProvider);
    final day = _day;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.sessionTitle),
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      bottomNavigationBar: BottomActions(
        children: [
          FilledButton.icon(
            onPressed: steps.isEmpty
                ? null
                : () => setState(() => _started = true),
            icon: const Icon(Icons.play_arrow_rounded),
            label: Text(l.actionStart),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          AppCard(
            highlighted: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        sessionFormat(l, widget.minutes),
                        style: context.text.headlineSmall,
                      ),
                    ),
                    Pill.royal(
                      context,
                      timed ? l.modeTimed : l.modeGuided,
                      icon: timed
                          ? Icons.timer_outlined
                          : Icons.school_outlined,
                    ),
                  ],
                ),
                const SizedBox(height: Space.xs),
                Text(
                  l.sessionLength(steps.length, _length),
                  style: figures(
                    context.text.bodyMedium,
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: Space.md),
                Text(
                  sessionFormatHint(l, widget.minutes),
                  style: context.text.bodyMedium,
                ),
                if (day != null) ...[
                  const SizedBox(height: Space.sm),
                  Text(
                    l.sessionFromPlan(day.day, day.skill.label(l)),
                    style: context.text.bodySmall?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
                ],
                if (intensive && countdown != null) ...[
                  const SizedBox(height: Space.sm),
                  Pill.amber(
                    context,
                    '${l.examIn(countdown)} • ${l.intensiveMode}',
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: Space.lg),
          for (final (i, s) in steps.indexed) ...[
            _StepRow(index: i + 1, type: s.type, minutes: _minutes(i)),
            const SizedBox(height: Space.sm),
          ],
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.index,
    required this.type,
    required this.minutes,
  });
  final int index;
  final TaskType type;
  final int minutes;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AppCard(
      padding: const EdgeInsets.symmetric(
        horizontal: Space.lg,
        vertical: Space.md,
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: context.brand.royalTint,
              shape: BoxShape.circle,
            ),
            child: Text(
              '$index',
              style: monoStyle(context, size: 13, color: context.brand.royal),
            ),
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(type.officialName, style: context.text.titleSmall),
                Text(
                  type.skill.label(l),
                  style: context.text.bodySmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Text(
            l.minutesShort(minutes),
            style: figures(
              context.text.labelLarge,
              color: context.colors.onSurfaceVariant,
            ),
          ),
          if (type.isCoached) ...[
            const SizedBox(width: Space.sm),
            Icon(
              Icons.rate_review_outlined,
              size: 18,
              color: context.brand.royal,
            ),
          ],
        ],
      ),
    );
  }
}
