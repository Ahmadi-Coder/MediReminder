import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/data/repositories/local_dose_history_repository.dart';
import 'package:medi_reminder/domain/entities/dose_record.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('persists taken doses and ignores duplicate records', () async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    final repository = LocalDoseHistoryRepository();
    final record = DoseRecord(
      id: 'alarm-123',
      medicineId: 'medicine-1',
      medicineName: 'Panadol',
      dosage: '500 mg',
      scheduledAt: DateTime(2026, 12, 15, 8),
      status: 'Taken',
    );

    await repository.recordTaken(record);
    await repository.recordTaken(record);

    final records = await repository.getRecords();
    expect(records, hasLength(1));
    expect(records.single.medicineName, 'Panadol');
    expect(records.single.status, 'Taken');
    expect(records.single.scheduledAt, record.scheduledAt);
  });
}
