import '../entities/dose_record.dart';

abstract class DoseHistoryRepository {
  Future<List<DoseRecord>> getRecords({DateTime? from, DateTime? to});

  /// Idempotently upserts a dose and adjusts stock in the same transaction.
  Future<void> recordDose(DoseRecord record, {int? unitsPerDose});
}
