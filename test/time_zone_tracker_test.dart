import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/domain/services/time_zone_tracker.dart';

void main() {
  test('records the initial zone and detects only actual changes', () {
    final tracker = TimeZoneChangeTracker();
    expect(tracker.update('Asia/Karachi'), isFalse);
    expect(tracker.update('Asia/Karachi'), isFalse);
    expect(tracker.update('Europe/London'), isTrue);
    expect(tracker.update('Europe/London'), isFalse);
  });
}
