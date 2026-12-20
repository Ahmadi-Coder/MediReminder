import '../entities/dose_record.dart';
import '../entities/medicine.dart';
import '../scheduling/dose_schedule.dart';

class AdherenceSummary {
  const AdherenceSummary({
    required this.percentage,
    required this.currentStreak,
    required this.bestStreak,
    required this.taken,
    required this.missed,
    required this.skipped,
    required this.dailyPercentages,
    required this.perMedicinePercentages,
    required this.perWeekdayPercentages,
  });

  final double percentage;
  final int currentStreak;
  final int bestStreak;
  final int taken;
  final int missed;
  final int skipped;
  final List<double> dailyPercentages;
  final Map<String, double> perMedicinePercentages;
  final Map<int, double> perWeekdayPercentages;
}

class AdherenceCalculator {
  const AdherenceCalculator({this.schedule = const DoseSchedule()});

  /// Skipped doses are excluded from taken + missed, the documented denominator.
  static const denominatorRule = 'taken + missed; skipped doses are excluded';

  final DoseSchedule schedule;

  AdherenceSummary calculate({
    required List<Medicine> medicines,
    required List<DoseRecord> records,
    required DateTime now,
    int days = 7,
  }) {
    final firstDay = DateTime(now.year, now.month, now.day - days + 1);
    final endOfToday = DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
    final recordByDose = <String, DoseStatus>{};
    for (final record in records) {
      if (record.scheduledAt.isAfter(now)) continue;
      final key = _key(record.medicineId, record.scheduledAt);
      recordByDose.putIfAbsent(key, () => record.status);
    }
    final doses = <({Medicine medicine, DateTime at, DoseStatus? status})>[];
    for (final medicine in medicines) {
      for (final at in schedule.dosesBetween(medicine, firstDay, endOfToday)) {
        if (at.isAfter(now)) continue;
        doses.add((
          medicine: medicine,
          at: at,
          status: recordByDose[_key(medicine.id, at)],
        ));
      }
    }
    var taken = 0;
    var missed = 0;
    var skipped = 0;
    for (final dose in doses) {
      switch (dose.status) {
        case DoseStatus.taken:
          taken++;
        case DoseStatus.missed:
          missed++;
        case DoseStatus.skipped:
          skipped++;
        case DoseStatus.unknown:
        case null:
          break;
      }
    }
    final total = taken + missed;
    final perMedicine = <String, double>{};
    for (final medicine in medicines) {
      final own = doses.where((dose) => dose.medicine.id == medicine.id);
      final ownTaken = own.where((dose) => dose.status == DoseStatus.taken).length;
      final ownMissed = own.where((dose) => dose.status == DoseStatus.missed).length;
      final denominator = ownTaken + ownMissed;
      perMedicine[medicine.id] = denominator == 0 ? 0 : ownTaken / denominator;
    }
    final perWeekday = <int, double>{};
    for (var weekday = DateTime.monday; weekday <= DateTime.sunday; weekday++) {
      final own = doses.where((dose) => dose.at.weekday == weekday);
      final ownTaken = own.where((dose) => dose.status == DoseStatus.taken).length;
      final ownMissed = own.where((dose) => dose.status == DoseStatus.missed).length;
      final denominator = ownTaken + ownMissed;
      perWeekday[weekday] = denominator == 0 ? 0 : ownTaken / denominator;
    }
    final dailyPercentages = <double>[];
    for (var offset = 0; offset < days; offset++) {
      final date = DateTime(firstDay.year, firstDay.month, firstDay.day + offset);
      final own = doses.where((dose) => _sameDay(dose.at, date));
      final ownTaken = own.where((dose) => dose.status == DoseStatus.taken).length;
      final ownMissed = own.where((dose) => dose.status == DoseStatus.missed).length;
      final denominator = ownTaken + ownMissed;
      dailyPercentages.add(denominator == 0 ? 0 : ownTaken / denominator);
    }
    final streaks = _streaks(doses, firstDay, days, now);
    return AdherenceSummary(
      percentage: total == 0 ? 0 : taken / total,
      currentStreak: streaks.$1,
      bestStreak: streaks.$2,
      taken: taken,
      missed: missed,
      skipped: skipped,
      dailyPercentages: dailyPercentages,
      perMedicinePercentages: perMedicine,
      perWeekdayPercentages: perWeekday,
    );
  }

  (int, int) _streaks(
    List<({Medicine medicine, DateTime at, DoseStatus? status})> doses,
    DateTime first,
    int days,
    DateTime now,
  ) {
    var current = 0;
    var best = 0;
    var running = 0;
    final today = DateTime(now.year, now.month, now.day);
    final completeDays = today.difference(first).inDays;
    for (var offset = 0; offset < completeDays; offset++) {
      final date = DateTime(first.year, first.month, first.day + offset);
      final scheduled = doses.where((dose) => _sameDay(dose.at, date)).toList();
      if (scheduled.isEmpty) continue;
      if (scheduled.every((dose) => dose.status == DoseStatus.taken)) {
        running++;
        if (running > best) best = running;
      } else {
        running = 0;
      }
    }
    for (var offset = completeDays - 1; offset >= 0; offset--) {
      final date = DateTime(first.year, first.month, first.day + offset);
      final scheduled = doses.where((dose) => _sameDay(dose.at, date)).toList();
      if (scheduled.isEmpty) continue;
      if (!scheduled.every((dose) => dose.status == DoseStatus.taken)) break;
      current++;
    }
    return (current, best);
  }

  String _key(String medicineId, DateTime at) =>
      '$medicineId|${at.millisecondsSinceEpoch}';

  bool _sameDay(DateTime left, DateTime right) =>
      left.year == right.year && left.month == right.month && left.day == right.day;
}
