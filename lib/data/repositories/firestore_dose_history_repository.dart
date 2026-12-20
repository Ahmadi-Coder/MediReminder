import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/dose_record.dart';
import '../../domain/entities/medicine.dart';
import '../../domain/repositories/dose_history_repository.dart';
import '../../domain/repositories/repository_snapshot.dart';
import '../../domain/services/stock_calculator.dart';

class FirestoreDoseHistoryRepository implements DoseHistoryRepository {
  FirestoreDoseHistoryRepository({
    required FirebaseFirestore firestore,
    required String userId,
  }) : _firestore = firestore,
       _collection = firestore
           .collection('users')
           .doc(userId)
           .collection('dose_history'),
       _medicines = firestore
           .collection('users')
           .doc(userId)
           .collection('medicines');

  final FirebaseFirestore _firestore;
  final CollectionReference<Map<String, dynamic>> _collection;
  final CollectionReference<Map<String, dynamic>> _medicines;
  final StockCalculator _stock = const StockCalculator();

  @override
  Future<List<DoseRecord>> getRecords({DateTime? from, DateTime? to}) async {
    final snapshot = await _collection.get();
    final records =
        snapshot.docs
            .map(
              (document) =>
                  DoseRecord.fromMap({...document.data(), 'id': document.id}),
            )
            .where((record) {
              if (from != null && record.scheduledAt.isBefore(from)) {
                return false;
              }
              if (to != null && record.scheduledAt.isAfter(to)) {
                return false;
              }
              return true;
            })
            .toList()
          ..sort((a, b) => b.scheduledAt.compareTo(a.scheduledAt));
    return records;
  }

  @override
  Stream<RepositorySnapshot<List<DoseRecord>>> watchRecords() =>
      _collection.snapshots(includeMetadataChanges: true).map((snapshot) {
        final records =
            snapshot.docs
                .map(
                  (document) => DoseRecord.fromMap({
                    ...document.data(),
                    'id': document.id,
                  }),
                )
                .toList()
              ..sort((a, b) => b.scheduledAt.compareTo(a.scheduledAt));
        return RepositorySnapshot(
          data: records,
          isFromCache: snapshot.metadata.isFromCache,
        );
      });

  @override
  Future<void> recordDose(DoseRecord record, {int? unitsPerDose}) async {
    final recordRef = _collection.doc(record.id);
    final medicineRef = _medicines.doc(record.medicineId);
    await _firestore.runTransaction((transaction) async {
      final oldSnapshot = await transaction.get(recordRef);
      final medicineSnapshot = await transaction.get(medicineRef);
      final previous = oldSnapshot.exists
          ? DoseRecord.fromMap({...?oldSnapshot.data(), 'id': record.id})
          : null;
      if (medicineSnapshot.exists) {
        try {
          final medicine = Medicine.fromMap({
            ...?medicineSnapshot.data(),
            'id': record.medicineId,
          });
          final units = unitsPerDose ?? medicine.unitsPerDose;
          final nextStock = _stock.stockAfterStatusChange(
            currentStock: medicine.stock,
            unitsPerDose: units,
            previousStatus: previous?.status,
            nextStatus: record.status,
          );
          final updated = medicine.copyWith(
            stock: nextStock,
            refillNotified: nextStock > medicine.stock
                ? false
                : medicine.refillNotified,
          );
          transaction.set(medicineRef, updated.toMap());
        } on FormatException {
          // A bad legacy medicine cannot block saving its dose history.
        }
      }
      transaction.set(recordRef, record.toMap());
    });
  }
}
