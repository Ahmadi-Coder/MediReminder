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
  });

  final String id;
  final String name;
  final String dosage;
  final String type;
  final String frequency;
  final int stock;
  final List<String> times;
  final String notes;

  Map<String, Object> toMap() => {
    'id': id,
    'name': name,
    'dosage': dosage,
    'type': type,
    'frequency': frequency,
    'stock': stock,
    'times': times,
    'notes': notes,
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
      throw const FormatException('Medicine record is missing required fields.');
    }
    return Medicine(
      id: id,
      name: name,
      dosage: dosage,
      type: map['type']?.toString() ?? 'Tablet',
      frequency: map['frequency']?.toString() ?? 'Once daily',
      stock: (map['stock'] is num)
          ? (map['stock'] as num).toInt().clamp(0, 1 << 31).toInt()
          : 0,
      times: times,
      notes: map['notes']?.toString() ?? '',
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
  }) {
    return Medicine(
      id: id,
      name: name ?? this.name,
      dosage: dosage ?? this.dosage,
      type: type ?? this.type,
      frequency: frequency ?? this.frequency,
      stock: stock ?? this.stock,
      times: times ?? this.times,
      notes: notes ?? this.notes,
    );
  }
}
