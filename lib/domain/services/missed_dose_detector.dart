import '../entities/dose_record.dart';
import '../entities/medicine.dart';
import '../scheduling/dose_schedule.dart';

class MissedDoseDetector {
  const MissedDoseDetector({this.gracePeriod = const Duration(minutes: 60)});

  final Duration gracePeriod;

  List<DoseRecord> detect({
    required List<Medicine> medicines,
    required List<DoseRecord> existingRecords,
    required DateTime now,
    Duration lookback = const Duration(days: 7),
  }) {
    final earliest = now.subtract(lookback);
    final cutoff = now.subtract(gracePeriod);
    final known = existingRecords
        .map(
          (record) =>
              '${record.medicineId}|${record.scheduledAt.millisecondsSinceEpoch}',
        )
        .toSet();
    final detector = const DoseSchedule();
    final missed = <DoseRecord>[];
    for (final medicine in medicines) {
      final from = medicine.startDate.isAfter(earliest)
          ? medicine.startDate
          : earliest;
      if (cutoff.isBefore(from)) continue;
      for (final scheduledAt in detector.dosesBetween(medicine, from, cutoff)) {
        final id = doseRecordId(medicine.id, scheduledAt);
        if (known.contains(
          '${medicine.id}|${scheduledAt.millisecondsSinceEpoch}',
        )) {
          continue;
        }
        missed.add(
          DoseRecord(
            id: id,
            medicineId: medicine.id,
            medicineName: medicine.name,
            dosage: medicine.dosage,
            scheduledAt: scheduledAt,
            status: DoseStatus.missed,
          ),
        );
      }
    }
    return missed;
  }
}

String doseRecordId(String medicineId, DateTime scheduledAt) =>
    '$medicineId-${scheduledAt.millisecondsSinceEpoch}';
