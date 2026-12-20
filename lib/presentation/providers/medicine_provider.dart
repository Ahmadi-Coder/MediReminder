import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/widgets.dart';

import '../../core/app_strings.dart';
import '../../core/services/notification_service.dart';
import '../../data/repositories/firestore_medicine_repository.dart';
import '../../data/repositories/local_medicine_repository.dart';
import '../../domain/entities/medicine.dart';
import '../../domain/repositories/medicine_repository.dart';
import '../../domain/repositories/repository_snapshot.dart';
import '../../domain/services/stock_calculator.dart';
import 'auth_provider.dart';

class MedicineProvider extends ChangeNotifier with WidgetsBindingObserver {
  MedicineProvider({required this.firebaseAvailable});

  final bool firebaseAvailable;
  MedicineRepository? _repository;
  String? _connectedUserId;
  bool _connected = false;
  bool alarmPermissionsGranted = false;
  String? alarmSetupError;
  List<Medicine> medicines = [];
  StreamSubscription<RepositorySnapshot<List<Medicine>>>?
  _repositorySubscription;
  Timer? _syncDebounce;
  final StockCalculator _stockCalculator = const StockCalculator();
  bool _reconcilingRefills = false;
  bool isSyncing = false;
  bool isOffline = false;

  void connect(AuthProvider auth) {
    final nextUserId = auth.isSignedIn ? auth.userId : null;
    if (_connected && _connectedUserId == nextUserId) return;
    _connected = true;
    _connectedUserId = nextUserId;
    isOffline = false;
    _repositorySubscription?.cancel();
    if (firebaseAvailable) {
      _repository = nextUserId == null
          ? null
          : FirestoreMedicineRepository(
              firestore: FirebaseFirestore.instance,
              userId: nextUserId,
            );
    } else {
      _repository = LocalMedicineRepository();
    }
    _repositorySubscription = _repository?.watchMedicines().listen((snapshot) {
      medicines = snapshot.data;
      isOffline = firebaseAvailable && snapshot.isFromCache;
      notifyListeners();
      _syncDebounce?.cancel();
      _syncDebounce = Timer(const Duration(milliseconds: 300), () {
        unawaited(NotificationService.instance.scheduleMedicines(medicines));
        unawaited(_reconcileRefillAlerts());
      });
    });
    if (auth.isSignedIn) {
      unawaited(_loadAndSchedule());
    } else {
      unawaited(_clearForSignOut());
    }
    if (!_observingLifecycle) {
      WidgetsBinding.instance.addObserver(this);
      _observingLifecycle = true;
    }
  }

  bool _observingLifecycle = false;

  Future<void> _clearForSignOut() async {
    for (final medicine in medicines) {
      await NotificationService.instance.cancelMedicine(medicine.id);
    }
    medicines = [];
    alarmSetupError = null;
    notifyListeners();
  }

  Future<void> _loadAndSchedule() async {
    await refreshData();
    final repository = _repository;
    medicines = repository == null ? [] : medicines;
    alarmPermissionsGranted = await NotificationService.instance
        .hasRequiredPermissions();
    if (medicines.isNotEmpty && alarmPermissionsGranted) {
      try {
        await NotificationService.instance.scheduleMedicines(medicines);
      } catch (error) {
        alarmSetupError = AppStrings.restoreAlarmsFailed(error);
      }
    }
    notifyListeners();
  }

  Future<void> refreshData() async {
    medicines = await _repository?.getMedicines() ?? [];
    await _reconcileRefillAlerts();
    notifyListeners();
  }

  Future<void> _reconcileRefillAlerts() async {
    final repository = _repository;
    if (repository == null || _reconcilingRefills) return;
    _reconcilingRefills = true;
    try {
      var changed = false;
      for (final medicine in medicines) {
        final low = _stockCalculator.isLowStock(medicine);
        if (low && !medicine.refillNotified) {
          await NotificationService.instance.scheduleRefillReminder(medicine);
          await repository.updateMedicine(
            medicine.copyWith(refillNotified: true),
          );
          changed = true;
        } else if (!low && medicine.refillNotified) {
          await NotificationService.instance.cancelRefillReminder(medicine.id);
          await repository.updateMedicine(
            medicine.copyWith(refillNotified: false),
          );
          changed = true;
        }
      }
      if (changed) medicines = await repository.getMedicines();
    } finally {
      _reconcilingRefills = false;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && medicines.isNotEmpty) {
      unawaited(_resumeAndRefresh());
    }
  }

