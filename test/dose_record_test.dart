import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/domain/entities/dose_record.dart';

void main() {
  test('legacy Taken status is read case-insensitively and preserved', () {
    final record = DoseRecord.fromMap({
      'id': 'legacy-1',
      'medicineId': 'medicine-1',
      'medicineName': 'Medicine',
      'dosage': '1 tablet',
      'scheduledAt': '2026-12-10T08:00:00.000',
      'status': 'tAkEn',
    });
    expect(record.status, DoseStatus.taken);
    expect(record.toMap()['status'], 'Taken');
  });

  test('unknown status does not throw or become taken', () {
    final record = DoseRecord.fromMap({
      'id': 'legacy-2',
      'medicineId': 'medicine-1',
      'medicineName': 'Medicine',
      'dosage': '1 tablet',
      'scheduledAt': '2026-12-10T08:00:00.000',
      'status': 'other',
    });
    expect(record.status, DoseStatus.unknown);
  });
}
