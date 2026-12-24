import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../domain/score_mapper.dart';
import '../../services/sound_service.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import 'build_sentence_view.dart';
import 'choice_set_view.dart';
import 'complete_words_view.dart';
import 'interview_view.dart';
import 'repeat_view.dart';
import 'task_kit.dart';
import 'writing_view.dart';

Widget taskView(TaskContent content, TaskViewArgs args, {Key? key}) =>
    switch (content) {
      CompleteWordsContent() => CompleteWordsView(
        key: key,
        content: content,
        args: args,
      ),
      ChoiceContent() => ChoiceSetView(key: key, content: content, args: args),
      BuildSentenceContent() => BuildSentenceView(
        key: key,
        content: content,
        args: args,
      ),
      WritingContent() => WritingView(key: key, content: content, args: args),
      RepeatContent() => RepeatView(key: key, content: content, args: args),
      InterviewContent() => InterviewView(
        key: key,
        content: content,
        args: args,
      ),
    };

String modeLabel(BuildContext context, PracticeMode mode) =>
    mode == PracticeMode.guided
    ? context.l10n.modeGuided
    : context.l10n.modeTimed;

/// Data passed to the result screen right after a task.
class ResultArgs {
  const ResultArgs({
    required this.review,
    required this.oldLevel,
    required this.newLevel,
    required this.mode,
  });
  final List<ReviewItem> review;
  final int oldLevel;
  final int newLevel;
  final PracticeMode mode;
}

/// Runs one practice task at the learner's level, then stores it.
class TaskHostScreen extends ConsumerStatefulWidget {
  const TaskHostScreen({
    super.key,
    required this.type,
    required this.mode,
    this.planDay,
  });
  final TaskType type;
  final PracticeMode mode;
  final int? planDay;

  @override
  ConsumerState<TaskHostScreen> createState() => _TaskHostScreenState();
}

class _TaskHostScreenState extends ConsumerState<TaskHostScreen> {
  TaskContent? _content;
  int _level = 1;
  bool _saving = false;

  Future<void> _quit() async {
    if (await confirmQuit(context) && mounted) context.pop();
  }

  Future<void> _done(TaskOutcome outcome) async {
    final db = ref.read(databaseProvider);
    final analysis = outcome.analysisId;
    if (analysis != null) {
      // The learner did the day's task; its feedback arrives later.
      if (widget.planDay != null) await db.markDayDone(widget.planDay!);
      if (mounted) context.pushReplacement('/analysis/$analysis');
      return;
    }
    setState(() => _saving = true);
    final record = outcome.record!;
    final id = await ref.read(sessionRecorderProvider).record(record);
    final newLevel = await db.levelOf(widget.type.skill);
    if (widget.planDay != null) await db.markDayDone(widget.planDay!);
    if (!mounted) return;
    unawaited(ref.read(soundServiceProvider).play(Sfx.moduleDone));
    if (record.feedback != null) {
      context.pushReplacement('/feedback/$id');
    } else {
      context.pushReplacement(
        '/result/$id',
        extra: ResultArgs(
          review: outcome.review,
          oldLevel: _level,
          newLevel: newLevel,
          mode: widget.mode,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final bank = ref.watch(contentBankProvider);
    final levels = ref.watch(levelsProvider);
    if (bank.hasError) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text(l.loadError)),
      );
    }
    if (_content == null && bank.hasValue && levels.hasValue) {
      _level = levels.value![widget.type.skill] ?? 1;
      _content = pickContent(
        bank.value!,
        widget.type,
        _level,
        seen: ref.read(seenIdsProvider),
      );
    }
    final content = _content;
    if (content == null || _saving) {
      return const Scaffold(body: SafeArea(child: WaitingNote()));
    }
    return taskView(
      content,
      TaskViewArgs(
        mode: widget.mode,
        badge:
            '${l.levelN(content.level)} • ${modeLabel(context, widget.mode)}',
        onDone: _done,
        onQuit: _quit,
      ),
    );
  }
}

