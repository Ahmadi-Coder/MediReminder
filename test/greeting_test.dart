import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/core/utils/greeting.dart';

void main() {
  group('greetingKeyFor', () {
    test('uses exact boundaries', () {
      expect(greetingKeyFor(DateTime(2026, 1, 1, 4, 59)), 'night');
      expect(greetingKeyFor(DateTime(2026, 1, 1, 5)), 'morning');
      expect(greetingKeyFor(DateTime(2026, 1, 1, 11, 59)), 'morning');
      expect(greetingKeyFor(DateTime(2026, 1, 1, 12)), 'afternoon');
      expect(greetingKeyFor(DateTime(2026, 1, 1, 16, 59)), 'afternoon');
      expect(greetingKeyFor(DateTime(2026, 1, 1, 17)), 'evening');
      expect(greetingKeyFor(DateTime(2026, 1, 1, 20, 59)), 'evening');
      expect(greetingKeyFor(DateTime(2026, 1, 1, 21)), 'night');
    });
  });
}
