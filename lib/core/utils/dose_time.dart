import 'package:material_ui/material_ui.dart';

class DoseTime {
  const DoseTime({required this.hour, required this.minute})
    : assert(hour >= 0 && hour <= 23),
      assert(minute >= 0 && minute <= 59);

  final int hour;
  final int minute;

  String toStorageString() =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  TimeOfDay toTimeOfDay() => TimeOfDay(hour: hour, minute: minute);

  DateTime onDate(DateTime date) =>
      DateTime(date.year, date.month, date.day, hour, minute);

  static DoseTime? fromStorageString(String value) {
    final trimmed = value.trim();

    final legacy = RegExp(
      r'^(\d{1,2}):(\d{2})\s*(AM|PM)$',
      caseSensitive: false,
    ).firstMatch(trimmed);
    if (legacy != null) {
      var hour = int.parse(legacy.group(1)!);
      final minute = int.parse(legacy.group(2)!);
      final period = legacy.group(3)!.toUpperCase();
      if (hour < 1 || hour > 12 || minute > 59) return null;
      hour = hour % 12 + (period == 'PM' ? 12 : 0);
      return DoseTime(hour: hour, minute: minute);
    }

    final modern = RegExp(r'^(\d{2}):(\d{2})$').firstMatch(trimmed);
    if (modern == null) return null;
    final hour = int.parse(modern.group(1)!);
    final minute = int.parse(modern.group(2)!);
    if (hour > 23 || minute > 59) return null;
    return DoseTime(hour: hour, minute: minute);
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DoseTime && hour == other.hour && minute == other.minute;

  @override
  int get hashCode => Object.hash(hour, minute);
}
