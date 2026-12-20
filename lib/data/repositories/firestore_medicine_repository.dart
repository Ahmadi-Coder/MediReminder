import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../../domain/entities/medicine.dart';
import '../../domain/repositories/medicine_repository.dart';
import '../../domain/repositories/repository_snapshot.dart';

class FirestoreMedicineRepository implements MedicineRepository {
  FirestoreMedicineRepository({
    required FirebaseFirestore firestore,
    required String userId,
  }) : _collection = firestore
           .collection('users')
           .doc(userId)
           .collection('medicines');

  final CollectionReference<Map<String, dynamic>> _collection;

  @override
  Future<List<Medicine>> getMedicines() async {
    final snapshot = await _collection.get();
    final medicines = <Medicine>[];
    for (final document in snapshot.docs) {
      try {
        medicines.add(
          Medicine.fromMap({...document.data(), 'id': document.id}),
        );
      } on FormatException catch (error) {
        debugPrint('Skipping invalid medicine record ${document.id}: $error');
      }
    }
    return medicines;
  }

  @override
  Stream<RepositorySnapshot<List<Medicine>>> watchMedicines() =>
      _collection.snapshots(includeMetadataChanges: true).map((snapshot) {
        final medicines = <Medicine>[];
        for (final document in snapshot.docs) {
          try {
            medicines.add(
              Medicine.fromMap({...document.data(), 'id': document.id}),
            );
          } on FormatException catch (error) {
            debugPrint(
              'Skipping invalid medicine record ${document.id}: $error',
            );
          }
        }
        return RepositorySnapshot(
          data: medicines,
          isFromCache: snapshot.metadata.isFromCache,
        );
      });

  @override
  Future<void> addMedicine(Medicine medicine) async {
    await _collection.doc(medicine.id).set(medicine.toMap());
  }

  @override
  Future<void> updateMedicine(Medicine medicine) async {
    await _collection.doc(medicine.id).update(medicine.toMap());
  }

  @override
  Future<void> deleteMedicine(String id) async {
    await _collection.doc(id).delete();
  }
}
