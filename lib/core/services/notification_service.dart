import 'dart:async';
import 'dart:convert';

import 'package:alarm/alarm.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:alarm/utils/alarm_set.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../app_strings.dart';
import '../../core/utils/medicine_time.dart';
import '../../domain/entities/alarm_sound_settings.dart';
import '../../domain/entities/medicine.dart';
import '../../domain/services/missed_dose_detector.dart';
import '../../domain/scheduling/dose_schedule.dart';
import '../../domain/services/time_zone_tracker.dart';

class NotificationService {
  NotificationService._();
  static final instance = NotificationService._();

  static const _alarmPayloadPrefix = 'medireminder-v1|';
  static const _doseNotificationPayloadPrefix = 'medireminder-dose|';
  static const _maxPendingAlarms = 450;
  static const _maxHorizonDays = 30;
  static const _timezoneStorageKey = 'medireminder_timezone_v1';

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  final _completedAlarms = StreamController<DoseAlarmCompletion>.broadcast();
  final _pendingCompletions = <DoseAlarmCompletion>[];
  final _knownRinging = <int, AlarmSettings>{};
  final _ignoredStops = <int>{};
  StreamSubscription<AlarmSet>? _ringingSubscription;
  AlarmSoundSettings _alarmSoundSettings = const AlarmSoundSettings();
  Timer? _testAlarmTimer;
  final TimeZoneChangeTracker _timezoneTracker = TimeZoneChangeTracker();

  void setAlarmSoundSettings(AlarmSoundSettings settings) {
    _alarmSoundSettings = AlarmSoundSettings(
      volume: AlarmSoundSettings.clampVolume(settings.volume),
      fadeIn: settings.fadeIn,
      vibration: settings.vibration,
      toneId: settings.toneId,
    );
  }

  Future<void> testAlarm() async {
    if (kIsWeb || !Alarm.android) return;
    await Alarm.stop(0x7ffffffe);
    final settings = AlarmSoundSettings(
      volume: _alarmSoundSettings.volume,
      fadeIn: _alarmSoundSettings.fadeIn,
      vibration: _alarmSoundSettings.vibration,
      toneId: _alarmSoundSettings.toneId,
    );
    await Alarm.set(
      alarmSettings: AlarmSettings(
        id: 0x7ffffffe,
        dateTime: DateTime.now().add(const Duration(seconds: 1)),
        assetAudioPath: settings.assetPath,
        loopAudio: true,
        vibrate: settings.vibration,
        warningNotificationOnKill: false,
        androidFullScreenIntent: true,
        volumeSettings: settings.fadeIn
            ? VolumeSettings.fade(
                volume: settings.volume,
                volumeEnforced: true,
                fadeDuration: const Duration(seconds: 3),
              )
            : VolumeSettings.fixed(
                volume: settings.volume,
                volumeEnforced: true,
              ),
        notificationSettings: NotificationSettings(
          title: AppStrings.alarmTestTitle,
          body: AppStrings.alarmTestBody,
          stopButton: AppStrings.alarmStop,
        ),
      ),
    );
    _testAlarmTimer?.cancel();
    _testAlarmTimer = Timer(const Duration(seconds: 4), () {
      Alarm.stop(0x7ffffffe);
    });
  }

  Stream<DoseAlarmCompletion> get completedAlarms => _completedAlarms.stream;

  List<DoseAlarmCompletion> takePendingCompletions() {
    final pending = List<DoseAlarmCompletion>.of(_pendingCompletions);
    _pendingCompletions.clear();
    return pending;
  }

  Future<void> initialize() async {
    if (kIsWeb) return;
    tz_data.initializeTimeZones();
    final preferences = SharedPreferencesAsync();
    final previousTimezone = await preferences.getString(_timezoneStorageKey);
    final timezone = await FlutterTimezone.getLocalTimezone();
    tz.setLocalLocation(tz.getLocation(timezone));
    _timezoneTracker.update(timezone);
    await preferences.setString(_timezoneStorageKey, timezone);

    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(),
    );
    await _plugin.initialize(settings);

    if (Alarm.android) {
      await _plugin.cancelAll();
      _ringingSubscription ??= Alarm.ringing.listen(_onRingingChanged);
      await Alarm.init();
      return;
    }

