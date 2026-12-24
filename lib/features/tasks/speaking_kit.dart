import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../services/speech_service.dart';
import '../../state/providers.dart';
import '../../ui/labels.dart';
import '../../ui/theme.dart';
import '../../ui/widgets.dart';

/// Speaking turns: play a prompt, then record an answer with a countdown.
mixin SpeakingTurns<T extends ConsumerStatefulWidget> on ConsumerState<T> {
  SpeechService get speech => ref.read(speechServiceProvider);

  bool? recognizerReady;
  bool speaking = false;
  bool recording = false;
  String liveText = '';
  Countdown? answerClock;
  void Function(String text, int seconds)? _onAnswer;

  Future<void> prepareRecognizer() async {
    final ok = await speech.initRecognizer();
    if (mounted) setState(() => recognizerReady = ok);
  }

  /// Plays [clip], the recording of [text], or reads [text] aloud when
  /// there is no recording.
  Future<void> say(String text, {String? clip, double speed = 1.0}) async {
    setState(() => speaking = true);
    try {
      await speech.speak(text, clip: clip, speed: speed);
    } catch (_) {
      // Without audio the learner still sees the text in guided mode.
    }
    if (mounted) setState(() => speaking = false);
  }

  Future<void> record(
    int seconds,
    void Function(String text, int seconds) onAnswer,
  ) async {
    _onAnswer = onAnswer;
    answerClock?.dispose();
    answerClock = Countdown(seconds, onDone: finishRecording)..start();
    setState(() {
      recording = true;
      liveText = '';
    });
    await speech.startListening(
      listenFor: Duration(seconds: seconds),
      onText: (t) {
        if (mounted) setState(() => liveText = t);
      },
    );
  }

  Future<void> finishRecording() async {
    if (!recording) return;
    answerClock?.stop();
    setState(() => recording = false);
    final r = await speech.stopListening();
    final done = _onAnswer;
    _onAnswer = null;
    if (mounted) done?.call(r.text.isEmpty ? liveText : r.text, r.seconds);
  }

  void disposeTurns() {
    answerClock?.dispose();
    if (recording) speech.stopListening();
    if (speaking) speech.stopSpeaking();
  }
}

/// Microphone panel from the speaking mockup.
class RecorderPanel extends StatelessWidget {
  const RecorderPanel({
    super.key,
    required this.recording,
    required this.speaking,
    required this.liveText,
    required this.onStop,
    this.clock,
  });

  final bool recording;
  final bool speaking;
  final String liveText;
  final VoidCallback onStop;
  final Countdown? clock;

  Widget _button(BuildContext context, Color color) {
    return InkResponse(
      onTap: recording ? onStop : null,
      radius: 48,
      child: AnimatedContainer(
        duration: Motion.of(context, Motion.stateChange),
        width: 88,
        height: 88,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: recording ? color : context.brand.royalTint,
          boxShadow: recording
              ? [
                  BoxShadow(
                    color: color.withValues(alpha: 0.25),
                    blurRadius: 0,
                    spreadRadius: 10,
                  ),
                ]
              : null,
        ),
        child: Icon(
          speaking
              ? Icons.volume_up_rounded
              : (recording ? Icons.stop_rounded : Icons.mic_none_rounded),
          size: 40,
          color: recording ? Colors.white : context.brand.royal,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final color = recording ? context.colors.error : context.brand.royal;
    return AppCard(
      child: Column(
        children: [
          if (recording && clock != null)
            ListenableBuilder(
              listenable: clock!,
              // Each second slides in from below.
              builder: (context, _) => AnimatedSwitcher(
                duration: Motion.of(context, Motion.surfaceEnter),
                switchInCurve: Motion.enterCurve,
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween(
                      begin: const Offset(0, 0.3),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                ),
                child: Text(
                  clock!.remaining.toString(),
                  key: ValueKey(clock!.remaining),
                  style: monoStyle(
                    context,
                    size: 28,
                    color: context.colors.onSurface,
                  ),
                ),
              ),
            ),
          const SizedBox(height: Space.md),
          Semantics(
            button: true,
            label: recording
                ? l.recordingTapToFinish
                : (speaking ? l.listenNow : l.getReady),
            child: SizedBox.square(
              // Room for the ring around the button and its halo.
              dimension: 120,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (recording && clock != null)
                    CountdownRing(
                      countdown: clock!,
                      color: color,
                      size: 120,
                      stroke: 4,
                    ),
                  _button(context, color),
                ],
              ),
            ),
          ),
          const SizedBox(height: Space.md),
          Text(
            recording
                ? l.recordingTapToFinish
                : (speaking ? l.listenNow : l.getReady),
            style: context.text.labelLarge?.copyWith(
              color: recording ? color : null,
            ),
          ),
          if (liveText.isNotEmpty) ...[
            const SizedBox(height: Space.md),
            Text(
              liveText,
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.center,
              style: context.text.bodyMedium?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: Space.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.offline_pin_outlined,
                size: 16,
                color: context.brand.success,
              ),
              const SizedBox(width: Space.xs),
              Text(l.sttReady, style: context.text.bodySmall),
            ],
          ),
        ],
      ),
    );
  }
}

/// Shown when speech recognition cannot start.
class RecognizerError extends StatelessWidget {
  const RecognizerError({
    super.key,
    required this.onRetry,
    required this.onSkip,
  });
  final VoidCallback onRetry;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return AppCard(
      borderColor: context.colors.error,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Icon(Icons.mic_off_outlined, color: context.colors.error, size: 32),
          const SizedBox(height: Space.md),
          Text(
            l.sttUnavailable,
            style: context.text.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: Space.lg),
          FilledButton(onPressed: onRetry, child: Text(l.actionRetry)),
          const SizedBox(height: Space.sm),
          TextButton(onPressed: onSkip, child: Text(l.actionSkip)),
        ],
      ),
    );
  }
}
