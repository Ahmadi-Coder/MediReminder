enum DoseStatus { taken, missed, skipped, unknown }

extension DoseStatusValue on DoseStatus {
  String get storageValue => switch (this) {
    DoseStatus.taken => 'Taken',
    DoseStatus.missed => 'Missed',
    DoseStatus.skipped => 'Skipped',
    DoseStatus.unknown => 'Unknown',
  };

  static DoseStatus parse(Object? value) {
    final normalized = value?.toString().trim().toLowerCase();
    return switch (normalized) {
      'taken' => DoseStatus.taken,
      'missed' => DoseStatus.missed,
      'skipped' => DoseStatus.skipped,
      _ => DoseStatus.unknown,
    };
  }
}

class DoseRecord {
  const DoseRecord({
    required this.id,
    required this.medicineId,
    required this.medicineName,
    required this.dosage,
    required this.scheduledAt,
    required this.status,
    this.skipReason,
  });

  final String id;
  final String medicineId;
  final String medicineName;
  final String dosage;
  final DateTime scheduledAt;
  final DoseStatus status;
  final String? skipReason;

  Map<String, dynamic> toMap() => {
    'id': id,
    'medicineId': medicineId,
    'medicineName': medicineName,
    'dosage': dosage,
    'scheduledAt': scheduledAt.toIso8601String(),
    'status': status.storageValue,
    'skipReason': skipReason,
  };

  factory DoseRecord.fromMap(Map<String, dynamic> map) => DoseRecord(
    id: map['id']?.toString() ?? '',
    medicineId: map['medicineId']?.toString() ?? '',
    medicineName: map['medicineName']?.toString() ?? '',
    dosage: map['dosage']?.toString() ?? '',
    scheduledAt:
        DateTime.tryParse(map['scheduledAt']?.toString() ?? '') ??
        DateTime.fromMillisecondsSinceEpoch(0),
    status: DoseStatusValue.parse(map['status']),
    skipReason: map['skipReason']?.toString(),
  );

  DoseRecord copyWith({
    DoseStatus? status,
    String? skipReason,
    bool clearSkipReason = false,
  }) => DoseRecord(
    id: id,
    medicineId: medicineId,
    medicineName: medicineName,
    dosage: dosage,
    scheduledAt: scheduledAt,
    status: status ?? this.status,
    skipReason: clearSkipReason ? null : skipReason ?? this.skipReason,
  );
}
