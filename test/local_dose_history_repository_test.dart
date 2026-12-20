import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/data/repositories/local_dose_history_repository.dart';
import 'package:medi_reminder/domain/entities/dose_record.dart';
import 'package:medi_reminder/domain/entities/medicine.dart';
import 'package:medi_reminder/data/repositories/local_medicine_repository.dart';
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
      status: DoseStatus.taken,
    );

    await repository.recordDose(record);
    await repository.recordDose(record);

    final records = await repository.getRecords();
    expect(records, hasLength(1));
    expect(records.single.medicineName, 'Panadol');
    expect(records.single.status, DoseStatus.taken);
    expect(records.single.scheduledAt, record.scheduledAt);
  });

  test('status upserts adjust local stock atomically and only once', () async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    final medicines = LocalMedicineRepository();
    final history = LocalDoseHistoryRepository();
    await medicines.addMedicine(
      Medicine(
        id: 'medicine-1',
        name: 'Panadol',
        dosage: '500 mg',
        type: 'Tablet',
        frequency: 'daily',
        stock: 5,
        unitsPerDose: 2,
        times: const ['08:00'],
      ),
    );
    final record = DoseRecord(
      id: 'medicine-1-123',
      medicineId: 'medicine-1',
      medicineName: 'Panadol',
      dosage: '500 mg',
      scheduledAt: DateTime(2026, 12, 15, 8),
      status: DoseStatus.missed,
    );

    await history.recordDose(record);
    await history.recordDose(record.copyWith(status: DoseStatus.taken));
    await history.recordDose(record.copyWith(status: DoseStatus.taken));
    expect((await medicines.getMedicines()).single.stock, 3);

    await history.recordDose(record.copyWith(status: DoseStatus.skipped));
    expect((await medicines.getMedicines()).single.stock, 5);
    expect((await history.getRecords()).single.status, DoseStatus.skipped);
  });
}
