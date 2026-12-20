import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/data/repositories/local_dose_history_repository.dart';
import 'package:medi_reminder/data/repositories/local_medicine_repository.dart';
import 'package:medi_reminder/domain/entities/dose_record.dart';
import 'package:medi_reminder/domain/entities/medicine.dart';
import 'package:medi_reminder/domain/services/missed_dose_detector.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.withData({});
  });

  test('local live streams publish medicine and dose changes', () async {
    final medicines = LocalMedicineRepository();
    final history = LocalDoseHistoryRepository();
    final medicine = Medicine(
      id: 'medicine-1',
      name: 'Medicine',
      dosage: '1 tablet',
      type: 'tablet',
      frequency: 'daily',
      stock: 10,
      times: const ['08:00'],
    );

    final medicineUpdate = medicines.watchMedicines().first;
    final historyAfterMedicineWrite = history.watchRecords().first;
    await medicines.addMedicine(medicine);

    final medicineSnapshot = await medicineUpdate;
    expect(medicineSnapshot.isFromCache, isFalse);
    expect(medicineSnapshot.data.single.id, medicine.id);
    expect((await historyAfterMedicineWrite).data, isEmpty);

    final scheduledAt = DateTime(2026, 12, 20, 8);
    final doseUpdate = history.watchRecords().first;
    await history.recordDose(
      DoseRecord(
        id: doseRecordId(medicine.id, scheduledAt),
        medicineId: medicine.id,
        medicineName: medicine.name,
        dosage: medicine.dosage,
        scheduledAt: scheduledAt,
        status: DoseStatus.taken,
      ),
    );

    final doseSnapshot = await doseUpdate;
    expect(doseSnapshot.isFromCache, isFalse);
    expect(doseSnapshot.data.single.status, DoseStatus.taken);
  });
}