  Future<void> _resumeAndRefresh() async {
    await NotificationService.instance.refreshTimeZone();
    await refreshAlarms();
  }

  Future<void> refreshAlarms() async {
    try {
      alarmPermissionsGranted = await NotificationService.instance
          .hasRequiredPermissions();
      if (alarmPermissionsGranted) {
        await NotificationService.instance.scheduleMedicines(medicines);
        alarmSetupError = null;
      }
    } catch (error) {
      alarmSetupError = AppStrings.refreshAlarmsFailed(error);
    }
    notifyListeners();
  }

  Future<bool> enableAlarms() async {
    alarmPermissionsGranted = await NotificationService.instance
        .requestPermissions();
    if (alarmPermissionsGranted) {
      alarmSetupError = null;
      try {
        await NotificationService.instance.scheduleMedicines(medicines);
      } catch (error) {
        alarmSetupError = AppStrings.scheduleAlarmsFailed(error);
        notifyListeners();
        rethrow;
      }
    }
    notifyListeners();
    return alarmPermissionsGranted;
  }

  Future<void> _requireAlarmPermissions() async {
    if (await NotificationService.instance.requestPermissions()) {
      alarmPermissionsGranted = true;
      alarmSetupError = null;
      return;
    }
    alarmPermissionsGranted = false;
    notifyListeners();
    throw StateError(AppStrings.alarmPermissionDenied);
  }

  Future<String?> addMedicine(Medicine medicine) async {
    await _requireAlarmPermissions();
    final repository = _repository;
    if (repository == null) {
      throw StateError(AppStrings.signInToManageMedicines);
    }
    isSyncing = true;
    notifyListeners();
    try {
      await repository.addMedicine(medicine);
    } finally {
      isSyncing = false;
      notifyListeners();
    }
    await refreshData();
    String? warning;
    try {
      await NotificationService.instance.scheduleMedicines(medicines);
      alarmSetupError = null;
    } catch (error) {
      warning = AppStrings.saveMedicineAlarmFailed(error);
      alarmSetupError = warning;
    }
    notifyListeners();
    return warning;
  }

  Future<String?> updateMedicine(Medicine medicine) async {
    await _requireAlarmPermissions();
    final repository = _repository;
    if (repository == null) {
      throw StateError(AppStrings.signInToManageMedicines);
    }
    isSyncing = true;
    notifyListeners();
    try {
      await repository.updateMedicine(medicine);
    } finally {
      isSyncing = false;
      notifyListeners();
    }
    await refreshData();
    String? warning;
    try {
      await NotificationService.instance.scheduleMedicines(medicines);
      alarmSetupError = null;
    } catch (error) {
      warning = AppStrings.updateMedicineAlarmFailed(error);
      alarmSetupError = warning;
    }
    notifyListeners();
    return warning;
  }

  Future<void> deleteMedicine(String id) async {
    final repository = _repository;
    if (repository == null) {
      throw StateError(AppStrings.signInToManageMedicines);
    }
    isSyncing = true;
    notifyListeners();
    try {
      await repository.deleteMedicine(id);
    } finally {
      isSyncing = false;
      notifyListeners();
    }
    await NotificationService.instance.cancelRefillReminder(id);
    await refreshData();
    notifyListeners();
    try {
      await NotificationService.instance.cancelMedicine(id);
      await NotificationService.instance.scheduleMedicines(medicines);
      alarmSetupError = null;
    } catch (error) {
      alarmSetupError = AppStrings.deleteMedicineAlarmFailed(error);
    }
    notifyListeners();
  }

  Future<void> addStock(String medicineId, int units) async {
    if (units <= 0) return;
    final repository = _repository;
    if (repository == null) {
      throw StateError(AppStrings.signInToManageMedicines);
    }
    final medicine = medicines
        .where((item) => item.id == medicineId)
        .firstOrNull;
    if (medicine == null) return;
    isSyncing = true;
    notifyListeners();
    try {
      await repository.updateMedicine(
        medicine.copyWith(stock: medicine.stock + units, refillNotified: false),
      );
    } finally {
      isSyncing = false;
      notifyListeners();
    }
    await NotificationService.instance.cancelRefillReminder(medicineId);
    await refreshData();
  }

  @override
  void dispose() {
    _repositorySubscription?.cancel();
    _syncDebounce?.cancel();
    if (_observingLifecycle) WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
