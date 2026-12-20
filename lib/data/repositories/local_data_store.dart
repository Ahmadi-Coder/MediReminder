import 'dart:async';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class LocalDataStore {
  static const storageKey = 'medireminder_local_data_v2';
  static const legacyMedicinesKey = 'medireminder_medicines_v1';
  static const legacyRecordsKey = 'medireminder_dose_history_v1';
  static Future<void> _tail = Future<void>.value();

  final SharedPreferencesAsync _preferences = SharedPreferencesAsync();

  Future<T> transaction<T>(T Function(Map<String, dynamic> data) update) async {
    final previous = _tail;
    final done = Completer<void>();
    _tail = done.future;
    await previous;
    try {
      final raw = await _preferences.getString(storageKey);
      final data = raw == null
          ? await _legacyData()
          : jsonDecode(raw) as Map<String, dynamic>;
      final result = update(data);
      await _preferences.setString(storageKey, jsonEncode(data));
      return result;
    } finally {
      done.complete();
    }
  }

  Future<Map<String, dynamic>> read() => transaction((data) => data);

  Future<Map<String, dynamic>> _legacyData() async {
    final medicines = await _preferences.getString(legacyMedicinesKey);
    final records = await _preferences.getString(legacyRecordsKey);
    return {
      'medicines': medicines == null ? <dynamic>[] : jsonDecode(medicines),
      'doseHistory': records == null ? <dynamic>[] : jsonDecode(records),
    };
  }
}
