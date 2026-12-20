import '../../domain/entities/dose_record.dart';
import '../../domain/entities/medicine.dart';
import '../../domain/repositories/dose_history_repository.dart';
import '../../domain/repositories/repository_snapshot.dart';
import '../../domain/services/stock_calculator.dart';
import 'local_data_store.dart';

class LocalDoseHistoryRepository implements DoseHistoryRepository {
  final LocalDataStore _store = LocalDataStore();
  final StockCalculator _stock = const StockCalculator();

  List<DoseRecord> _decode(Object? value) => value is List
      ? value.whereType<Map<String, dynamic>>().map(DoseRecord.fromMap).toList()
      : <DoseRecord>[];

  @override
  Future<List<DoseRecord>> getRecords({DateTime? from, DateTime? to}) async {
    final records = _decode((await _store.read())['doseHistory']);
    return List.unmodifiable(
      records.where((record) {
        if (from != null && record.scheduledAt.isBefore(from)) return false;
        if (to != null && record.scheduledAt.isAfter(to)) return false;
        return true;
      }).toList()..sort((a, b) => b.scheduledAt.compareTo(a.scheduledAt)),
    );
  }

  @override
  Stream<RepositorySnapshot<List<DoseRecord>>> watchRecords() => LocalDataStore
      .changes
      .asyncMap((_) async => RepositorySnapshot(data: await getRecords()));

  @override
  Future<void> recordDose(DoseRecord record, {int? unitsPerDose}) async {
    await _store.transaction((data) {
      final records = _decode(data['doseHistory']);
      final index = records.indexWhere((existing) => existing.id == record.id);
      final previous = index < 0 ? null : records[index];
      if (index < 0) {
        records.add(record);
      } else {
        records[index] = record;
      }

      final medicineMaps = data['medicines'] is List
          ? (data['medicines'] as List)
                .whereType<Map<String, dynamic>>()
                .toList()
          : <Map<String, dynamic>>[];
      final medicineIndex = medicineMaps.indexWhere(
        (map) => map['id']?.toString() == record.medicineId,
      );
      if (medicineIndex >= 0) {
        try {
          final medicine = Medicine.fromMap(medicineMaps[medicineIndex]);
          final effectiveUnits = unitsPerDose ?? medicine.unitsPerDose;
          final stock = _stock.stockAfterStatusChange(
            currentStock: medicine.stock,
            unitsPerDose: effectiveUnits,
            previousStatus: previous?.status,
            nextStatus: record.status,
          );
          medicineMaps[medicineIndex] = medicine
              .copyWith(
                stock: stock,
                refillNotified: stock > medicine.stock
                    ? false
                    : medicine.refillNotified,
              )
              .toMap();
          data['medicines'] = medicineMaps;
        } on FormatException {
          // Keep history even when its medicine has an invalid legacy record.
        }
      }
      data['doseHistory'] = records.map((item) => item.toMap()).toList();
    });
  }
}
