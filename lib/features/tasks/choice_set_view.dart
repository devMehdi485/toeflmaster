import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../services/speech_service.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import 'task_kit.dart';
import '../../ui/english.dart';

/// Multiple-choice sets: Read in Daily Life, Read an Academic Passage and
/// every Listening task. Listening scripts are read aloud on the device.
class ChoiceSetView extends ConsumerStatefulWidget {
  const ChoiceSetView({super.key, required this.content, required this.args});
  final ChoiceContent content;
  final TaskViewArgs args;

  @override
  ConsumerState<ChoiceSetView> createState() => _ChoiceSetViewState();
}

class _Item {
  const _Item(this.part, this.question);
  final int part;
  final ChoiceQuestion question;
}

class _ChoiceSetViewState extends ConsumerState<ChoiceSetView> {
  late final List<_Item> _items = [
    for (var p = 0; p < widget.content.sets.length; p++)
      for (final q in widget.content.sets[p].questions) _Item(p, q),
  ];
  late final List<int?> _selected = List.filled(_items.length, null);
  late final List<bool> _checked = List.filled(_items.length, false);
  final Set<int> _heard = {};
  Countdown? _countdown;
  int _index = 0;
  bool _finished = false;

  // Audio state.
  bool _playing = false;
  int? _line;
  double? _clipProgress;
  double _speed = 1.0;
  bool _transcript = false;
  bool _audioError = false;

  bool get _listening => widget.content.type.skill == Skill.listening;
  bool get _guided => widget.args.guided;
  _Item get _item => _items[_index];
  ComprehensionSet get _set => widget.content.sets[_item.part];
  SpeechService get _speech => ref.read(speechServiceProvider);

  @override
  void initState() {
    super.initState();
    if (!_guided) {
      _countdown = Countdown(
        widget.content.seconds,
        onDone: () => _finish(timeUp: true),
      )..start();
    }
  }

  @override
  void dispose() {
    _countdown?.dispose();
    if (_playing) _speech.stopSpeaking();
    super.dispose();
  }

  Future<void> _play() async {
    if (_playing) {
      await _speech.stopSpeaking();
      return;
    }
    final part = _item.part;
    setState(() {
      _playing = true;
      _audioError = false;
    });
    try {
      await _speech.speakLines(
        _set.lines,
        clip: _set.audio,
        speed: _speed,
        onLine: (i) {
          if (mounted) setState(() => _line = i);
        },
        onProgress: (p) {
          if (mounted) setState(() => _clipProgress = p);
        },
      );
    } catch (_) {
      _audioError = true;
    }
    if (!mounted) return;
    setState(() {
      _playing = false;
      _line = null;
      _clipProgress = null;
      _heard.add(part);
    });
  }

  void _select(int option) {
    if (_guided && _checked[_index]) return;
    TaskSounds.select(context);
    setState(() => _selected[_index] = option);
  }

  void _next() {
    if (_guided && !_checked[_index]) {
      TaskSounds.checked(
        context,
        right: _selected[_index] == _items[_index].question.answerIndex,
      );
      setState(() => _checked[_index] = true);
      return;
    }
    if (_index == _items.length - 1) {
      _finish();
      return;
    }
    setState(() => _index++);
  }

  void _previous() {
    if (_index > 0) setState(() => _index--);
  }

