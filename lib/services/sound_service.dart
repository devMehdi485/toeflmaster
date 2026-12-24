import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:just_audio/just_audio.dart';

/// The interface sounds, synthesised by tool/audio/generate_sfx.py.
enum Sfx {
  /// A soft click on a toggle or a choice chip.
  tap('tap'),

  /// An answer option chosen.
  select('select'),

  /// A right answer. A wrong answer has no sound on purpose.
  correct('correct'),

  /// A module, task or session finished.
  moduleDone('module_done'),

  /// The daily goal reached.
  goalDone('goal_done'),

  /// A badge earned.
  badge('badge'),

  /// A mastery tier or a level reached.
  levelUp('level_up'),

  /// A reveal: the feedback or results appearing.
  whoosh('whoosh'),

  /// An analysis finished while the learner was elsewhere.
  notify('notify'),

  /// The splash: traced logo, then the dot landing at 0.85 s.
  logo('logo');

  const Sfx(this.file);
  final String file;
  String get asset => 'assets/sounds/$file.ogg';
}

/// Lets the Listening recordings, text-to-speech and the microphone ask for
/// quiet: while one of them holds the focus, interface sounds are muted and
/// the music pauses.
abstract interface class AudioFocus {
  void hold();
  void release();
}

/// Plays the interface sounds and the optional study music.
///
/// - Sounds never interrupt other apps: they do not take the audio focus,
///   so a podcast in the background keeps playing.
/// - The music does take the focus (the learner turned it on), loops over
///   the tracks in assets/music/ in a random order, and fades in and out.
/// - Nothing plays while a recording, text-to-speech or the microphone
///   holds the focus ([hold] / [release]).
/// - A missing or broken file is skipped silently.
class SoundService implements AudioFocus {
  SoundService({AudioPlayer Function()? player, AssetBundle? bundle})
    : _newPlayer = player ?? _effectPlayer,
      _silent = false,
      _bundle = bundle ?? rootBundle;

  /// Plays nothing but keeps the same state ([played], focus, music
  /// wanted): for widget tests, which have no audio plugin.
  SoundService.silent({AssetBundle? bundle})
    : _newPlayer = _effectPlayer,
      _silent = true,
      _bundle = bundle ?? rootBundle;

  final AudioPlayer Function() _newPlayer;
  final bool _silent;
  final AssetBundle _bundle;

  static AudioPlayer _effectPlayer() => AudioPlayer(
    handleInterruptions: false,
    handleAudioSessionActivation: false,
    androidApplyAudioAttributes: false,
  );

  bool _effects = true;
  bool _music = false;
  bool _studying = false;
  bool _foreground = true;
  double _musicVolume = 0.35;
  int _holds = 0;

  final _players = <Sfx, Future<AudioPlayer?>>{};
  AudioPlayer? _musicPlayer;
  Future<bool>? _musicLoaded;
  Timer? _fade;

  /// The sounds played, for tests.
  final played = <Sfx>[];

  bool get effectsOn => _effects;
  bool get musicPlaying => _musicPlayer?.playing ?? false;
  bool get quiet => _holds > 0;

  /// Applies the learner's settings.
  void configure({
    required bool effects,
    required bool music,
    required double musicVolume,
  }) {
    _effects = effects;
    _music = music;
    _musicVolume = musicVolume.clamp(0.0, 1.0);
    _updateMusic();
  }

  /// Loads [sounds] now, so the first play starts on time.
  Future<void> preload(Iterable<Sfx> sounds) async {
    await Future.wait(sounds.map(_player));
  }

  Future<AudioPlayer?> _player(Sfx s) => _players[s] ??= () async {
    if (_silent) return null;
    final p = _newPlayer();
    try {
      await p.setAsset(s.asset);
      return p;
    } catch (_) {
      await p.dispose();
      return null;
    }
  }();

  /// Plays [sound] unless sounds are off or something holds the focus.
  Future<void> play(Sfx sound, {double volume = 1}) async {
    if (!_effects || quiet) return;
    played.add(sound);
    final p = await _player(sound);
    if (p == null || quiet) return;
    try {
      await p.setVolume(volume.clamp(0.0, 1.0));
      await p.seek(Duration.zero);
      // A finished player stays "playing": seeking back replays it.
      if (!p.playing) unawaited(p.play());
    } catch (_) {}
  }

  // ---- Focus ------------------------------------------------------------

  @override
  void hold() {
    _holds++;
    if (_holds == 1) {
      for (final p in _players.values) {
        unawaited(p.then((p) => p?.stop()));
      }
      _updateMusic();
    }
  }

  @override
  void release() {
    if (_holds == 0) return;
    _holds--;
    if (_holds == 0) _updateMusic();
  }

  // ---- Music ------------------------------------------------------------

  /// Whether the learner is on a study screen, where the music plays.
  set studying(bool value) {
    if (_studying == value) return;
    _studying = value;
    _updateMusic();
  }

  /// Whether the app is visible. The music stops in the background.
  set foreground(bool value) {
    if (_foreground == value) return;
    _foreground = value;
    _updateMusic();
  }

  /// The study tracks bundled in assets/music/, in a fixed order.
  Future<List<String>> tracks() async {
    try {
      final manifest = await AssetManifest.loadFromAssetBundle(_bundle);
      return manifest
          .listAssets()
          .where(
            (a) =>
                a.startsWith('assets/music/') &&
                (a.endsWith('.ogg') || a.endsWith('.mp3')),
          )
          .toList()
        ..sort();
    } catch (_) {
      return const [];
    }
  }

  /// Whether the music should be playing now.
  bool get musicWanted =>
      _music && _studying && _foreground && !quiet && _musicVolume > 0;

  void _updateMusic() {
    if (musicWanted) {
      unawaited(_startMusic());
    } else {
      _fadeTo(0, then: () => _musicPlayer?.pause());
    }
  }

  Future<void> _startMusic() async {
    if (_silent) return;
    _musicLoaded ??= () async {
      final list = await tracks();
      if (list.isEmpty) return false;
      list.shuffle(math.Random());
      final player = _musicPlayer = AudioPlayer();
      try {
        await player.setAudioSources([
          for (final t in list) AudioSource.asset(t),
        ]);
        await player.setLoopMode(LoopMode.all);
        await player.setVolume(0);
        return true;
      } catch (_) {
        return false;
      }
    }();
    if (!await _musicLoaded! || !musicWanted) return;
    final player = _musicPlayer!;
    if (!player.playing) unawaited(player.play());
    _fadeTo(_musicVolume);
  }

  /// Moves the music volume to [target] over about 1.2 s.
  void _fadeTo(double target, {void Function()? then}) {
    _fade?.cancel();
    final player = _musicPlayer;
    if (player == null) return;
    const steps = 24;
    final from = player.volume;
    var i = 0;
    _fade = Timer.periodic(const Duration(milliseconds: 50), (timer) {
      i++;
      final v = from + (target - from) * (i / steps);
      unawaited(player.setVolume(v.clamp(0.0, 1.0)));
      if (i >= steps) {
        timer.cancel();
        then?.call();
      }
    });
  }

  Future<void> dispose() async {
    _fade?.cancel();
    for (final p in _players.values) {
      await (await p)?.dispose();
    }
    _players.clear();
    await _musicPlayer?.dispose();
    _musicPlayer = null;
  }
}
