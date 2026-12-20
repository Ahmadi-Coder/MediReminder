import '../entities/medicine.dart';

abstract class MedicineRepository {
  Future<List<Medicine>> getMedicines();
  Stream<List<Medicine>> watchMedicines();
  Future<void> addMedicine(Medicine medicine);
  Future<void> updateMedicine(Medicine medicine);
  Future<void> deleteMedicine(String id);
}
