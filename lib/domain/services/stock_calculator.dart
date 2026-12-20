import '../entities/medicine.dart';
import '../entities/dose_record.dart';
import '../scheduling/dose_schedule.dart';

class StockCalculator {
  const StockCalculator({this.schedule = const DoseSchedule()});

  final DoseSchedule schedule;

  int stockAfterStatusChange({
    required int currentStock,
    required int unitsPerDose,
    required DoseStatus? previousStatus,
    required DoseStatus nextStatus,
  }) {
    final wasTaken = previousStatus == DoseStatus.taken;
    final willBeTaken = nextStatus == DoseStatus.taken;
    if (wasTaken == willBeTaken) return currentStock < 0 ? 0 : currentStock;
    final delta =
        (unitsPerDose < 1 ? 1 : unitsPerDose) * (willBeTaken ? -1 : 1);
    return (currentStock + delta).clamp(0, 1 << 31).toInt();
  }

  double daysRemaining(Medicine medicine) {
    final perDay =
        schedule.dosesPerDayAverage(medicine) * medicine.unitsPerDose;
    if (perDay <= 0) return double.infinity;
    return medicine.stock / perDay;
  }

  bool isLowStock(Medicine medicine) =>
      daysRemaining(medicine) <= medicine.refillThresholdDays;
}
