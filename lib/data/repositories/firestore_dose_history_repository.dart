import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/dose_record.dart';
import '../../domain/repositories/dose_history_repository.dart';

class FirestoreDoseHistoryRepository implements DoseHistoryRepository {
  FirestoreDoseHistoryRepository({
    required FirebaseFirestore firestore,
    required String userId,
  }) : _collection = firestore
           .collection('users')
           .doc(userId)
           .collection('dose_history');

  final CollectionReference<Map<String, dynamic>> _collection;

  @override
  Future<List<DoseRecord>> getRecords() async {
    final snapshot = await _collection
        .orderBy('scheduledAt', descending: true)
        .get();
    return snapshot.docs
        .map(
          (document) =>
              DoseRecord.fromMap({...document.data(), 'id': document.id}),
        )
        .toList();
  }

  @override
  Future<void> recordTaken(DoseRecord record) async {
    await _collection.doc(record.id).set(record.toMap());
  }
}