/// Score, level change and answer review for objective tasks.
class ResultScreen extends ConsumerWidget {
  const ResultScreen({super.key, required this.sessionId, this.args});
  final int sessionId;
  final ResultArgs? args;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final session = ref.watch(sessionByIdProvider(sessionId)).value;
    if (session == null) {
      return const Scaffold(body: SafeArea(child: WaitingNote()));
    }
    final a = args;
    final review = a?.review ?? const <ReviewItem>[];
    final points = session.points % 1 == 0
        ? session.points.toInt().toString()
        : session.points.toStringAsFixed(1);
    final max = session.maxPoints.toInt();
    return Scaffold(
      appBar: AppBar(
        title: Text(l.resultsTitle),
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
      ),
      bottomNavigationBar: BottomActions(
        children: [
          OutlinedButton(
            onPressed: () => context.go('/'),
            child: Text(l.backToDashboard),
          ),
          FilledButton(
            onPressed: () => context.pushReplacement(
              '/task/${session.type.name}?mode=${(a?.mode ?? PracticeMode.guided).name}',
            ),
            child: Text(l.practiseAgain),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        session.type.officialName,
                        style: context.text.labelLarge?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    Text(
                      l.pointsOutOf(points, max.toString()),
                      style: monoStyle(context),
                    ),
                  ],
                ),
                const SizedBox(height: Space.sm),
                Text(l.estimatedBand, style: context.text.bodySmall),
                BandFigure(band: session.band),
                const SizedBox(height: Space.sm),
                Wrap(
                  spacing: Space.sm,
                  runSpacing: Space.sm,
                  children: [
                    Pill.amber(context, l.pedagogicalEstimate),
                    Pill.royal(
                      context,
                      l.cefrLevel(
                        ScoreMapper.cefr(session.band).name.toUpperCase(),
                      ),
                    ),
                  ],
                ),
                if (a != null) ...[
                  const Divider(height: Space.xl),
                  Row(
                    children: [
                      Icon(
                        a.newLevel > a.oldLevel
                            ? Icons.trending_up
                            : a.newLevel < a.oldLevel
                            ? Icons.trending_down
                            : Icons.trending_flat,
                        color: a.newLevel > a.oldLevel
                            ? context.brand.success
                            : context.colors.onSurfaceVariant,
                      ),
                      const SizedBox(width: Space.sm),
                      Expanded(
                        child: Text(
                          a.newLevel > a.oldLevel
                              ? l.levelUp(a.newLevel)
                              : a.newLevel < a.oldLevel
                              ? l.levelDown(a.newLevel)
                              : l.levelSame(a.newLevel),
                          style: context.text.bodyMedium,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          if (session.blockers.isNotEmpty) ...[
            const SizedBox(height: Space.md),
            BlockerCard(blocker: session.blockers.first),
          ],
          if (review.isNotEmpty) ...[
            const SizedBox(height: Space.xl),
            SectionTitle(l.reviewAnswers),
            const SizedBox(height: Space.sm),
            if (review.every((r) => r.correct))
              Text(l.allCorrect, style: context.text.bodyMedium)
            else
              for (final r in review) ...[
                ReviewTile(item: r),
                const SizedBox(height: Space.sm),
              ],
          ],
        ],
      ),
    );
  }
}

class BlockerCard extends StatelessWidget {
  const BlockerCard({super.key, required this.blocker, this.title});
  final Blocker blocker;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return HeaderCard(
      icon: Icons.flag_outlined,
      title: title ?? l.blockerLabel(blocker.label(l)),
      accent: context.brand.amber,
      headerBackground: context.brand.amberTint,
      headerForeground: context.brand.amber,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) ...[
            Text(blocker.label(l), style: context.text.titleMedium),
            const SizedBox(height: Space.xs),
          ],
          Text(blocker.tip(l), style: context.text.bodyMedium),
        ],
      ),
    );
  }
}

class ReviewTile extends StatelessWidget {
  const ReviewTile({super.key, required this.item});
  final ReviewItem item;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final accent = item.correct ? context.brand.success : context.colors.error;
    return AppCard(
      padding: const EdgeInsets.all(Space.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            item.correct ? Icons.check_circle : Icons.cancel,
            color: accent,
            size: 20,
          ),
          const SizedBox(width: Space.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.prompt, style: context.text.labelLarge),
                const SizedBox(height: Space.xs),
                Text(
                  '${l.yourAnswer}: ${item.yourAnswer ?? l.noAnswer}',
                  style: context.text.bodyMedium?.copyWith(
                    color: item.correct ? null : context.colors.error,
                  ),
                ),
                if (!item.correct && item.correctAnswer != null)
                  Text(
                    '${l.correctAnswer}: ${item.correctAnswer}',
                    style: context.text.bodyMedium,
                  ),
                if (item.explanation != null && !item.correct) ...[
                  const SizedBox(height: Space.xs),
                  Text(item.explanation!, style: context.text.bodySmall),
                ],
                if (item.blocker != null && !item.correct) ...[
                  const SizedBox(height: Space.xs),
                  Text(
                    l.blockerLabel(item.blocker!.label(l)),
                    style: context.text.labelSmall?.copyWith(
                      color: context.brand.amber,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
