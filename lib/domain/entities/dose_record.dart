class DoseRecord {
  const DoseRecord({
    required this.id,
    required this.medicineId,
    required this.medicineName,
    required this.dosage,
    required this.scheduledAt,
    required this.status,
  });

  final String id;
  final String medicineId;
  final String medicineName;
  final String dosage;
  final DateTime scheduledAt;
  final String status;

  Map<String, Object> toMap() => {
    'id': id,
    'medicineId': medicineId,
    'medicineName': medicineName,
    'dosage': dosage,
    'scheduledAt': scheduledAt.toIso8601String(),
    'status': status,
  };

  factory DoseRecord.fromMap(Map<String, dynamic> map) => DoseRecord(
    id: map['id'] as String,
    medicineId: map['medicineId'] as String,
    medicineName: map['medicineName'] as String,
    dosage: map['dosage'] as String,
    scheduledAt: DateTime.parse(map['scheduledAt'] as String),
    status: map['status'] as String,
  );
}
