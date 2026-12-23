import 'package:flutter_test/flutter_test.dart';
import 'package:toefl_master/services/sound_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('sounds follow the setting and every asset exists', () async {
    final s = SoundService.silent();
    await s.play(Sfx.correct);
    s.configure(effects: false, music: false, musicVolume: 0.3);
    await s.play(Sfx.badge);
    expect(s.played, [Sfx.correct]);
    for (final sfx in Sfx.values) {
      expect(sfx.asset, startsWith('assets/sounds/'));
    }
  });

  test(
    'nothing plays while the microphone or a recording holds the focus',
    () async {
      final s = SoundService.silent();
      s.hold();
      s.hold();
      await s.play(Sfx.correct);
      s.release();
      await s.play(Sfx.correct);
      expect(s.played, isEmpty, reason: 'one hold is still active');
      s.release();
      s.release(); // an extra release is ignored
      await s.play(Sfx.tap);
      expect(s.played, [Sfx.tap]);
      expect(s.quiet, isFalse);
    },
  );

  test('the music plays only on study screens, in the foreground, unheld', () {
    final s = SoundService.silent()
      ..configure(effects: true, music: true, musicVolume: 0.3);
    expect(s.musicWanted, isFalse, reason: 'not studying yet');
    s.studying = true;
    expect(s.musicWanted, isTrue);
    s.hold();
    expect(s.musicWanted, isFalse, reason: 'a Listening audio is playing');
    s.release();
    s.foreground = false;
    expect(s.musicWanted, isFalse);
    s.foreground = true;
    s.configure(effects: true, music: true, musicVolume: 0);
    expect(s.musicWanted, isFalse, reason: 'volume at zero');
    s.configure(effects: true, music: false, musicVolume: 0.3);
    expect(s.musicWanted, isFalse);
  });
}
