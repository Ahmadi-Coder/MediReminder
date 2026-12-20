enum ScheduleType { daily, everyNDays, weekdays, course }

class Medicine {
  Medicine({
    required this.id,
    required this.name,
    required this.dosage,
    required this.type,
    required this.frequency,
    required this.stock,
    required this.times,
    this.notes = '',
    this.scheduleType = ScheduleType.daily,
    this.intervalDays = 1,
    this.weekdays = const [],
    DateTime? startDate,
    this.endDate,
    this.courseDays,
    this.unitsPerDose = 1,
    this.refillThresholdDays = 3,
    this.refillNotified = false,
  }) : startDate = _dateOnly(startDate ?? DateTime.now());

  final String id;
  final String name;
  final String dosage;
  final String type;
  final String frequency;
  final int stock;
  final List<String> times;
  final String notes;
  final ScheduleType scheduleType;
  final int intervalDays;
  final List<int> weekdays;
  final DateTime startDate;
  final DateTime? endDate;
  final int? courseDays;
  final int unitsPerDose;
  final int refillThresholdDays;
  final bool refillNotified;

  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  Map<String, Object?> toMap() => {
    'id': id,
    'name': name,
    'dosage': dosage,
    'type': type,
    'frequency': frequency,
    'stock': stock,
    'times': times,
    'notes': notes,
    'scheduleType': scheduleType.name,
    'intervalDays': intervalDays,
    'weekdays': weekdays,
    'startDate': startDate.toIso8601String(),
    'endDate': endDate?.toIso8601String(),
    'courseDays': courseDays,
    'unitsPerDose': unitsPerDose,
    'refillThresholdDays': refillThresholdDays,
    'refillNotified': refillNotified,
  };

  factory Medicine.fromMap(Map<String, dynamic> map) {
    final id = map['id']?.toString().trim() ?? '';
    final name = map['name']?.toString().trim() ?? '';
    final dosage = map['dosage']?.toString().trim() ?? '';
    final rawTimes = map['times'];
    final times = rawTimes is List
        ? rawTimes
              .map((time) => time?.toString().trim() ?? '')
              .where(_isValidTime)
              .toList()
        : <String>[];
    if (id.isEmpty || name.isEmpty || dosage.isEmpty || times.isEmpty) {
      throw const FormatException(
        'Medicine record is missing required fields.',
      );
    }
    final rawType = map['scheduleType']?.toString();
    final scheduleType = ScheduleType.values.firstWhere(
      (value) => value.name == rawType,
      orElse: () => ScheduleType.daily,
    );
    DateTime? parseDate(Object? value) {
      if (value is DateTime) return _dateOnly(value);
      return value is String ? DateTime.tryParse(value)?.letDateOnly : null;
    }

    return Medicine(
      id: id,
      name: name,
      dosage: dosage,
      type: map['type']?.toString() ?? 'Tablet',
      frequency: map['frequency']?.toString() ?? 'Once daily',
      stock: map['stock'] is num
          ? (map['stock'] as num).toInt().clamp(0, 1 << 31).toInt()
          : 0,
      times: times,
      notes: map['notes']?.toString() ?? '',
      scheduleType: scheduleType,
      intervalDays: map['intervalDays'] is num
          ? (map['intervalDays'] as num).toInt()
          : 1,
      weekdays: map['weekdays'] is List
          ? (map['weekdays'] as List)
                .whereType<num>()
                .map((day) => day.toInt())
                .where(
                  (day) => day >= DateTime.monday && day <= DateTime.sunday,
                )
                .toSet()
                .toList()
          : const [],
      startDate: parseDate(map['startDate']) ?? DateTime.now(),
      endDate: parseDate(map['endDate']),
      courseDays: map['courseDays'] is num
          ? (map['courseDays'] as num).toInt()
          : null,
      unitsPerDose: map['unitsPerDose'] is num
          ? (map['unitsPerDose'] as num).toInt().clamp(1, 100000).toInt()
          : 1,
      refillThresholdDays: map['refillThresholdDays'] is num
          ? (map['refillThresholdDays'] as num).toInt().clamp(0, 365).toInt()
          : 3,
      refillNotified: map['refillNotified'] == true,
    );
  }

  static bool _isValidTime(String value) => RegExp(
    r'^(?:(?:[01]\d|2[0-3]):[0-5]\d|(?:0?[1-9]|1[0-2]):[0-5]\d\s*(?:AM|PM))$',
    caseSensitive: false,
  ).hasMatch(value);

  Medicine copyWith({
    String? name,
    String? dosage,
    String? type,
    String? frequency,
    int? stock,
    List<String>? times,
    String? notes,
    ScheduleType? scheduleType,
    int? intervalDays,
    List<int>? weekdays,
    DateTime? startDate,
    DateTime? endDate,
    bool clearEndDate = false,
    int? courseDays,
    int? unitsPerDose,
    int? refillThresholdDays,
    bool? refillNotified,
  }) => Medicine(
    id: id,
    name: name ?? this.name,
    dosage: dosage ?? this.dosage,
    type: type ?? this.type,
    frequency: frequency ?? this.frequency,
    stock: stock ?? this.stock,
    times: times ?? this.times,
    notes: notes ?? this.notes,
    scheduleType: scheduleType ?? this.scheduleType,
    intervalDays: intervalDays ?? this.intervalDays,
    weekdays: weekdays ?? this.weekdays,
    startDate: startDate ?? this.startDate,
    endDate: clearEndDate ? null : endDate ?? this.endDate,
    courseDays: courseDays ?? this.courseDays,
    unitsPerDose: unitsPerDose ?? this.unitsPerDose,
    refillThresholdDays: refillThresholdDays ?? this.refillThresholdDays,
    refillNotified: refillNotified ?? this.refillNotified,
  );
}

extension on DateTime {
  DateTime get letDateOnly => DateTime(year, month, day);
}
