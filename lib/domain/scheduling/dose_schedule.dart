import '../entities/medicine.dart';

class DoseSchedule {
  const DoseSchedule();

  bool isScheduledOn(Medicine medicine, DateTime date) {
    final day = DateTime(date.year, date.month, date.day);
    if (day.isBefore(medicine.startDate)) return false;
    final endDate =
        medicine.endDate ??
        (medicine.scheduleType == ScheduleType.course &&
                medicine.courseDays != null
            ? DateTime(
                medicine.startDate.year,
                medicine.startDate.month,
                medicine.startDate.day + medicine.courseDays! - 1,
              )
            : null);
    if (endDate != null && day.isAfter(endDate)) return false;
    switch (medicine.scheduleType) {
      case ScheduleType.daily:
      case ScheduleType.course:
        return true;
      case ScheduleType.everyNDays:
        final interval = medicine.intervalDays < 2 ? 2 : medicine.intervalDays;
        final scheduledDay = DateTime.utc(day.year, day.month, day.day);
        final startDay = DateTime.utc(
          medicine.startDate.year,
          medicine.startDate.month,
          medicine.startDate.day,
        );
        return scheduledDay.difference(startDay).inDays % interval == 0;
      case ScheduleType.weekdays:
        return medicine.weekdays.contains(day.weekday);
    }
  }

  List<DateTime> dosesBetween(Medicine medicine, DateTime from, DateTime to) {
    if (to.isBefore(from) || medicine.times.isEmpty) return const [];
    final first = DateTime(from.year, from.month, from.day);
    final last = DateTime(to.year, to.month, to.day);
    final doses = <DateTime>[];
    for (
      var day = first;
      !day.isAfter(last);
      day = DateTime(day.year, day.month, day.day + 1)
    ) {
      if (!isScheduledOn(medicine, day)) continue;
      for (final time in medicine.times) {
        final dose = _doseOnDate(time, day);
        if (dose != null && !dose.isBefore(from) && !dose.isAfter(to)) {
          doses.add(dose);
        }
      }
    }
    doses.sort();
    return doses;
  }

  double dosesPerDayAverage(Medicine medicine) {
    final timesPerScheduledDay = medicine.times.length.toDouble();
    switch (medicine.scheduleType) {
      case ScheduleType.daily:
      case ScheduleType.course:
        return timesPerScheduledDay;
      case ScheduleType.everyNDays:
        final interval = medicine.intervalDays < 2 ? 2 : medicine.intervalDays;
        return timesPerScheduledDay / interval;
      case ScheduleType.weekdays:
        return timesPerScheduledDay * medicine.weekdays.length / 7;
    }
  }

  DateTime? _doseOnDate(String value, DateTime date) {
    final modern = RegExp(r'^(\d{2}):(\d{2})$').firstMatch(value.trim());
    if (modern != null) {
      final hour = int.parse(modern.group(1)!);
      final minute = int.parse(modern.group(2)!);
      if (hour > 23 || minute > 59) return null;
      return DateTime(date.year, date.month, date.day, hour, minute);
    }
    final legacy = RegExp(
      r'^(\d{1,2}):(\d{2})\s*(AM|PM)$',
      caseSensitive: false,
    ).firstMatch(value.trim());
    if (legacy == null) return null;
    var hour = int.parse(legacy.group(1)!);
    final minute = int.parse(legacy.group(2)!);
    if (hour < 1 || hour > 12 || minute > 59) return null;
    hour = hour % 12 + (legacy.group(3)!.toUpperCase() == 'PM' ? 12 : 0);
    return DateTime(date.year, date.month, date.day, hour, minute);
  }
}
