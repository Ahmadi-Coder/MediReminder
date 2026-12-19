import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/core/utils/dose_time.dart';

void main() {
  group('DoseTime', () {
    test('parses legacy and modern formats identically', () {
      expect(
        DoseTime.fromStorageString('08:30 AM'),
        const DoseTime(hour: 8, minute: 30),
      );
      expect(
        DoseTime.fromStorageString('08:30'),
        const DoseTime(hour: 8, minute: 30),
      );
    });

    test('handles noon and midnight', () {
      expect(
        DoseTime.fromStorageString('12:00 AM'),
        const DoseTime(hour: 0, minute: 0),
      );
      expect(
        DoseTime.fromStorageString('12:00 PM'),
        const DoseTime(hour: 12, minute: 0),
      );
    });

    test('round trips storage format', () {
      const time = DoseTime(hour: 23, minute: 7);
      expect(DoseTime.fromStorageString(time.toStorageString()), time);
    });

    test('rejects invalid formats', () {
      expect(DoseTime.fromStorageString('24:00'), isNull);
      expect(DoseTime.fromStorageString('12:60'), isNull);
      expect(DoseTime.fromStorageString('13:15 PM'), isNull);
      expect(DoseTime.fromStorageString('not a time'), isNull);
    });
  });
}
