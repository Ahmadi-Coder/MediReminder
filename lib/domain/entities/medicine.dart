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

  factory Medicine.fromMap(Map<String, dynamic> map) => Medicine(
    id: map['id'] as String,
    name: map['name'] as String,
    dosage: map['dosage'] as String,
    type: map['type'] as String,
    frequency: map['frequency'] as String,
    stock: (map['stock'] as num).toInt(),
    times: List<String>.from(map['times'] as List),
    notes: map['notes'] as String? ?? '',
  );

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
