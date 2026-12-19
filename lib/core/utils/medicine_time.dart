import 'dose_time.dart';

class MedicineTime {
  static DateTime? onDate(String value, DateTime date) {
    final doseTime = DoseTime.fromStorageString(value);
    return doseTime?.onDate(date);
  }
}
