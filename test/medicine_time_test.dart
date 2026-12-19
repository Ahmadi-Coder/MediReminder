import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/core/utils/medicine_time.dart';

void main() {
  group('MedicineTime.onDate', () {
    final date = DateTime(2026, 5, 6);

    test('parses AM and PM times on the supplied date', () {
      expect(
        MedicineTime.onDate('08:15 AM', date),
        DateTime(2026, 5, 6, 8, 15),
      );
      expect(
        MedicineTime.onDate('12:30 PM', date),
        DateTime(2026, 5, 6, 12, 30),
      );
      expect(
        MedicineTime.onDate('12:30 AM', date),
        DateTime(2026, 5, 6, 0, 30),
      );
    });

    test('rejects invalid or unsupported time strings', () {
      expect(MedicineTime.onDate('13:15 PM', date), isNull);
      expect(MedicineTime.onDate('08:60 AM', date), isNull);
      expect(MedicineTime.onDate('not a time', date), isNull);
    });

    test('parses new HH:mm storage format', () {
      expect(MedicineTime.onDate('08:15', date), DateTime(2026, 5, 6, 8, 15));
      expect(MedicineTime.onDate('00:30', date), DateTime(2026, 5, 6, 0, 30));
      expect(MedicineTime.onDate('23:59', date), DateTime(2026, 5, 6, 23, 59));
    });
  });
}
