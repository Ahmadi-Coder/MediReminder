import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../../core/services/notification_service.dart';
import '../../data/repositories/firestore_medicine_repository.dart';
import '../../data/repositories/local_medicine_repository.dart';
import '../../domain/entities/medicine.dart';
import '../../domain/repositories/medicine_repository.dart';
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

  void connect(AuthProvider auth) {
    final nextUserId = auth.isSignedIn ? auth.userId : null;
    if (_connected && _connectedUserId == nextUserId) return;
    _connected = true;
    _connectedUserId = nextUserId;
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
    final repository = _repository;
    medicines = repository == null ? [] : await repository.getMedicines();
    alarmPermissionsGranted = await NotificationService.instance
        .hasRequiredPermissions();
    if (medicines.isNotEmpty && alarmPermissionsGranted) {
      try {
        await NotificationService.instance.scheduleMedicines(medicines);
      } catch (error) {
        alarmSetupError = 'Could not restore medicine alarms: $error';
      }
    }
    notifyListeners();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && medicines.isNotEmpty) {
      unawaited(refreshAlarms());
    }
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
      alarmSetupError = 'Could not refresh medicine alarms: $error';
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
        alarmSetupError = 'Could not schedule medicine alarms: $error';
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
    throw StateError(
      'Allow notifications and exact alarms to schedule medicine alarms.',
    );
  }

  Future<String?> addMedicine(Medicine medicine) async {
    await _requireAlarmPermissions();
    final repository = _repository;
    if (repository == null) throw StateError('Sign in to manage medicines.');
    await repository.addMedicine(medicine);
    medicines = await repository.getMedicines();
    String? warning;
    try {
      await NotificationService.instance.scheduleMedicines(medicines);
      alarmSetupError = null;
    } catch (error) {
      warning = 'Medicine saved, but its alarm could not be scheduled: $error';
      alarmSetupError = warning;
    }
    notifyListeners();
    return warning;
  }

  Future<String?> updateMedicine(Medicine medicine) async {
    await _requireAlarmPermissions();
    final repository = _repository;
    if (repository == null) throw StateError('Sign in to manage medicines.');
    await repository.updateMedicine(medicine);
    medicines = await repository.getMedicines();
    String? warning;
    try {
      await NotificationService.instance.scheduleMedicines(medicines);
      alarmSetupError = null;
    } catch (error) {
      warning = 'Medicine updated, but its alarm could not be scheduled: $error';
      alarmSetupError = warning;
    }
    notifyListeners();
    return warning;
  }

  Future<void> deleteMedicine(String id) async {
    final repository = _repository;
    if (repository == null) throw StateError('Sign in to manage medicines.');
    await repository.deleteMedicine(id);
    medicines = await repository.getMedicines();
    notifyListeners();
    try {
      await NotificationService.instance.cancelMedicine(id);
      await NotificationService.instance.scheduleMedicines(medicines);
      alarmSetupError = null;
    } catch (error) {
      alarmSetupError =
          'Medicine deleted, but other medicine alarms could not be refreshed: $error';
    }
    notifyListeners();
  }

  @override
  void dispose() {
    if (_observingLifecycle) WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }
}
