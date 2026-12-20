import '../entities/medicine.dart';
import 'repository_snapshot.dart';

abstract class MedicineRepository {
  Future<List<Medicine>> getMedicines();
  Stream<RepositorySnapshot<List<Medicine>>> watchMedicines();
  Future<void> addMedicine(Medicine medicine);
  Future<void> updateMedicine(Medicine medicine);
  Future<void> deleteMedicine(String id);
}
