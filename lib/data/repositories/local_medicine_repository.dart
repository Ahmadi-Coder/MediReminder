import 'package:flutter/foundation.dart';

import '../../domain/entities/medicine.dart';
import '../../domain/repositories/medicine_repository.dart';
import '../../domain/repositories/repository_snapshot.dart';
import 'local_data_store.dart';

class LocalMedicineRepository implements MedicineRepository {
  static const _sampleIds = {'1', '2', '3'};
  final LocalDataStore _store = LocalDataStore();

  List<Medicine> _decode(Object? value) {
    if (value is! List) return [];
    final medicines = <Medicine>[];
    for (final entry in value) {
      if (entry is! Map<String, dynamic>) {
        debugPrint(
          'Skipping invalid medicine record with an unsupported shape.',
        );
        continue;
      }
      try {
        final medicine = Medicine.fromMap(entry);
        if (!_sampleIds.contains(medicine.id)) medicines.add(medicine);
      } on FormatException catch (error) {
        debugPrint('Skipping invalid medicine record: $error');
      }
    }
    return medicines;
  }

  @override
  Future<List<Medicine>> getMedicines() => _store.transaction((data) {
    final medicines = _decode(data['medicines']);
    data['medicines'] = medicines.map((medicine) => medicine.toMap()).toList();
    return List.unmodifiable(medicines);
  }, notify: false);

  @override
  Stream<RepositorySnapshot<List<Medicine>>> watchMedicines() => LocalDataStore
      .changes
      .asyncMap((_) async => RepositorySnapshot(data: await getMedicines()));

  @override
  Future<void> addMedicine(Medicine medicine) async {
    await _store.transaction((data) {
      final medicines = _decode(data['medicines']);
      medicines.add(medicine);
      data['medicines'] = medicines.map((item) => item.toMap()).toList();
    });
  }

  @override
  Future<void> updateMedicine(Medicine medicine) async {
    await _store.transaction((data) {
      final medicines = _decode(data['medicines']);
      final index = medicines.indexWhere((item) => item.id == medicine.id);
      if (index >= 0) medicines[index] = medicine;
      data['medicines'] = medicines.map((item) => item.toMap()).toList();
    });
  }

  @override
  Future<void> deleteMedicine(String id) async {
    await _store.transaction((data) {
      final medicines = _decode(data['medicines']);
      medicines.removeWhere((item) => item.id == id);
      data['medicines'] = medicines.map((item) => item.toMap()).toList();
    });
  }
}
