import '../entities/dose_record.dart';

abstract class DoseHistoryRepository {
  Future<List<DoseRecord>> getRecords({DateTime? from, DateTime? to});
  Stream<List<DoseRecord>> watchRecords();

  /// Idempotently upserts a dose and adjusts stock in the same transaction.
  Future<void> recordDose(DoseRecord record, {int? unitsPerDose});
}