  void _finish({bool timeUp = false}) {
    if (_finished) return;
    _finished = true;
    _countdown?.stop();
    if (_playing) _speech.stopSpeaking();
    var correct = 0;
    final missed = <Blocker>[];
    final review = <ReviewItem>[];
    for (var i = 0; i < _items.length; i++) {
      final q = _items[i].question;
      final pick = _selected[i];
      final ok = pick == q.answerIndex;
      if (ok) {
        correct++;
      } else {
        missed.add(pick == null && timeUp ? Blocker.timeManagement : q.blocker);
      }
      review.add(
        ReviewItem(
          prompt: q.prompt,
          correct: ok,
          yourAnswer: pick == null ? null : q.options[pick],
          correctAnswer: q.options[q.answerIndex],
          explanation: q.explanation,
          blocker: q.blocker,
        ),
      );
    }
    widget.args.onDone(
      TaskOutcome(
        record: objectiveRecord(
          widget.content,
          correct: correct,
          total: _items.length,
          missed: missed,
        ),
        review: review,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final needsAudio = _listening && !_heard.contains(_item.part);
    final last = _index == _items.length - 1;
    final checked = _checked[_index];
    final nextLabel = _guided && !checked
        ? l.checkAnswer
        : last
        ? l.seeResults
        : l.actionNext;

    return TaskFrame(
      badge: widget.args.badge,
      onQuit: widget.args.onQuit,
      countdown: _countdown,
      bottom: BottomActions(
        children: [
          OutlinedButton(
            onPressed: _index > 0 && !needsAudio ? _previous : null,
            child: Text(l.actionPrevious),
          ),
          FilledButton(
            onPressed:
                needsAudio || (_guided && !checked && _selected[_index] == null)
                ? null
                : _next,
            child: Text(nextLabel),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          TaskIntro(type: widget.content.type, instruction: _set.context),
          const SizedBox(height: Space.md),
          if (_listening) _audioCard(context) else _passageCard(context),
          const SizedBox(height: Space.md),
          if (needsAudio)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: Space.lg),
              child: Text(
                l.listenFirst,
                textAlign: TextAlign.center,
                style: context.text.bodyMedium?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            )
          else ...[
            _questionCard(context),
            if (_guided && _item.question.hint != null && !checked) ...[
              const SizedBox(height: Space.md),
              HintToggle(key: ValueKey(_index), hint: _item.question.hint!),
            ],
            if (_guided && checked) ...[
              const SizedBox(height: Space.md),
              ExplanationPanel(
                correct: _selected[_index] == _item.question.answerIndex,
                explanation: _item.question.explanation,
                blocker: _item.question.blocker,
              ),
            ],
          ],
        ],
      ),
    );
  }

  Widget _passageCard(BuildContext context) {
    final l = context.l10n;
    final maxHeight = MediaQuery.sizeOf(context).height * 0.38;
    return Material(
      color: context.colors.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Radii.lg),
        side: BorderSide(color: context.colors.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: context.colors.surfaceContainerLow,
            padding: const EdgeInsets.symmetric(
              horizontal: Space.lg,
              vertical: Space.md,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _set.title,
                    textDirection: TextDirection.ltr,
                    style: context.text.titleMedium?.copyWith(
                      fontFamily: 'Jost',
                    ),
                  ),
                ),
                Text(
                  l.levelN(_set.level),
                  style: context.text.labelSmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: Scrollbar(
              child: EnglishContent(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(Space.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (final line in _set.lines)
                        Padding(
                          padding: const EdgeInsets.only(bottom: Space.md),
                          child: Text.rich(
                            TextSpan(
                              children: [
                                if (line.speaker != null)
                                  TextSpan(
                                    text: '${line.speaker}: ',
                                    style: context.text.labelLarge?.copyWith(
                                      color: context.brand.royal,
                                    ),
                                  ),
                                TextSpan(text: line.text),
                              ],
                            ),
                            style: context.text.bodyMedium,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _audioCard(BuildContext context) {
    final l = context.l10n;
    final heard = _heard.contains(_item.part);
    final canPlay = _guided || !heard;
    final lines = _set.lines;
    final progress = _playing && _clipProgress != null
        ? _clipProgress!
        : _playing && _line != null
        ? (_line! + 1) / lines.length
        : heard
        ? 1.0
        : 0.0;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _set.title,
                      textDirection: TextDirection.ltr,
                      style: context.text.titleLarge,
                    ),
                    if (widget.content.sets.length > 1)
                      Text(
                        l.itemOf(_item.part + 1, widget.content.sets.length),
                        style: monoStyle(
                          context,
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              if (_guided)
                PopupMenuButton<double>(
                  tooltip: l.speedLabel(_speed.toString()),
                  initialValue: _speed,
                  onSelected: (v) => setState(() => _speed = v),
                  itemBuilder: (_) => [
                    for (final v in const [0.75, 1.0, 1.25])
                      PopupMenuItem(value: v, child: Text('${v}x')),
                  ],
                  child: Pill(
                    label: '${_speed}x',
                    icon: Icons.speed,
                    mono: true,
                  ),
                ),
            ],
          ),
          const SizedBox(height: Space.lg),
          Row(
            children: [
              IconButton.filled(
                iconSize: 32,
                tooltip: _playing
                    ? l.pauseAudio
                    : (heard ? l.replayAudio : l.playAudio),
                onPressed: canPlay || _playing ? _play : null,
                style: IconButton.styleFrom(
                  backgroundColor: context.brand.royal,
                  foregroundColor: Brand.onRoyal,
                  minimumSize: const Size(56, 56),
                ),
                icon: Icon(
                  _playing
                      ? Icons.stop_rounded
                      : (heard ? Icons.replay : Icons.play_arrow_rounded),
                ),
              ),
              const SizedBox(width: Space.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 6,
                      ),
                    ),
                    const SizedBox(height: Space.xs),
                    Text(
                      _playing
                          ? l.nowPlaying
                          : (heard ? l.audioDone : l.playAudio),
                      style: context.text.labelMedium?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (!_guided) ...[
            const SizedBox(height: Space.md),
            Text(l.listenOnce, style: context.text.bodySmall),
          ],
          if (_audioError) ...[
            const SizedBox(height: Space.md),
            Text(
              l.ttsUnavailable,
              style: context.text.bodySmall?.copyWith(
                color: context.colors.error,
              ),
            ),
          ],
          if (_guided) ...[
            const SizedBox(height: Space.sm),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: () => setState(() => _transcript = !_transcript),
                icon: Icon(
                  _transcript
                      ? Icons.subtitles_off_outlined
                      : Icons.subtitles_outlined,
                ),
                label: Text(_transcript ? l.hideTranscript : l.viewTranscript),
              ),
            ),
            AnimatedSize(
              duration: Motion.surfaceEnter,
              curve: Motion.enterCurve,
              child: _transcript
                  ? EnglishContent(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          for (var i = 0; i < lines.length; i++)
                            Container(
                              width: double.infinity,
                              margin: const EdgeInsets.only(bottom: Space.xs),
                              padding: const EdgeInsets.all(Space.sm),
                              decoration: BoxDecoration(
                                color: i == _line
                                    ? context.brand.royalTint
                                    : null,
                                borderRadius: BorderRadius.circular(Radii.sm),
                              ),
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    if (lines[i].speaker != null)
                                      TextSpan(
                                        text: '${lines[i].speaker}: ',
                                        style: context.text.labelLarge,
                                      ),
                                    TextSpan(text: lines[i].text),
                                  ],
                                ),
                                style: context.text.bodyMedium,
                              ),
                            ),
                        ],
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ],
        ],
      ),
    );
  }

  Widget _questionCard(BuildContext context) {
    final l = context.l10n;
    final q = _item.question;
    final checked = _guided && _checked[_index];
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.questionOf(_index + 1, _items.length),
            style: monoStyle(
              context,
              size: 12,
              color: context.colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: Space.xs),
          Text(
            q.prompt,
            textDirection: TextDirection.ltr,
            style: context.text.titleMedium?.copyWith(fontFamily: 'Jost'),
          ),
          const SizedBox(height: Space.md),
          for (var o = 0; o < q.options.length; o++) ...[
            EnglishContent(
              child: OptionCard(
                letter: optionLetters[o],
                text: q.options[o],
                state: !checked
                    ? (_selected[_index] == o
                          ? OptionState.selected
                          : OptionState.idle)
                    : o == q.answerIndex
                    ? OptionState.correct
                    : _selected[_index] == o
                    ? OptionState.wrong
                    : OptionState.dimmed,
                onTap: checked ? null : () => _select(o),
              ),
            ),
            const SizedBox(height: Space.sm),
          ],
        ],
      ),
    );
  }
}
