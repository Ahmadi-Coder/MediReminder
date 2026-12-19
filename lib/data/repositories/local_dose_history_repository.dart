import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/dose_record.dart';
import '../../domain/repositories/dose_history_repository.dart';

class LocalDoseHistoryRepository implements DoseHistoryRepository {
  static const _storageKey = 'medireminder_dose_history_v1';
  final SharedPreferencesAsync _preferences = SharedPreferencesAsync();
  List<DoseRecord>? _records;

  Future<List<DoseRecord>> _load() async {
    if (_records != null) return _records!;
    final json = await _preferences.getString(_storageKey);
    if (json == null) {
      _records = [];
    } else {
      final values = jsonDecode(json) as List<dynamic>;
      _records = values
          .map((value) => DoseRecord.fromMap(value as Map<String, dynamic>))
          .toList();
    }
    return _records!;
  }

  Future<void> _save() async {
    await _preferences.setString(
      _storageKey,
      jsonEncode(_records!.map((record) => record.toMap()).toList()),
    );
  }

  @override
  Future<List<DoseRecord>> getRecords() async =>
      List.unmodifiable(await _load());

  @override
  Future<void> recordTaken(DoseRecord record) async {
    final records = await _load();
    if (records.any((existing) => existing.id == record.id)) return;
    records.add(record);
    await _save();
  }
}
