import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/services/notification_service.dart';
import '../../domain/entities/alarm_sound_settings.dart';
import 'medicine_provider.dart';

class SettingsProvider extends ChangeNotifier {
  static const _darkModeStorageKey = 'medireminder_dark_mode_v1';
  static const _alarmSoundSettingsStorageKey =
      'medireminder_alarm_sound_settings_v1';

  final SharedPreferencesAsync _preferences = SharedPreferencesAsync();
  MedicineProvider? _medicineProvider;
  bool isDarkMode = false;
  AlarmSoundSettings alarmSoundSettings = const AlarmSoundSettings();

  void connect(MedicineProvider medicineProvider) {
    _medicineProvider = medicineProvider;
  }

  Future<void> initialize() async {
    isDarkMode = await _preferences.getBool(_darkModeStorageKey) ?? false;
    alarmSoundSettings = AlarmSoundSettings.fromJson(
      await _preferences.getString(_alarmSoundSettingsStorageKey),
    );
    NotificationService.instance.setAlarmSoundSettings(alarmSoundSettings);
    notifyListeners();
  }

  Future<void> setDarkMode(bool enabled) async {
    final previous = isDarkMode;
    isDarkMode = enabled;
    notifyListeners();
    try {
      await _preferences.setBool(_darkModeStorageKey, enabled);
    } catch (_) {
      isDarkMode = previous;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> setAlarmSoundSettings(AlarmSoundSettings settings) async {
    final previous = alarmSoundSettings;
    alarmSoundSettings = AlarmSoundSettings(
      volume: AlarmSoundSettings.clampVolume(settings.volume),
      fadeIn: settings.fadeIn,
      vibration: settings.vibration,
      toneId: settings.toneId,
    );
    NotificationService.instance.setAlarmSoundSettings(alarmSoundSettings);
    notifyListeners();
    try {
      await _preferences.setString(
        _alarmSoundSettingsStorageKey,
        alarmSoundSettings.toJson(),
      );
      await _medicineProvider?.refreshAlarms();
    } catch (_) {
      alarmSoundSettings = previous;
      NotificationService.instance.setAlarmSoundSettings(previous);
      notifyListeners();
      rethrow;
    }
  }
}
