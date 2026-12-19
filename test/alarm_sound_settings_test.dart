import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/domain/entities/alarm_sound_settings.dart';

void main() {
  group('AlarmSoundSettings', () {
    test('uses safe full-volume defaults', () {
      const settings = AlarmSoundSettings();
      expect(settings.volume, 1.0);
      expect(settings.fadeIn, isFalse);
      expect(settings.vibration, isTrue);
      expect(settings.toneId, 'beep');
    });

    test('clamps volume to the 50 percent minimum', () {
      expect(AlarmSoundSettings.clampVolume(0.2), 0.5);
      expect(AlarmSoundSettings.clampVolume(0.75), 0.75);
      expect(AlarmSoundSettings.clampVolume(1.5), 1.0);
    });

    test('serializes and deserializes settings', () {
      const settings = AlarmSoundSettings(
        volume: 0.65,
        fadeIn: true,
        vibration: false,
        toneId: 'classic',
      );
      final restored = AlarmSoundSettings.fromJson(settings.toJson());
      expect(restored.volume, 0.65);
      expect(restored.fadeIn, isTrue);
      expect(restored.vibration, isFalse);
      expect(restored.toneId, 'classic');
    });

    test('malformed settings fall back safely', () {
      expect(AlarmSoundSettings.fromJson('bad json').volume, 1.0);
      expect(
        AlarmSoundSettings.fromJson('{"volume":0.1}').volume,
        AlarmSoundSettings.minVolume,
      );
    });

    test('fingerprint changes when sound settings change', () {
      const base = AlarmSoundSettings();
      final changed = base.copyWith(
        volume: 0.5,
        fadeIn: true,
        vibration: false,
        toneId: 'classic',
      );
      expect(changed.fingerprint, isNot(base.fingerprint));
    });
  });
}
