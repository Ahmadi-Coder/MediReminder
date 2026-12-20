import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/data/repositories/local_medicine_repository.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:shared_preferences_platform_interface/types.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('starts empty and removes seeded sample medicines only', () async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.withData({
          'medireminder_medicines_v1': jsonEncode([
            {
              'id': '1',
              'name': 'Sample medicine',
              'dosage': '1 tablet',
              'type': 'Tablet',
              'frequency': 'Once daily',
              'stock': 10,
              'times': ['08:00 AM'],
            },
            {
              'id': 'user-medicine',
              'name': 'My medicine',
              'dosage': '1 tablet',
              'type': 'Tablet',
              'frequency': 'Once daily',
              'stock': 10,
              'times': ['08:00 AM'],
            },
          ]),
        });

    final repository = LocalMedicineRepository();
    final medicines = await repository.getMedicines();

    expect(medicines.map((medicine) => medicine.id), ['user-medicine']);
    final stored = await SharedPreferencesAsyncPlatform.instance!.getString(
      'medireminder_medicines_v1',
      const SharedPreferencesOptions(),
    );
    final storedMedicines = jsonDecode(stored!) as List<dynamic>;
    expect(storedMedicines.map((medicine) => medicine['id']), [
      'user-medicine',
    ]);
  });

  test(
    'deleting a medicine removes it from the next repository read',
    () async {
      SharedPreferencesAsyncPlatform.instance =
          InMemorySharedPreferencesAsync.withData({
            'medireminder_medicines_v1': jsonEncode([
              {
                'id': 'user-medicine',
                'name': 'My medicine',
                'dosage': '1 tablet',
                'type': 'Tablet',
                'frequency': 'Once daily',
                'stock': 10,
                'times': ['08:00 AM'],
              },
            ]),
          });

      final repository = LocalMedicineRepository();
      expect(await repository.getMedicines(), hasLength(1));

      await repository.deleteMedicine('user-medicine');

      expect(await repository.getMedicines(), isEmpty);
    },
  );

  test('skips and removes broken records without scheduling a default time', () async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.withData({
          'medireminder_medicines_v1': jsonEncode([
            {
              'id': 'no-times',
              'name': 'Broken medicine',
              'dosage': '1 tablet',
            },
            {
              'id': '',
              'name': 'Broken medicine',
              'dosage': '1 tablet',
              'times': ['08:00 AM'],
            },
            {
              'id': 'valid',
              'name': 'Existing medicine',
              'dosage': '1 tablet',
              'times': ['08:30 AM'],
            },
          ]),
        });

    final medicines = await LocalMedicineRepository().getMedicines();

    expect(medicines.map((medicine) => medicine.id), ['valid']);
    expect(medicines.single.times, ['08:30 AM']);
  });
}
