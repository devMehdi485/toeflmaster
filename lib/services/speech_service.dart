import 'dart:async';

import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../domain/models.dart';
import 'sound_service.dart';

/// Audio for Listening scripts and spoken prompts, and speech recognition
/// for Speaking answers.
///
/// Items that come with a recording play it from the app's assets. The
/// others are read by text-to-speech. Speech recognition uses the engine
/// built into Android, which works offline once the English language pack
/// is installed.
class SpeechService {
  SpeechService({
    FlutterTts? tts,
    SpeechToText? stt,
    AudioPlayer Function()? player,
    this._focus,
  }) : _tts = tts ?? FlutterTts(),
       _stt = stt ?? SpeechToText(),
       _newPlayer = player ?? AudioPlayer.new;

  /// Quiets the interface sounds and music while this service needs the
  /// speaker or the microphone.
  final AudioFocus? _focus;
  bool _holdingForSpeech = false;
  bool _holdingForMic = false;

  void _holdSpeech(bool on) {
    if (on == _holdingForSpeech) return;
    _holdingForSpeech = on;
    on ? _focus?.hold() : _focus?.release();
  }

  void _holdMic(bool on) {
    if (on == _holdingForMic) return;
    _holdingForMic = on;
    on ? _focus?.hold() : _focus?.release();
  }

  final FlutterTts _tts;
  final SpeechToText _stt;
  final AudioPlayer Function() _newPlayer;
  AudioPlayer? _player;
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

  /// Plays the recording at [asset] to the end, or until [stopSpeaking].
  /// [onProgress] reports the share already played, from 0 to 1. Returns
  /// false when the recording cannot be played.
  Future<bool> playClip(
    String asset, {
    double speed = 1.0,
    void Function(double progress)? onProgress,
  }) async {
    _speaking = true;
    _cancelled = false;
    _holdSpeech(true);
    StreamSubscription<PlayerState>? states;
    StreamSubscription<Duration>? positions;
    try {
      final player = _player ??= _newPlayer();
      final duration = await player.setAsset(asset);
      await player.setSpeed(speed);
      final total = duration?.inMilliseconds ?? 0;
      if (onProgress != null && total > 0) {
        positions = player.positionStream.listen(
          (p) => onProgress((p.inMilliseconds / total).clamp(0.0, 1.0)),
        );
      }
      final done = Completer<void>();
      states = player.playerStateStream.listen(
        (s) {
          final ended = s.processingState == ProcessingState.completed;
          if ((ended || (_cancelled && !s.playing)) && !done.isCompleted) {
            done.complete();
          }
        },
        onError: (Object e) {
          if (!done.isCompleted) done.completeError(e);
        },
      );
      if (_cancelled) return true;
      unawaited(player.play());
      await done.future;
      await player.stop();
      return true;
    } catch (_) {
      return false;
    } finally {
      await states?.cancel();
      await positions?.cancel();
      _speaking = false;
      _holdSpeech(false);
    }
  }

  /// Reads [lines] aloud in order, or plays [clip], their recording, when
  /// there is one. [onLine] reports the line being read by text-to-speech
  /// and [onProgress] the share of a recording already played, so the
  /// screen can follow along. Stops early when [stopSpeaking] is called.
  Future<void> speakLines(
    List<ScriptLine> lines, {
    String? clip,
    double speed = 1.0,
    void Function(int index)? onLine,
    void Function(double progress)? onProgress,
    Duration pause = const Duration(milliseconds: 450),
  }) async {
    if (clip != null &&
        await playClip(clip, speed: speed, onProgress: onProgress)) {
      return;
    }
    await _initTts();
    _speaking = true;
    _cancelled = false;
    _holdSpeech(true);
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
      _holdSpeech(false);
    }
  }

  Future<void> speak(String text, {String? clip, double speed = 1.0}) =>
      speakLines(
        [ScriptLine(text)],
        clip: clip,
        speed: speed,
        pause: Duration.zero,
      );

  Future<void> stopSpeaking() async {
    _cancelled = true;
    _speaking = false;
    _holdSpeech(false);
    await _player?.stop();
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
    _holdMic(true);
    _startedAt = DateTime.now();
    _deadline = _startedAt!.add(listenFor);
    await _listenOnce();
  }

  /// Stops recognition and returns the transcript and seconds spoken.
  Future<({String text, int seconds})> stopListening() async {
    _session = false;
    await _stt.stop();
    _holdMic(false);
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
    _holdMic(false);
    await stopSpeaking();
    await _player?.dispose();
    _player = null;
    await _stt.cancel();
  }
}
