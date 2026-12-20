import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/domain/entities/dose_record.dart';
import 'package:medi_reminder/domain/entities/medicine.dart';
import 'package:medi_reminder/domain/services/missed_dose_detector.dart';

void main() {
  const detector = MissedDoseDetector();
  final medicine = Medicine(
    id: 'm1',
    name: 'Medicine',
    dosage: '1 tablet',
    type: 'Tablet',
    frequency: 'Once daily',
    stock: 20,
    times: const ['08:00', '10:00'],
    startDate: DateTime(2026, 12, 10),
  );

  test('60 minute grace period excludes recent and future doses', () {
    final records = detector.detect(
      medicines: [medicine],
      existingRecords: [],
      now: DateTime(2026, 12, 10, 10, 30),
    );
    expect(records, hasLength(1));
    expect(records.single.scheduledAt, DateTime(2026, 12, 10, 8));
    expect(records.single.status, DoseStatus.missed);
  });

  test('detector does not recreate records already present', () {
    final existing = DoseRecord(
      id: doseRecordId('m1', DateTime(2026, 12, 10, 8)),
      medicineId: 'm1',
      medicineName: 'Medicine',
      dosage: '1 tablet',
      scheduledAt: DateTime(2026, 12, 10, 8),
      status: DoseStatus.taken,
    );
    final records = detector.detect(
      medicines: [medicine],
      existingRecords: [existing],
      now: DateTime(2026, 12, 10, 12),
    );
    expect(records.map((record) => record.scheduledAt), [
      DateTime(2026, 12, 10, 10),
    ]);
  });

  test('lookback and medicine start date bound detection', () {
    final lateMedicine = medicine.copyWith(startDate: DateTime(2026, 12, 11));
    final records = detector.detect(
      medicines: [lateMedicine],
      existingRecords: [],
      now: DateTime(2026, 12, 10, 12),
      lookback: const Duration(hours: 2),
    );
    expect(records, isEmpty);
  });
}
