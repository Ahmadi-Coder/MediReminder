import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';

import '../../core/app_strings.dart';
import '../../core/services/notification_service.dart';
import '../../data/repositories/firestore_dose_history_repository.dart';
import '../../data/repositories/local_dose_history_repository.dart';
import '../../domain/entities/dose_record.dart';
import '../../domain/entities/medicine.dart';
import '../../domain/repositories/dose_history_repository.dart';
import '../../domain/repositories/repository_snapshot.dart';
import '../../domain/services/missed_dose_detector.dart';
import 'auth_provider.dart';
import 'medicine_provider.dart';

class DoseHistoryProvider extends ChangeNotifier with WidgetsBindingObserver {
  DoseHistoryProvider({required this.firebaseAvailable});

  final bool firebaseAvailable;
  final MissedDoseDetector _missedDetector = const MissedDoseDetector();
  DoseHistoryRepository? _repository;
  MedicineProvider? _medicineProvider;
  String? _connectedUserId;
  bool _connected = false;
  bool _observingLifecycle = false;
  StreamSubscription<DoseAlarmCompletion>? _completionSubscription;
  StreamSubscription<RepositorySnapshot<List<DoseRecord>>>?
  _repositorySubscription;
  List<DoseRecord> records = [];
  String? alarmSetupError;
  bool isSyncing = false;
  bool isOffline = false;

  void connect(AuthProvider auth, MedicineProvider medicines) {
    _medicineProvider = medicines;
    final nextUserId = auth.isSignedIn ? auth.userId : null;
    if (_connected && _connectedUserId == nextUserId) return;
    _connected = true;
    _connectedUserId = nextUserId;
    isOffline = false;
    _repositorySubscription?.cancel();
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
    _repositorySubscription = _repository?.watchRecords().listen((snapshot) {
      records = snapshot.data;
      isOffline = firebaseAvailable && snapshot.isFromCache;
      notifyListeners();
    });
    if (!_observingLifecycle) {
      WidgetsBinding.instance.addObserver(this);
      _observingLifecycle = true;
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
    await _detectMissedDoses();
    notifyListeners();
  }

  Future<void> _detectMissedDoses() async {
    final repository = _repository;
    final medicines = _medicineProvider?.medicines ?? const <Medicine>[];
    if (repository == null || medicines.isEmpty) return;
    final missing = _missedDetector.detect(
      medicines: medicines,
      existingRecords: records,
      now: DateTime.now(),
    );
    for (final record in missing) {
      await repository.recordDose(record);
      records.add(record);
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_detectMissedDoses().then((_) => notifyListeners()));
    }
  }

  Future<void> _recordAlarmCompletion(DoseAlarmCompletion completion) async {
    await setDoseStatus(
      DoseRecord(
        id: completion.recordId,
        medicineId: completion.medicineId,
        medicineName: completion.medicineName,
        dosage: completion.dosage,
        scheduledAt: completion.scheduledAt,
        status: DoseStatus.taken,
      ),
    );
    await _detectMissedDoses();
  }

  Future<void> setDoseStatus(DoseRecord record, {String? skipReason}) async {
    final repository = _repository;
    if (repository == null) {
      alarmSetupError = AppStrings.signInAgainForHistory;
      notifyListeners();
      return;
    }
    final updated = record.copyWith(
      skipReason: skipReason,
      clearSkipReason: record.status != DoseStatus.skipped,
    );
    isSyncing = true;
    notifyListeners();
    try {
      await repository.recordDose(updated);
      records = await repository.getRecords();
      await _medicineProvider?.refreshData();
      alarmSetupError = null;
    } catch (error) {
      alarmSetupError = AppStrings.saveDoseFailed(error);
    } finally {
      isSyncing = false;
    }
    notifyListeners();
  }

  Future<void> skipDose(DoseRecord record, {String? reason}) => setDoseStatus(
    record.copyWith(status: DoseStatus.skipped),
    skipReason: reason,
  );

  @override
  void dispose() {
    if (_observingLifecycle) WidgetsBinding.instance.removeObserver(this);
    _completionSubscription?.cancel();
    _repositorySubscription?.cancel();
    super.dispose();
  }
}
