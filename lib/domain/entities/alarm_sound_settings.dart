import 'dart:convert';

class AlarmSoundSettings {
  const AlarmSoundSettings({
    this.volume = 1.0,
    this.fadeIn = false,
    this.vibration = true,
    this.toneId = 'beep',
  });

  static const minVolume = 0.5;

  final double volume;
  final bool fadeIn;
  final bool vibration;
  final String toneId;

  factory AlarmSoundSettings.fromJson(String? json) {
    if (json == null || json.isEmpty) return const AlarmSoundSettings();
    try {
      final map = jsonDecode(json);
      if (map is! Map) return const AlarmSoundSettings();
      return AlarmSoundSettings(
        volume: clampVolume((map['volume'] as num?)?.toDouble()),
        fadeIn: map['fadeIn'] as bool? ?? false,
        vibration: map['vibration'] as bool? ?? true,
        toneId: normalizeToneId(map['toneId'] as String?),
      );
    } catch (_) {
      return const AlarmSoundSettings();
    }
  }

  Map<String, Object> toMap() => {
    'volume': clampVolume(volume),
    'fadeIn': fadeIn,
    'vibration': vibration,
    'toneId': toneId,
  };

  String toJson() => jsonEncode(toMap());

  AlarmSoundSettings copyWith({
    double? volume,
    bool? fadeIn,
    bool? vibration,
    String? toneId,
  }) {
    return AlarmSoundSettings(
      volume: clampVolume(volume ?? this.volume),
      fadeIn: fadeIn ?? this.fadeIn,
      vibration: vibration ?? this.vibration,
      toneId: normalizeToneId(toneId ?? this.toneId),
    );
  }

  static double clampVolume(double? value) {
    final clamped = (value ?? 1.0).clamp(minVolume, 1.0);
    return clamped.toDouble();
  }

  static String normalizeToneId(String? value) {
    return switch (value) {
      'classic' => 'classic',
      'gentle' => 'gentle',
      _ => 'beep',
    };
  }

  String get assetPath {
    switch (toneId) {
      case 'classic':
        return 'assets/audio/alarm_classic.wav';
      case 'gentle':
        return 'assets/audio/alarm_gentle.wav';
      case 'beep':
      default:
        return 'assets/audio/alarm_beep.wav';
    }
  }

  String get fingerprint =>
      '${clampVolume(volume).toStringAsFixed(2)}|$fadeIn|$vibration|$toneId';
}
