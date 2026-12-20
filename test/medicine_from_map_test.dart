import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/domain/entities/medicine.dart';

void main() {
  Map<String, dynamic> record({
    String id = 'medicine-1',
    String name = 'Medicine name',
    String dosage = '1 tablet',
    dynamic times = const ['08:30 AM'],
  }) => {
    'id': id,
    'name': name,
    'dosage': dosage,
    'times': times,
  };

  test('keeps valid legacy time strings and existing data defaults', () {
    final medicine = Medicine.fromMap(record());

    expect(medicine.id, 'medicine-1');
    expect(medicine.times, ['08:30 AM']);
    expect(medicine.type, 'Tablet');
    expect(medicine.frequency, 'Once daily');
  });

  test('rejects records with a missing or blank id', () {
    expect(() => Medicine.fromMap(record(id: '')), throwsFormatException);
    final missingId = record()..remove('id');
    expect(() => Medicine.fromMap(missingId), throwsFormatException);
  });

  test('rejects records with no valid reminder time', () {
    expect(
      () => Medicine.fromMap(record(times: const [])),
      throwsFormatException,
    );
    expect(
      () => Medicine.fromMap(record(times: const ['not a time'])),
      throwsFormatException,
    );
    expect(
      () => Medicine.fromMap(record(times: const ['25:90'])),
      throwsFormatException,
    );
  });

  test('keeps only valid times when a record contains mixed values', () {
    final medicine = Medicine.fromMap(
      record(times: const ['08:30 AM', 'junk', '20:15']),
    );

    expect(medicine.times, ['08:30 AM', '20:15']);
  });

  test('rejects missing required medicine text instead of inventing it', () {
    expect(() => Medicine.fromMap(record(name: '')), throwsFormatException);
    expect(() => Medicine.fromMap(record(dosage: '')), throwsFormatException);
  });
}
