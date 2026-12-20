import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/medicine.dart';
import '../../domain/repositories/medicine_repository.dart';

class LocalMedicineRepository implements MedicineRepository {
  static const _storageKey = 'medireminder_medicines_v1';
  static const _sampleIds = {'1', '2', '3'};
  final SharedPreferencesAsync _preferences = SharedPreferencesAsync();
  List<Medicine>? _items;

  Future<List<Medicine>> _load() async {
    if (_items != null) return _items!;
    final json = await _preferences.getString(_storageKey);
    if (json == null) {
      _items = [];
      await _save();
    } else {
      final values = jsonDecode(json) as List<dynamic>;
      _items = [];
      for (final value in values) {
        if (value is! Map<String, dynamic>) {
          debugPrint('Skipping invalid medicine record with an unsupported shape.');
          continue;
        }
        try {
          final medicine = Medicine.fromMap(value);
          if (!_sampleIds.contains(medicine.id)) _items!.add(medicine);
        } on FormatException catch (error) {
          debugPrint('Skipping invalid medicine record: $error');
        }
      }
      if (_items!.length != values.length) await _save();
    }
    return _items!;
  }

  Future<void> _save() async {
    await _preferences.setString(
      _storageKey,
      jsonEncode(_items!.map((medicine) => medicine.toMap()).toList()),
    );
  }

  @override
  Future<List<Medicine>> getMedicines() async =>
      List.unmodifiable(await _load());

  @override
  Future<void> addMedicine(Medicine medicine) async {
    (await _load()).add(medicine);
    await _save();
  }

  @override
  Future<void> updateMedicine(Medicine medicine) async {
    final items = await _load();
    final index = items.indexWhere((item) => item.id == medicine.id);
    if (index >= 0) {
      items[index] = medicine;
      await _save();
    }
  }

  @override
  Future<void> deleteMedicine(String id) async {
    final items = await _load();
    items.removeWhere((item) => item.id == id);
    await _save();
  }
}
