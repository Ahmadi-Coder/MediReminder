import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../../core/app_strings.dart';
import '../../core/services/notification_service.dart';
import '../../data/repositories/firestore_dose_history_repository.dart';
import '../../data/repositories/local_dose_history_repository.dart';
import '../../domain/entities/dose_record.dart';
import '../../domain/repositories/dose_history_repository.dart';
import 'auth_provider.dart';

class DoseHistoryProvider extends ChangeNotifier {
  DoseHistoryProvider({required this.firebaseAvailable});

  final bool firebaseAvailable;
  DoseHistoryRepository? _repository;
  String? _connectedUserId;
  bool _connected = false;
  StreamSubscription<DoseAlarmCompletion>? _completionSubscription;
  List<DoseRecord> records = [];
  String? alarmSetupError;

  void connect(AuthProvider auth) {
    final nextUserId = auth.isSignedIn ? auth.userId : null;
    if (_connected && _connectedUserId == nextUserId) return;
    _connected = true;
    _connectedUserId = nextUserId;
    if (firebaseAvailable) {
      _repository = nextUserId == null
          ? null
          : FirestoreDoseHistoryRepository(
              firestore: FirebaseFirestore.instance,
              userId: nextUserId,
            );
    } else {
      _repository = LocalDoseHistoryRepository();
    }
    unawaited(_loadRecords());
    _completionSubscription ??= NotificationService.instance.completedAlarms
        .listen(_recordAlarmCompletion);
    if (auth.isSignedIn) {
      for (final completion
          in NotificationService.instance.takePendingCompletions()) {
        unawaited(_recordAlarmCompletion(completion));
      }
    }
  }

  Future<void> _loadRecords() async {
    records = await _repository?.getRecords() ?? [];
    notifyListeners();
  }

  Future<void> _recordAlarmCompletion(DoseAlarmCompletion completion) async {
    final repository = _repository;
    if (repository == null) {
      alarmSetupError = AppStrings.signInAgainForHistory;
      notifyListeners();
      return;
    }
    final record = DoseRecord(
      id: completion.recordId,
      medicineId: completion.medicineId,
      medicineName: completion.medicineName,
      dosage: completion.dosage,
      scheduledAt: completion.scheduledAt,
      status: AppStrings.taken,
    );
    try {
      await repository.recordTaken(record);
      records = await repository.getRecords();
      alarmSetupError = null;
    } catch (error) {
      alarmSetupError = AppStrings.saveDoseFailed(error);
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _completionSubscription?.cancel();
    super.dispose();
  }
}
