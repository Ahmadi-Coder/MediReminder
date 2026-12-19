class MedicineTime {
  static DateTime? onDate(String value, DateTime date) {
    final match = RegExp(
      r'^(\d{1,2}):(\d{2})\s*(AM|PM)$',
      caseSensitive: false,
    ).firstMatch(value.trim());
    if (match == null) return null;

    var hour = int.parse(match.group(1)!);
    final minute = int.parse(match.group(2)!);
    final period = match.group(3)!.toUpperCase();
    if (hour < 1 || hour > 12 || minute > 59) return null;
    hour = hour % 12 + (period == 'PM' ? 12 : 0);
    return DateTime(date.year, date.month, date.day, hour, minute);
  }
}