    if (previousTimezone != null && previousTimezone != timezone) {
      debugPrint('Device timezone changed since the last app run.');
    }
  }

  Future<bool> refreshTimeZone() async {
    if (kIsWeb) return false;
    final timezone = await FlutterTimezone.getLocalTimezone();
    final changed = _timezoneTracker.update(timezone);
    if (changed) tz.setLocalLocation(tz.getLocation(timezone));
    await SharedPreferencesAsync().setString(_timezoneStorageKey, timezone);
    return changed;
  }

  Future<bool> hasRequiredPermissions() async {
    if (kIsWeb || !Alarm.android) return true;
    final notification = await Permission.notification.status;
    final exactAlarm = await Permission.scheduleExactAlarm.status;
    return notification.isGranted && exactAlarm.isGranted;
  }

  Future<bool> requestPermissions() async {
    if (kIsWeb || !Alarm.android) {
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
        final ios = _plugin
            .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin
            >();
        return await ios?.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            ) ??
            false;
      }
      return true;
    }

    final notification = await Permission.notification.request();
    if (!notification.isGranted) return false;

    var exactAlarm = await Permission.scheduleExactAlarm.status;
    if (!exactAlarm.isGranted) {
      exactAlarm = await Permission.scheduleExactAlarm.request();
    }
    return exactAlarm.isGranted;
  }

  Future<void> scheduleMedicines(List<Medicine> medicines) async {
    if (kIsWeb) return;
    if (Alarm.android) {
      await _reconcileAndroidAlarms(medicines);
      return;
    }

    final pending = await _plugin.pendingNotificationRequests();
    for (final request in pending) {
      if (request.payload?.startsWith(_doseNotificationPayloadPrefix) == true) {
        await _plugin.cancel(request.id);
      }
    }
    for (final medicine in medicines) {
      await _scheduleIosMedicine(medicine);
    }
  }

  Future<void> scheduleRefillReminder(Medicine medicine) async {
    if (kIsWeb) return;
    final now = tz.TZDateTime.now(tz.local);
    var reminder = tz.TZDateTime(tz.local, now.year, now.month, now.day + 1, 9);
    if (!reminder.isAfter(now)) {
      reminder = tz.TZDateTime(tz.local, now.year, now.month, now.day + 2, 9);
    }
    await _plugin.zonedSchedule(
      _refillNotificationId(medicine.id),
      'Refill ${medicine.name}',
      'Your supply is running low. Add stock to keep reminders active.',
      reminder,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'medicine_refills',
          'Medicine refills',
          channelDescription: 'Reminders when medicine stock is low.',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  Future<void> cancelRefillReminder(String medicineId) async {
    if (kIsWeb) return;
    await _plugin.cancel(_refillNotificationId(medicineId));
  }

  int _refillNotificationId(String medicineId) =>
      _notificationId('refill-$medicineId', 0);

  Future<void> cancelMedicine(String medicineId) async {
    if (kIsWeb) return;
    if (Alarm.android) {
      final alarms = {
        for (final alarm in await Alarm.getAlarms()) alarm.id: alarm,
        for (final alarm in _knownRinging.values) alarm.id: alarm,
      };
      for (final alarm in alarms.values) {
        if (_medicineIdFromPayload(alarm.payload) == medicineId) {
          final wasRinging = _knownRinging.containsKey(alarm.id);
          if (wasRinging) _ignoredStops.add(alarm.id);
          final stopped = await Alarm.stop(alarm.id);
          if (wasRinging &&
              !stopped &&
              !Alarm.ringing.value.containsId(alarm.id)) {
            _ignoredStops.remove(alarm.id);
          }
          if (!stopped &&
              (await Alarm.getAlarm(alarm.id) != null ||
                  _knownRinging.containsKey(alarm.id))) {
            throw StateError(
              'Could not cancel alarm for medicine $medicineId.',
            );
          }
        }
      }
      return;
    }

    final pending = await _plugin.pendingNotificationRequests();
    for (final request in pending) {
      if (request.payload == '$_doseNotificationPayloadPrefix$medicineId') {
        await _plugin.cancel(request.id);
      }
    }
  }

  Future<void> _reconcileAndroidAlarms(List<Medicine> medicines) async {
    final now = DateTime.now();
    final horizonEnd = DateTime(
      now.year,
      now.month,
      now.day + _maxHorizonDays,
      23,
      59,
    );
    final doses = <({Medicine medicine, DateTime scheduledAt})>[];
    for (final medicine in medicines) {
      for (final scheduledAt in const DoseSchedule().dosesBetween(
        medicine,
        now,
        horizonEnd,
      )) {
        doses.add((medicine: medicine, scheduledAt: scheduledAt));
      }
    }
    doses.sort((left, right) => left.scheduledAt.compareTo(right.scheduledAt));
    final expected = <int, AlarmSettings>{};
    for (final dose in doses.take(_maxPendingAlarms)) {
      final dateTime = dose.scheduledAt;
      final date = DateTime(dateTime.year, dateTime.month, dateTime.day);
      final dateKey =
          '${date.year.toString().padLeft(4, '0')}-'
          '${date.month.toString().padLeft(2, '0')}-'
          '${date.day.toString().padLeft(2, '0')}';
      final payload =
          '$_alarmPayloadPrefix'
          '${jsonEncode({'medicineId': dose.medicine.id, 'medicineName': dose.medicine.name, 'dosage': dose.medicine.dosage, 'scheduledAt': dateTime.toIso8601String(), 'date': dateKey, 'sound': _alarmSoundSettings.fingerprint})}';
      final id = _alarmId(payload);
      if (expected.containsKey(id)) {
        throw StateError('A reminder identifier collision occurred.');
      }

      expected[id] = AlarmSettings(
        id: id,
        dateTime: dateTime,
        assetAudioPath: _alarmSoundSettings.assetPath,
        loopAudio: true,
        vibrate: _alarmSoundSettings.vibration,
        warningNotificationOnKill: false,
        androidFullScreenIntent: true,
        androidStopAlarmOnTermination: false,
        allowSameSecondScheduling: true,
        androidSnoozeDuration: const Duration(minutes: 10),
        payload: payload,
        volumeSettings: _alarmSoundSettings.fadeIn
            ? VolumeSettings.fade(
                volume: _alarmSoundSettings.volume,
                volumeEnforced: true,
                fadeDuration: const Duration(seconds: 3),
              )
            : VolumeSettings.fixed(
                volume: _alarmSoundSettings.volume,
                volumeEnforced: true,
                showSystemUI: false,
              ),
        notificationSettings: NotificationSettings(
          title: AppStrings.alarmTimeForMedicine(dose.medicine.name),
          body: AppStrings.alarmDoseBody(
            dose.medicine.dosage,
            dose.medicine.notes.isEmpty ? '' : ' - ${dose.medicine.notes}',
          ),
          stopButton: AppStrings.alarmStop,
          androidSnoozeButton: AppStrings.alarmSnooze,
          androidStopAlarmOnDismiss: false,
        ),
      );
    }

    final ringingIds = Alarm.ringing.value.alarms
        .map((alarm) => alarm.id)
        .toSet();
    final existing = {
      for (final alarm in await Alarm.getAlarms()) alarm.id: alarm,
      for (final alarm in Alarm.ringing.value.alarms) alarm.id: alarm,
    };
    for (final alarm in existing.values) {
      if (alarm.payload?.startsWith(_alarmPayloadPrefix) != true) continue;
      final replacement = expected[alarm.id];
      if (replacement == null || replacement.payload != alarm.payload) {
        final wasRinging = ringingIds.contains(alarm.id);
        if (wasRinging) _ignoredStops.add(alarm.id);
        final stopped = await Alarm.stop(alarm.id);
        if (wasRinging &&
            !stopped &&
            !Alarm.ringing.value.containsId(alarm.id)) {
          _ignoredStops.remove(alarm.id);
        }
        if (!stopped &&
            (await Alarm.getAlarm(alarm.id) != null ||
                Alarm.ringing.value.containsId(alarm.id))) {
          throw StateError('Could not cancel an outdated medicine alarm.');
        }
      }
    }

    final current = {
      for (final alarm in await Alarm.getAlarms()) alarm.id: alarm,
    };
    for (final entry in expected.entries) {
      final existingAlarm = current[entry.key];
      if (ringingIds.contains(entry.key)) continue;
      if (existingAlarm != null &&
          existingAlarm.payload == entry.value.payload &&
          existingAlarm.dateTime.isAfter(now)) {
        continue;
      }
      await Alarm.set(alarmSettings: entry.value);
    }
  }

  int _alarmId(String value) {
    var hash = 0x811c9dc5;
    for (final codeUnit in value.codeUnits) {
      hash = ((hash ^ codeUnit) * 0x01000193) & 0x7fffffff;
    }
    return hash == 0 ? 1 : hash;
  }

  void _onRingingChanged(AlarmSet ringing) {
    final current = {for (final alarm in ringing.alarms) alarm.id: alarm};
    for (final entry in _knownRinging.entries.toList()) {
      if (!current.containsKey(entry.key)) {
        unawaited(_handleAlarmStopped(entry.value));
      }
    }
    _knownRinging
      ..clear()
      ..addAll(current);
  }

  Future<void> _handleAlarmStopped(AlarmSettings alarm) async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    if (_ignoredStops.remove(alarm.id)) return;

    final rescheduled = await Alarm.getAlarm(alarm.id);
    if (rescheduled != null && rescheduled.dateTime.isAfter(DateTime.now())) {
      return;
    }

    final completion = _completionFromAlarm(alarm);
    if (completion == null) return;
    _pendingCompletions.add(completion);
    _completedAlarms.add(completion);
  }

  String? _medicineIdFromPayload(String? payload) {
    if (payload == null || !payload.startsWith(_alarmPayloadPrefix)) {
      return null;
    }
    final value = payload.substring(_alarmPayloadPrefix.length);
    if (value.startsWith('{')) {
      return (jsonDecode(value) as Map<String, dynamic>)['medicineId']
          as String?;
    }
    return value.split('|').first;
  }

  DoseAlarmCompletion? _completionFromAlarm(AlarmSettings alarm) {
    final payload = alarm.payload;
    if (payload == null || !payload.startsWith(_alarmPayloadPrefix)) {
      return null;
    }
    final value = payload.substring(_alarmPayloadPrefix.length);
    if (value.startsWith('{')) {
      final data = jsonDecode(value) as Map<String, dynamic>;
      return DoseAlarmCompletion(
        alarmId: alarm.id,
        medicineId: data['medicineId'] as String,
        medicineName: data['medicineName'] as String,
        dosage: data['dosage'] as String,
        scheduledAt: DateTime.parse(data['scheduledAt'] as String),
      );
    }

    final fields = value.split('|');
    if (fields.length < 7) return null;
    final date = DateTime.tryParse(fields[3]);
    if (date == null) return null;
    return DoseAlarmCompletion(
      alarmId: alarm.id,
      medicineId: fields[0],
      medicineName: fields[4],
      dosage: fields[5],
      scheduledAt: MedicineTime.onDate(fields[2], date) ?? date,
    );
  }

  Future<void> _scheduleIosMedicine(Medicine medicine) async {
    final now = tz.TZDateTime.now(tz.local);
    final doses = const DoseSchedule().dosesBetween(
      medicine,
      now,
      now.add(const Duration(days: _maxHorizonDays)),
    );
    for (final scheduled in doses) {
      final next = tz.TZDateTime(
        tz.local,
        scheduled.year,
        scheduled.month,
        scheduled.day,
        scheduled.hour,
        scheduled.minute,
      );
      await _plugin.zonedSchedule(
        _notificationId(
          '${medicine.id}-${scheduled.millisecondsSinceEpoch}',
          0,
        ),
        'Time to take ${medicine.name}',
        '${medicine.dosage}${medicine.notes.isEmpty ? '' : ' · ${medicine.notes}'}',
        next,
        const NotificationDetails(iOS: DarwinNotificationDetails()),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        payload: '$_doseNotificationPayloadPrefix${medicine.id}',
      );
    }
  }

  int _notificationId(String medicineId, int index) {
    var hash = 0x811c9dc5;
    for (final codeUnit in medicineId.codeUnits) {
      hash = ((hash ^ codeUnit) * 0x01000193) & 0x7fffffff;
    }
    return (hash + index) & 0x7fffffff;
  }
}

class DoseAlarmCompletion {
  const DoseAlarmCompletion({
    required this.alarmId,
    required this.medicineId,
    required this.medicineName,
    required this.dosage,
    required this.scheduledAt,
  });

  final int alarmId;
  final String medicineId;
  final String medicineName;
  final String dosage;
  final DateTime scheduledAt;

  String get recordId => doseRecordId(medicineId, scheduledAt);
}
