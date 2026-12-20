import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/domain/entities/dose_record.dart';
import 'package:medi_reminder/domain/entities/medicine.dart';
import 'package:medi_reminder/domain/services/adherence_calculator.dart';
import 'package:medi_reminder/domain/services/missed_dose_detector.dart';

void main() {
  const calculator = AdherenceCalculator();
  final medicine = Medicine(
    id: 'm1',
    name: 'Medicine',
    dosage: '1 tablet',
    type: 'Tablet',
    frequency: 'daily',
    stock: 20,
    times: const ['08:00'],
    startDate: DateTime(2026, 12, 1),
  );

  DoseRecord record(int day, DoseStatus status) {
    final scheduledAt = DateTime(2026, 12, day, 8);
    return DoseRecord(
      id: doseRecordId('m1', scheduledAt),
      medicineId: 'm1',
      medicineName: 'Medicine',
      dosage: '1 tablet',
      scheduledAt: scheduledAt,
      status: status,
    );
  }

  test('skips are excluded from adherence denominator', () {
    final summary = calculator.calculate(
      medicines: [medicine],
      records: [
        record(1, DoseStatus.taken),
        record(2, DoseStatus.missed),
        record(3, DoseStatus.skipped),
      ],
      now: DateTime(2026, 12, 3, 23),
      days: 3,
    );
    expect(summary.percentage, 0.5);
    expect(summary.taken, 1);
    expect(summary.missed, 1);
    expect(summary.skipped, 1);
  });

  test('streak counts complete scheduled days and breaks on missing data', () {
    final summary = calculator.calculate(
      medicines: [medicine],
      records: [record(1, DoseStatus.taken), record(2, DoseStatus.taken)],
      now: DateTime(2026, 12, 3, 23),
      days: 3,
    );
    expect(summary.currentStreak, 2);
    expect(summary.bestStreak, 2);
  });

  test('days without a scheduled weekday dose do not break streaks', () {
    final weekdayMedicine = medicine.copyWith(
      scheduleType: ScheduleType.weekdays,
      weekdays: const [DateTime.monday, DateTime.wednesday, DateTime.friday],
    );
    final summary = calculator.calculate(
      medicines: [weekdayMedicine],
      records: [
        record(2, DoseStatus.taken),
        record(4, DoseStatus.taken),
      ],
      now: DateTime(2026, 12, 5, 23),
      days: 4,
    );
    expect(summary.bestStreak, 2);
  });
}
