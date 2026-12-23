import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import 'task_kit.dart';
import '../../ui/english.dart';

/// Build a Sentence: tap the chunks in order to complete the reply.
class BuildSentenceView extends StatefulWidget {
  const BuildSentenceView({
    super.key,
    required this.content,
    required this.args,
  });
  final BuildSentenceContent content;
  final TaskViewArgs args;

  @override
  State<BuildSentenceView> createState() => _BuildSentenceViewState();
}

class _BuildSentenceViewState extends State<BuildSentenceView> {
  List<BuildSentenceItem> get _items => widget.content.items;
  late final List<List<String>> _pools = [
    for (final it in _items) ([...it.answer, ...it.distractors]..shuffle()),
  ];
  late final List<List<int>> _placed = [for (final _ in _items) <int>[]];
  late final List<bool> _checked = List.filled(_items.length, false);
  Countdown? _countdown;
  int _index = 0;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    if (!widget.args.guided) {
      _countdown = Countdown(
        widget.content.seconds,
        onDone: () => _finish(timeUp: true),
      )..start();
    }
  }

  @override
  void dispose() {
    _countdown?.dispose();
    super.dispose();
  }

  List<String> _chunks(int i) => [for (final p in _placed[i]) _pools[i][p]];
  bool _isRight(int i) => _items[i].isCorrect(_chunks(i));

  void _primary() {
    if (widget.args.guided && !_checked[_index]) {
      TaskSounds.checked(context, right: _isRight(_index));
      setState(() => _checked[_index] = true);
      return;
    }
    if (_index == _items.length - 1) {
      _finish();
    } else {
      setState(() => _index++);
    }
  }

  void _finish({bool timeUp = false}) {
    if (_finished) return;
    _finished = true;
    _countdown?.stop();
    var correct = 0;
    final missed = <Blocker>[];
    for (var i = 0; i < _items.length; i++) {
      if (_isRight(i)) {
        correct++;
      } else {
        missed.add(
          _placed[i].isEmpty && timeUp
              ? Blocker.timeManagement
              : Blocker.grammar,
        );
      }
    }
    widget.args.onDone(
      TaskOutcome(
        record: objectiveRecord(
          widget.content,
          correct: correct,
          total: _items.length,
          missed: missed,
        ),
        review: [
          for (var i = 0; i < _items.length; i++)
            ReviewItem(
              prompt: _items[i].prompt,
              correct: _isRight(i),
              yourAnswer: _placed[i].isEmpty ? null : _sentence(i),
              correctAnswer: _items[i].fullAnswer,
              explanation: _items[i].explanation,
              blocker: Blocker.grammar,
            ),
        ],
      ),
    );
  }

  String _sentence(int i) => [_items[i].prefix, ..._chunks(i), _items[i].suffix]
      .where((s) => s.isNotEmpty)
      .join(' ')
      .replaceAll(' .', '.')
      .replaceAll(' ?', '?');

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final item = _items[_index];
    final checked = widget.args.guided && _checked[_index];
    final last = _index == _items.length - 1;
    final placed = _placed[_index];
    return TaskFrame(
      badge: widget.args.badge,
      onQuit: widget.args.onQuit,
      countdown: _countdown,
      bottom: BottomActions(
        children: [
          OutlinedButton(
            onPressed: placed.isEmpty || checked
                ? null
                : () => setState(placed.clear),
            child: Text(l.clearAnswer),
          ),
          FilledButton(
            onPressed:
                widget.args.guided &&
                    !checked &&
                    placed.length < item.answer.length
                ? null
                : _primary,
            child: Text(
              widget.args.guided && !checked
                  ? l.checkAnswer
                  : last
                  ? l.seeResults
                  : l.actionNext,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          TaskIntro(
            type: TaskType.buildSentence,
            instruction: l.buildSentenceInstruction,
          ),
          const SizedBox(height: Space.md),
          Text(
            l.itemOf(_index + 1, _items.length),
            style: monoStyle(
              context,
              size: 12,
              color: context.colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: Space.sm),
          EnglishContent(child: _bubble(context, item.prompt, mine: false)),
          const SizedBox(height: Space.md),
          EnglishContent(child: _answerArea(context, item, checked)),
          const SizedBox(height: Space.xl),
          EnglishContent(
            child: Wrap(
              spacing: Space.sm,
              runSpacing: Space.sm,
              children: [
                for (var p = 0; p < _pools[_index].length; p++)
                  if (!placed.contains(p))
                    ActionChip(
                      label: Text(_pools[_index][p]),
                      onPressed: checked
                          ? null
                          : () => setState(() => placed.add(p)),
                    ),
              ],
            ),
          ),
          if (checked) ...[
            const SizedBox(height: Space.lg),
            ExplanationPanel(
              correct: _isRight(_index),
              explanation: item.explanation,
              correctAnswer: item.fullAnswer,
              blocker: Blocker.grammar,
            ),
          ],
        ],
      ),
    );
  }

  Widget _bubble(BuildContext context, String text, {required bool mine}) {
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 320),
        padding: const EdgeInsets.all(Space.md),
        decoration: BoxDecoration(
          color: mine
              ? context.brand.royalTint
              : context.colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(Radii.lg),
        ),
        child: Text(
          text,
          textDirection: TextDirection.ltr,
          style: context.text.bodyLarge,
        ),
      ),
    );
  }

  Widget _answerArea(
    BuildContext context,
    BuildSentenceItem item,
    bool checked,
  ) {
    final placed = _placed[_index];
    final slots = item.answer.length;
    return Container(
      padding: const EdgeInsets.all(Space.md),
      decoration: BoxDecoration(
        color: context.colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(Radii.lg),
        border: Border.all(
          color: checked
              ? (_isRight(_index)
                    ? context.brand.success
                    : context.colors.error)
              : context.colors.outlineVariant,
        ),
      ),
      child: Wrap(
        spacing: Space.xs,
        runSpacing: Space.sm,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          if (item.prefix.isNotEmpty)
            Text(
              item.prefix,
              textDirection: TextDirection.ltr,
              style: context.text.bodyLarge,
            ),
          for (var s = 0; s < slots; s++)
            if (s < placed.length)
              InputChip(
                label: Text(_pools[_index][placed[s]]),
                backgroundColor: context.brand.royalTint,
                side: BorderSide(color: context.brand.royal),
                onPressed: checked
                    ? null
                    : () => setState(() => placed.removeAt(s)),
              )
            else
              Container(
                width: 56,
                height: 32,
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: context.colors.outline, width: 2),
                  ),
                ),
              ),
          if (item.suffix.isNotEmpty)
            Text(
              item.suffix,
              textDirection: TextDirection.ltr,
              style: context.text.bodyLarge,
            ),
        ],
      ),
    );
  }
}
