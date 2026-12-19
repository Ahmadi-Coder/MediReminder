import '../entities/dose_record.dart';

abstract class DoseHistoryRepository {
  Future<List<DoseRecord>> getRecords();
  Future<void> recordTaken(DoseRecord record);
}
