import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/models.dart';
import '../../services/analysis/analysis_requests.dart';
import '../../services/analysis/analysis_service.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';
import 'speaking_kit.dart';
import 'task_kit.dart';

/// Take an Interview: four spoken questions, 45 seconds each.
class InterviewView extends ConsumerStatefulWidget {
  const InterviewView({super.key, required this.content, required this.args});
  final InterviewContent content;
  final TaskViewArgs args;

  @override
  ConsumerState<InterviewView> createState() => _InterviewViewState();
}

class _InterviewViewState extends ConsumerState<InterviewView>
    with SpeakingTurns {
  InterviewSet get _set => widget.content.set;
  late final List<String> _answers = List.filled(_set.questions.length, '');
  late final List<int> _seconds = List.filled(_set.questions.length, 0);
  int _index = 0;
  bool _started = false;
  bool _analysing = false;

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

  Future<void> _ask() async {
    setState(() => _started = true);
    await say(_set.questions[_index], clip: _set.audioAt(_index));
    if (!mounted) return;
    await record(_set.answerSeconds, _onAnswer);
  }

  void _onAnswer(String text, int seconds) {
    _answers[_index] = text;
    _seconds[_index] = seconds;
    if (_index == _set.questions.length - 1) {
      _evaluate();
    } else {
      setState(() => _index++);
      _ask();
    }
  }

  Future<void> _evaluate() async {
    if (_analysing) return;
    setState(() => _analysing = true);
    // Only the transcript is sent, never the voice.
    final request = AnalysisRequests.interview(
      _set,
      _answers,
      _seconds,
      language: ref.read(coachServiceProvider).feedbackLanguage(),
    );
    final job = await ref
        .read(analysisServiceProvider.notifier)
        .submit(
          request,
          purpose: widget.args.purpose,
          groupId: widget.args.groupId,
        );
    if (!mounted) return;
    widget.args.onDone(TaskOutcome.analysing(job.id));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final showQuestion = widget.args.guided || !_started;
    return TaskFrame(
      badge: widget.args.badge,
      onQuit: widget.args.onQuit,
      bottom: recognizerReady == true && !_started
          ? BottomActions(
              children: [
                FilledButton.icon(
                  onPressed: _ask,
                  icon: const Icon(Icons.play_arrow_rounded),
                  label: Text(l.actionStart),
                ),
              ],
            )
          : null,
      body: ListView(
        padding: const EdgeInsets.all(Space.page),
        children: [
          TaskIntro(
            type: TaskType.takeInterview,
            instruction: l.interviewInstruction,
          ),
          const SizedBox(height: Space.md),
          Text(
            _set.scenario,
            textDirection: TextDirection.ltr,
            style: context.text.bodyMedium,
          ),
          const SizedBox(height: Space.md),
          AppCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: context.brand.royalTint,
                  foregroundColor: context.brand.onRoyalTint,
                  child: const Icon(Icons.person_outline),
                ),
                const SizedBox(width: Space.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.questionOf(_index + 1, _set.questions.length),
                        style: monoStyle(
                          context,
                          size: 12,
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: Space.xs),
                      Text(
                        showQuestion && _started ? _set.questions[_index] : '…',
                        textDirection: TextDirection.ltr,
                        style: context.text.titleMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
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
          else
            RecorderPanel(
              recording: recording,
              speaking: speaking,
              liveText: liveText,
              clock: answerClock,
              onStop: finishRecording,
            ),
        ],
      ),
    );
  }
}
