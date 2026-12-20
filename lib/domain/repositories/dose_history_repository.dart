import '../entities/dose_record.dart';
import 'repository_snapshot.dart';

abstract class DoseHistoryRepository {
  Future<List<DoseRecord>> getRecords({DateTime? from, DateTime? to});
  Stream<RepositorySnapshot<List<DoseRecord>>> watchRecords();

  /// Idempotently upserts a dose and adjusts stock in the same transaction.
  Future<void> recordDose(DoseRecord record, {int? unitsPerDose});
}
