import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../domain/objective_scoring.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import 'task_kit.dart';
import '../../ui/english.dart';

/// Complete the Words: type the missing letters inside the paragraph.
class CompleteWordsView extends StatefulWidget {
  const CompleteWordsView({
    super.key,
    required this.content,
    required this.args,
  });
  final CompleteWordsContent content;
  final TaskViewArgs args;

  @override
  State<CompleteWordsView> createState() => _CompleteWordsViewState();
}

class _CompleteWordsViewState extends State<CompleteWordsView> {
  CompleteWordsItem get _item => widget.content.item;
  late final List<WordGap> _gaps = _item.gaps;
  late final List<TextEditingController> _fields = [
    for (final _ in _gaps) TextEditingController(),
  ];
  late final List<FocusNode> _focus = [for (final _ in _gaps) FocusNode()];
  Countdown? _countdown;
  bool _checked = false;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    if (!widget.args.guided) {
      _countdown = Countdown(
        _item.timeLimitSec,
        onDone: () => _finish(timeUp: true),
      )..start();
    }
  }

  @override
  void dispose() {
    _countdown?.dispose();
    for (final c in _fields) {
      c.dispose();
    }
    for (final f in _focus) {
      f.dispose();
    }
    super.dispose();
  }

  bool _isRight(int i) =>
      _fields[i].text.trim().toLowerCase() == _gaps[i].missing.toLowerCase();

  void _primary() {
    if (widget.args.guided && !_checked) {
      FocusScope.of(context).unfocus();
      TaskSounds.checked(
        context,
        right: List.generate(_gaps.length, _isRight).every((r) => r),
      );
      setState(() => _checked = true);
      return;
    }
    _finish();
  }

  void _finish({bool timeUp = false}) {
    if (_finished) return;
    _finished = true;
    _countdown?.stop();
    final typed = [for (final c in _fields) c.text];
    final correct = ObjectiveScoring.completeWordsCorrect(_item, typed);
    final missed = <Blocker>[
      for (var i = 0; i < _gaps.length; i++)
        if (!_isRight(i))
          typed[i].trim().isEmpty && timeUp
              ? Blocker.timeManagement
              : Blocker.vocabulary,
    ];
    widget.args.onDone(
      TaskOutcome(
        record: objectiveRecord(
          widget.content,
          correct: correct,
          total: _gaps.length,
          missed: missed,
        ),
        review: [
          for (var i = 0; i < _gaps.length; i++)
            ReviewItem(
              prompt: '${_gaps[i].shown}…',
              correct: _isRight(i),
              yourAnswer: typed[i].trim().isEmpty
                  ? null
                  : _gaps[i].shown + typed[i].trim(),
              correctAnswer: _gaps[i].full,
              blocker: Blocker.vocabulary,
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final guided = widget.args.guided;
    return TaskFrame(
      badge: widget.args.badge,
      onQuit: widget.args.onQuit,
      countdown: _countdown,
      bottom: BottomActions(
        children: [
          FilledButton(
            onPressed: _primary,
            child: Text(guided && !_checked ? l.checkAnswer : l.seeResults),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          TaskIntro(
            type: TaskType.completeTheWords,
            instruction: l.completeWordsInstruction,
          ),
          const SizedBox(height: Space.md),
          AppCard(
            child: EnglishContent(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _item.title,
                    textDirection: TextDirection.ltr,
                    style: context.text.titleLarge,
                  ),
                  const SizedBox(height: Space.md),
                  // Lines with a blank grow to its 48 dp tap area.
                  Text.rich(
                    TextSpan(children: _spans(context)),
                    style: context.text.bodyLarge?.copyWith(height: 2.1),
                  ),
                ],
              ),
            ),
          ),
          if (_checked) ...[
            const SizedBox(height: Space.md),
            ExplanationPanel(
              correct: List.generate(_gaps.length, _isRight).every((r) => r),
              explanation: _gaps.map((g) => g.full).join(' • '),
              blocker: Blocker.vocabulary,
            ),
          ],
        ],
      ),
    );
  }

  List<InlineSpan> _spans(BuildContext context) {
    final spans = <InlineSpan>[];
    var g = 0;
    for (final seg in _item.segments) {
      if (seg is String) {
        spans.add(TextSpan(text: seg));
      } else if (seg is WordGap) {
        spans.add(_gapSpan(context, g, seg));
        g++;
      }
    }
    return spans;
  }

  InlineSpan _gapSpan(BuildContext context, int i, WordGap gap) {
    final l = context.l10n;
    final checked = _checked;
    final right = checked && _isRight(i);
    final border = !checked
        ? context.colors.outline
        : right
        ? context.brand.success
        : context.colors.error;
    // At least one touch target wide; the hint shows the letter count.
    final width = math.max(
      kMinInteractiveDimension,
      14.0 + gap.missing.length * 11.0,
    );
    return WidgetSpan(
      alignment: PlaceholderAlignment.baseline,
      baseline: TextBaseline.alphabetic,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(
            gap.shown,
            textDirection: TextDirection.ltr,
            style: context.text.bodyLarge,
          ),
          // The box keeps the height of the text; above and below it, the
          // 48 dp tap area also focuses the field, and is what screen
          // readers report as the field.
          MergeSemantics(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              excludeFromSemantics: true,
              onTap: checked ? null : _focus[i].requestFocus,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minWidth: kMinInteractiveDimension,
                  minHeight: kMinInteractiveDimension,
                ),
                child: Align(
                  widthFactor: 1,
                  heightFactor: 1,
                  child: SizedBox(
                    width: width,
                    child: TextField(
                      controller: _fields[i],
                      focusNode: _focus[i],
                      readOnly: checked,
                      maxLength: gap.missing.length,
                      autocorrect: false,
                      enableSuggestions: false,
                      textCapitalization: TextCapitalization.none,
                      keyboardType: TextInputType.visiblePassword,
                      textInputAction: i == _gaps.length - 1
                          ? TextInputAction.done
                          : TextInputAction.next,
                      onChanged: (v) {
                        if (v.length == gap.missing.length &&
                            i < _gaps.length - 1) {
                          _focus[i + 1].requestFocus();
                        }
                      },
                      onSubmitted: (_) {
                        if (i < _gaps.length - 1) _focus[i + 1].requestFocus();
                      },
                      style: monoStyle(
                        context,
                        size: 15,
                        color: context.brand.royal,
                      ),
                      decoration: InputDecoration(
                        isDense: true,
                        counterText: '',
                        filled: true,
                        fillColor: checked
                            ? (right
                                  ? context.brand.successTint
                                  : context.colors.errorContainer)
                            : context.brand.royalTint,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 4,
                        ),
                        hintText: '_' * gap.missing.length,
                        hintStyle: monoStyle(
                          context,
                          size: 15,
                          color: context.colors.outline,
                        ),
                        semanticCounterText: l.gapSemantics(gap.shown),
                        border: UnderlineInputBorder(
                          borderSide: BorderSide(color: border),
                        ),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: border),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: context.brand.royal,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
