import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/domain/entities/medicine.dart';
import 'package:medi_reminder/domain/scheduling/dose_schedule.dart';

Medicine _medicine({
  ScheduleType type = ScheduleType.daily,
  DateTime? start,
  DateTime? end,
  int interval = 2,
  List<int> weekdays = const [],
  int? courseDays,
  List<String> times = const ['08:00', '20:00'],
}) => Medicine(
  id: 'm1',
  name: 'Medicine',
  dosage: '1 tablet',
  type: 'Tablet',
  frequency: 'legacy',
  stock: 30,
  times: times,
  scheduleType: type,
  startDate: start ?? DateTime(2026, 1, 1),
  endDate: end,
  intervalDays: interval,
  weekdays: weekdays,
  courseDays: courseDays,
);

void main() {
  const schedule = DoseSchedule();

  test('legacy daily schedules preserve all reminder times', () {
    final medicine = _medicine();
    expect(schedule.isScheduledOn(medicine, DateTime(2026, 1, 2)), isTrue);
    expect(
      schedule.dosesBetween(
        medicine,
        DateTime(2026, 1, 2, 8),
        DateTime(2026, 1, 2, 20),
      ),
      [DateTime(2026, 1, 2, 8), DateTime(2026, 1, 2, 20)],
    );
  });

  test('every N days is anchored on start and respects inclusive end date', () {
    final medicine = _medicine(
      type: ScheduleType.everyNDays,
      start: DateTime(2026, 1, 1),
      end: DateTime(2026, 1, 5),
      interval: 2,
      times: const ['08:00'],
    );
    expect(schedule.isScheduledOn(medicine, DateTime(2026, 1, 1)), isTrue);
    expect(schedule.isScheduledOn(medicine, DateTime(2026, 1, 2)), isFalse);
    expect(schedule.isScheduledOn(medicine, DateTime(2026, 1, 3)), isTrue);
    expect(schedule.isScheduledOn(medicine, DateTime(2026, 1, 5)), isTrue);
    expect(schedule.isScheduledOn(medicine, DateTime(2026, 1, 6)), isFalse);
  });

  test('weekday schedules use ISO weekday values', () {
    final medicine = _medicine(
      type: ScheduleType.weekdays,
      weekdays: const [DateTime.monday, DateTime.wednesday, DateTime.friday],
    );
    expect(schedule.isScheduledOn(medicine, DateTime(2026, 1, 5)), isTrue);
    expect(schedule.isScheduledOn(medicine, DateTime(2026, 1, 6)), isFalse);
  });

  test('course end is inclusive across leap day and month boundary', () {
    final medicine = _medicine(
      type: ScheduleType.course,
      start: DateTime(2028, 2, 28),
      courseDays: 3,
      times: const ['08:00'],
    );
    expect(schedule.isScheduledOn(medicine, DateTime(2028, 2, 29)), isTrue);
    expect(schedule.isScheduledOn(medicine, DateTime(2028, 3, 1)), isTrue);
    expect(schedule.isScheduledOn(medicine, DateTime(2028, 3, 2)), isFalse);
  });

  test('doses per day average accounts for interval and weekdays', () {
    expect(
      schedule.dosesPerDayAverage(
        _medicine(type: ScheduleType.everyNDays, interval: 4),
      ),
      0.5,
    );
    expect(
      schedule.dosesPerDayAverage(
        _medicine(type: ScheduleType.weekdays, weekdays: const [1, 3, 5]),
      ),
      closeTo(6 / 7, 0.0001),
    );
  });
}
