import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../domain/objective_scoring.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import 'speaking_kit.dart';
import 'task_kit.dart';

/// Listen and Repeat: hear a sentence, then say it back.
class RepeatView extends ConsumerStatefulWidget {
  const RepeatView({super.key, required this.content, required this.args});
  final RepeatContent content;
  final TaskViewArgs args;

  @override
  ConsumerState<RepeatView> createState() => _RepeatViewState();
}

class _RepeatViewState extends ConsumerState<RepeatView> with SpeakingTurns {
  List<String> get _sentences => widget.content.set.sentences;
  late final List<String> _heard = List.filled(_sentences.length, '');
  int _index = 0;
  bool _started = false;
  RepeatScore? _result;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    prepareRecognizer();
  }

  @override
  void dispose() {
    disposeTurns();
    super.dispose();
  }

  Future<void> _runTurn() async {
    setState(() {
      _started = true;
      _result = null;
    });
    final sentence = _sentences[_index];
    await say(sentence, clip: widget.content.set.audioAt(_index));
    if (!mounted) return;
    await record(RepeatSet.answerSeconds(sentence), _onAnswer);
  }

  void _onAnswer(String text, int _) {
    _heard[_index] = text;
    if (widget.args.guided) {
      setState(
        () => _result = ObjectiveScoring.scoreRepeat(_sentences[_index], text),
      );
    } else {
      _advance();
    }
  }

  void _advance() {
    if (_index == _sentences.length - 1) {
      _finish();
      return;
    }
    setState(() {
      _index++;
      _result = null;
    });
    _runTurn();
  }

  void _finish() {
    if (_finished) return;
    _finished = true;
    final scores = [
      for (var i = 0; i < _sentences.length; i++)
        ObjectiveScoring.scoreRepeat(_sentences[i], _heard[i]),
    ];
    final total = scores.fold<int>(0, (n, s) => n + s.score);
    widget.args.onDone(
      TaskOutcome(
        record: objectiveRecord(
          widget.content,
          correct: total,
          total: _sentences.length * 5,
          missed: [
            for (final s in scores)
              if (s.score < 4)
                s.score <= 1
                    ? Blocker.intelligibility
                    : Blocker.detailComprehension,
          ],
        ),
        review: [
          for (var i = 0; i < _sentences.length; i++)
            ReviewItem(
              prompt: _sentences[i],
              correct: scores[i].score >= 4,
              yourAnswer: _heard[i].isEmpty ? null : _heard[i],
              correctAnswer: _sentences[i],
              explanation: scores[i].missingWords.isEmpty
                  ? null
                  : '${context.l10n.missingWords}: ${scores[i].missingWords.join(', ')}',
              blocker: Blocker.intelligibility,
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final set = widget.content.set;
    return TaskFrame(
      badge: widget.args.badge,
      onQuit: widget.args.onQuit,
      bottom: _bottom(context),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          TaskIntro(
            type: TaskType.listenAndRepeat,
            instruction: l.repeatInstruction,
          ),
          const SizedBox(height: Space.md),
          Text(
            set.scenario,
            textDirection: TextDirection.ltr,
            style: context.text.bodyMedium,
          ),
          const SizedBox(height: Space.md),
          Text(
            l.sentenceOf(_index + 1, _sentences.length),
            style: monoStyle(
              context,
              size: 12,
              color: context.colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: Space.sm),
          ThinProgress(
            value: (_index + (_result != null ? 1 : 0)) / _sentences.length,
            color: context.brand.royal,
          ),
          const SizedBox(height: Space.lg),
          if (recognizerReady == false)
            RecognizerError(
              onRetry: prepareRecognizer,
              onSkip: widget.args.skip,
            )
          else if (recognizerReady == null)
            Padding(
              padding: const EdgeInsets.all(Space.xl),
              child: Text(
                context.l10n.micStarting,
                textAlign: TextAlign.center,
                style: context.text.bodyLarge,
              ),
            )
          else ...[
            RecorderPanel(
              recording: recording,
              speaking: speaking,
              liveText: liveText,
              clock: answerClock,
              onStop: finishRecording,
            ),
            if (_result != null) ...[
              const SizedBox(height: Space.md),
              _resultCard(context, _result!),
            ],
          ],
        ],
      ),
    );
  }

  Widget? _bottom(BuildContext context) {
    final l = context.l10n;
    if (recognizerReady != true) return null;
    if (!_started) {
      return BottomActions(
        children: [
          FilledButton.icon(
            onPressed: _runTurn,
            icon: const Icon(Icons.play_arrow_rounded),
            label: Text(l.actionStart),
          ),
        ],
      );
    }
    if (_result != null) {
      return BottomActions(
        children: [
          OutlinedButton(onPressed: _runTurn, child: Text(l.actionRetry)),
          FilledButton(
            onPressed: _advance,
            child: Text(
              _index == _sentences.length - 1 ? l.seeResults : l.actionNext,
            ),
          ),
        ],
      );
    }
    return null;
  }

  Widget _resultCard(BuildContext context, RepeatScore r) {
    final l = context.l10n;
    final good = r.score >= 4;
    return AppCard(
      borderColor: good ? context.brand.success : context.brand.amber,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  _sentences[_index],
                  textDirection: TextDirection.ltr,
                  style: context.text.titleMedium,
                ),
              ),
              const SizedBox(width: Space.sm),
              good
                  ? Pill.success(context, l.repeatScore(r.score.toString()))
                  : Pill.amber(context, l.repeatScore(r.score.toString())),
            ],
          ),
          const SizedBox(height: Space.md),
          Text(l.weHeard, style: context.text.labelMedium),
          Text(
            _heard[_index].isEmpty ? l.nothingHeard : _heard[_index],
            textDirection: TextDirection.ltr,
            style: context.text.bodyMedium?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          if (r.missingWords.isNotEmpty) ...[
            const SizedBox(height: Space.sm),
            Text(l.missingWords, style: context.text.labelMedium),
            const SizedBox(height: Space.xs),
            Wrap(
              spacing: Space.xs,
              runSpacing: Space.xs,
              children: [
                for (final w in r.missingWords) Pill.amber(context, w),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
