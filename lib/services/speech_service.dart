import 'dart:async';

import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../domain/models.dart';

/// Text-to-speech for Listening scripts and spoken prompts, and speech
/// recognition for Speaking answers. Both use the engines built into
/// Android, which work offline once the English language pack is installed.
class SpeechService {
  SpeechService({FlutterTts? tts, SpeechToText? stt})
    : _tts = tts ?? FlutterTts(),
      _stt = stt ?? SpeechToText();

  final FlutterTts _tts;
  final SpeechToText _stt;
  bool _ttsReady = false;
  bool _speaking = false;
  bool _cancelled = false;

  // Recognition session. Android ends a recognition after a pause, so a
  // session restarts it until [_deadline] and joins the pieces.
  bool _session = false;
  DateTime? _deadline;
  DateTime? _startedAt;
  String _committed = '';
  String _partial = '';
  void Function(String text)? _onText;

  String get _text =>
      [_committed, _partial].where((s) => s.isNotEmpty).join(' ');

  bool get isSpeaking => _speaking;
  bool get isListening => _stt.isListening;

  Future<void> _initTts() async {
    if (_ttsReady) return;
    await _tts.setLanguage('en-US');
    await _tts.awaitSpeakCompletion(true);
    _ttsReady = true;
  }

  /// Android speech rate: 0.5 is normal speed.
  static double androidRate(double playbackSpeed) => 0.5 * playbackSpeed;

  static double pitchFor(String? speaker) => switch (speaker?.toLowerCase()) {
    'man' || 'male' || 'professor (m)' => 0.85,
    'woman' || 'female' || 'professor (f)' => 1.15,
    _ => 1.0,
  };

  /// Reads [lines] aloud in order. [onLine] reports the line being read, so
  /// the screen can follow along. Stops early when [stopSpeaking] is called.
  Future<void> speakLines(
    List<ScriptLine> lines, {
    double speed = 1.0,
    void Function(int index)? onLine,
    Duration pause = const Duration(milliseconds: 450),
  }) async {
    await _initTts();
    _speaking = true;
    _cancelled = false;
    await _tts.setSpeechRate(androidRate(speed));
    try {
      for (var i = 0; i < lines.length; i++) {
        if (_cancelled) break;
        onLine?.call(i);
        await _tts.setPitch(pitchFor(lines[i].speaker));
        await _tts.speak(lines[i].text);
        if (!_cancelled) await Future<void>.delayed(pause);
      }
    } finally {
      _speaking = false;
    }
  }

  Future<void> speak(String text, {double speed = 1.0}) =>
      speakLines([ScriptLine(text)], speed: speed, pause: Duration.zero);

  Future<void> stopSpeaking() async {
    _cancelled = true;
    _speaking = false;
    await _tts.stop();
  }

  /// Asks for microphone access and prepares the recognizer.
  Future<bool> initRecognizer() async {
    try {
      return await _stt.initialize(
        onStatus: _onStatus,
        onError: (_) => _onStatus('done'),
      );
    } catch (_) {
      return false;
    }
  }

  void _onStatus(String status) {
    if (status != 'done' && status != 'notListening') return;
    if (!_session || _stt.isListening) return;
    final deadline = _deadline;
    if (deadline == null || DateTime.now().isAfter(deadline)) return;
    Future<void>.delayed(const Duration(milliseconds: 250), () {
      if (_session && !_stt.isListening) _listenOnce();
    });
  }

  Future<void> _listenOnce() async {
    final left = _deadline!.difference(DateTime.now());
    if (left.inMilliseconds < 500) return;
    await _stt.listen(
      onResult: (SpeechRecognitionResult r) {
        if (r.finalResult) {
          _committed = [
            _committed,
            r.recognizedWords,
          ].where((s) => s.isNotEmpty).join(' ');
          _partial = '';
        } else {
          _partial = r.recognizedWords;
        }
        _onText?.call(_text);
      },
      listenOptions: SpeechListenOptions(
        listenFor: left,
        pauseFor: const Duration(seconds: 5),
        partialResults: true,
        listenMode: ListenMode.dictation,
        cancelOnError: false,
        localeId: 'en_US',
      ),
    );
  }

  /// Starts recognition for up to [listenFor]. [onText] receives the words
  /// recognized so far.
  Future<void> startListening({
    required Duration listenFor,
    void Function(String text)? onText,
  }) async {
    _committed = '';
    _partial = '';
    _onText = onText;
    _session = true;
    _startedAt = DateTime.now();
    _deadline = _startedAt!.add(listenFor);
    await _listenOnce();
  }

  /// Stops recognition and returns the transcript and seconds spoken.
  Future<({String text, int seconds})> stopListening() async {
    _session = false;
    await _stt.stop();
    // Give the recognizer a moment to deliver its final result.
    await Future<void>.delayed(const Duration(milliseconds: 500));
    final seconds = _startedAt == null
        ? 0
        : DateTime.now().difference(_startedAt!).inSeconds;
    _startedAt = null;
    _onText = null;
    final text = _text;
    _committed = '';
    _partial = '';
    return (text: text, seconds: seconds);
  }

  Future<void> dispose() async {
    _session = false;
    await stopSpeaking();
    await _stt.cancel();
  }
}
