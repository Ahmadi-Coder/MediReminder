import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/widgets.dart'
    show AppLifecycleState, WidgetsBinding, WidgetsBindingObserver;

import '../../core/services/notification_service.dart';
import '../../data/auth/demo_auth_delegate.dart';
import '../../data/auth/firebase_auth_delegate.dart';
import '../../data/repositories/firestore_medicine_repository.dart';
import '../../data/repositories/firestore_dose_history_repository.dart';
import '../../data/repositories/local_dose_history_repository.dart';
import '../../data/repositories/local_medicine_repository.dart';
import '../../domain/entities/dose_record.dart';
import '../../domain/entities/medicine.dart';
import '../../domain/entities/alarm_sound_settings.dart';
import '../../domain/auth/auth_delegate.dart';
import '../../domain/repositories/dose_history_repository.dart';
import '../../domain/repositories/medicine_repository.dart';

class AppProvider extends ChangeNotifier with WidgetsBindingObserver {
  static const _darkModeStorageKey = 'medireminder_dark_mode_v1';
  static const _alarmSoundSettingsStorageKey =
      'medireminder_alarm_sound_settings_v1';

  AppProvider({
    required this.firebaseAvailable,
    this.firebaseSetupError,
    AuthDelegate? authDelegate,
  }) : _authDelegate =
           authDelegate ??
           (firebaseAvailable ? FirebaseAuthDelegate() : DemoAuthDelegate()) {
    _repository = firebaseAvailable ? null : LocalMedicineRepository();
    _doseHistoryRepository = firebaseAvailable
        ? null
        : LocalDoseHistoryRepository();
  }

  final bool firebaseAvailable;
  final String? firebaseSetupError;
  final AuthDelegate _authDelegate;
  final SharedPreferencesAsync _preferences = SharedPreferencesAsync();
  MedicineRepository? _repository;
  DoseHistoryRepository? _doseHistoryRepository;
  StreamSubscription<DoseAlarmCompletion>? _completionSubscription;

  bool isLoading = true;
  bool isSignedIn = false;
  bool isDarkMode = false;
  bool alarmPermissionsGranted = false;
  bool _lifecycleObserverRegistered = false;
  AlarmSoundSettings alarmSoundSettings = const AlarmSoundSettings();
  String name = '';
  String email = '';
  String? photoUrl;
  String? alarmSetupError;
  List<Medicine> medicines = [];
  List<DoseRecord> doseHistory = [];

  Future<void> initialize() async {
    if (!_lifecycleObserverRegistered) {
      WidgetsBinding.instance.addObserver(this);
      _lifecycleObserverRegistered = true;
    }
    isDarkMode = await _preferences.getBool(_darkModeStorageKey) ?? false;
    alarmSoundSettings = AlarmSoundSettings.fromJson(
      await _preferences.getString(_alarmSoundSettingsStorageKey),
    );
    NotificationService.instance.setAlarmSoundSettings(alarmSoundSettings);
    if (firebaseAvailable) {
      final user = _authDelegate.currentUser;
      if (user != null) {
        _setUser(user);
        _repository = FirestoreMedicineRepository(
          firestore: FirebaseFirestore.instance,
          userId: user.id,
        );
        _doseHistoryRepository = FirestoreDoseHistoryRepository(
          firestore: FirebaseFirestore.instance,
          userId: user.id,
        );
        isSignedIn = true;
      }
    }
    medicines = await _repository?.getMedicines() ?? [];
    doseHistory = await _doseHistoryRepository?.getRecords() ?? [];
    _completionSubscription ??= NotificationService.instance.completedAlarms
        .listen(_recordAlarmCompletion);
    for (final completion
        in NotificationService.instance.takePendingCompletions()) {
      await _recordAlarmCompletion(completion);
    }
    alarmPermissionsGranted = await NotificationService.instance
        .hasRequiredPermissions();
    if (medicines.isNotEmpty && alarmPermissionsGranted) {
      try {
        await NotificationService.instance.scheduleMedicines(medicines);
      } catch (error) {
        alarmSetupError = 'Could not restore medicine alarms: $error';
      }
    }
    isLoading = false;
    notifyListeners();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed &&
        !isLoading &&
        medicines.isNotEmpty) {
      _refreshMedicineAlarms();
    }
  }

  Future<void> _refreshMedicineAlarms() async {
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

  Future<void> setDarkMode(bool enabled) async {
    final previous = isDarkMode;
    isDarkMode = enabled;
    notifyListeners();
    try {
      await _preferences.setBool(_darkModeStorageKey, enabled);
    } catch (error) {
      isDarkMode = previous;
      notifyListeners();
      rethrow;
    }
  }

  Future<void> setAlarmSoundSettings(AlarmSoundSettings settings) async {
    final previous = alarmSoundSettings;
    alarmSoundSettings = AlarmSoundSettings(
      volume: AlarmSoundSettings.clampVolume(settings.volume),
      fadeIn: settings.fadeIn,
      vibration: settings.vibration,
      toneId: settings.toneId,
    );
    NotificationService.instance.setAlarmSoundSettings(alarmSoundSettings);
    notifyListeners();
    try {
      await _preferences.setString(
        _alarmSoundSettingsStorageKey,
        alarmSoundSettings.toJson(),
      );
      if (alarmPermissionsGranted) {
        await NotificationService.instance.scheduleMedicines(medicines);
      }
    } catch (error) {
      alarmSoundSettings = previous;
      NotificationService.instance.setAlarmSoundSettings(previous);
      notifyListeners();
      rethrow;
    }
  }

  Future<String?> signIn({
    required String email,
    required String password,
  }) async {
    final result = await _authDelegate.signIn(email: email, password: password);
    if (result.failure != null) return _authError(result.failure!);
    final user = result.user;
    if (user == null) return _authError(AuthFailure.unknown);
    await _onAuthenticated(user);
    return null;
  }

  Future<String?> createAccount({
    required String name,
    required String email,
    required String password,
  }) async {
    final result = await _authDelegate.createAccount(
      name: name,
      email: email,
      password: password,
    );
    if (result.failure != null) return _authError(result.failure!);
    final user = result.user;
    if (user == null) return _authError(AuthFailure.unknown);
    await _onAuthenticated(user);
    return null;
  }

  Future<String?> sendPasswordReset(String email) async {
    final failure = await _authDelegate.sendPasswordReset(email);
    return failure == null ? null : _authError(failure);
  }

  Future<String?> signInWithGoogle() async {
    final result = await _authDelegate.signInWithGoogle();
    if (result.failure != null) return _authError(result.failure!);
    final user = result.user;
    if (user == null) return _authError(AuthFailure.unknown);
    await _onAuthenticated(user);
    return null;
  }

  Future<void> _onAuthenticated(AuthUser? user) async {
    if (user != null) _setUser(user);
    if (firebaseAvailable && user != null) {
      _repository = FirestoreMedicineRepository(
        firestore: FirebaseFirestore.instance,
        userId: user.id,
      );
      _doseHistoryRepository = FirestoreDoseHistoryRepository(
        firestore: FirebaseFirestore.instance,
        userId: user.id,
      );
    } else {
      _repository ??= LocalMedicineRepository();
      _doseHistoryRepository ??= LocalDoseHistoryRepository();
    }
    medicines = await _repository!.getMedicines();
    doseHistory = await _doseHistoryRepository!.getRecords();
    if (alarmPermissionsGranted && medicines.isNotEmpty) {
      try {
        await NotificationService.instance.scheduleMedicines(medicines);
      } catch (error) {
        alarmSetupError = 'Could not schedule medicine alarms: $error';
      }
    }
    isSignedIn = true;
    notifyListeners();
  }

  void _setUser(AuthUser user) {
    name = user.displayName;
    email = user.email;
    photoUrl = user.photoUrl;
  }

  Future<void> _recordAlarmCompletion(DoseAlarmCompletion completion) async {
    final repository = _doseHistoryRepository;
    if (repository == null) {
      alarmSetupError = 'Sign in again to save this dose to history.';
      notifyListeners();
      return;
    }

    final record = DoseRecord(
      id: completion.recordId,
      medicineId: completion.medicineId,
      medicineName: completion.medicineName,
      dosage: completion.dosage,
      scheduledAt: completion.scheduledAt,
      status: 'Taken',
    );
    try {
      await repository.recordTaken(record);
      doseHistory = await repository.getRecords();
      alarmSetupError = null;
      notifyListeners();
    } catch (error) {
      alarmSetupError = 'Could not save the taken dose to history: $error';
      notifyListeners();
    }
  }

  String _authError(AuthFailure error) {
    return switch (error) {
      AuthFailure.invalidEmail => 'Enter a valid email address.',
      AuthFailure.invalidCredentials => 'Email or password is incorrect.',
      AuthFailure.emailAlreadyInUse =>
        'An account already exists for this email.',
      AuthFailure.weakPassword =>
        'Choose a stronger password (at least 6 characters).',
      AuthFailure.network => 'Network error. Check your internet connection.',
      AuthFailure.cancelled => 'Google sign-in was cancelled.',
      AuthFailure.unavailable =>
        firebaseAvailable
            ? 'This sign-in option is not currently available.'
            : 'This feature is available after Firebase is configured.',
      AuthFailure.unknown => 'Authentication failed. Please try again.',
    };
  }

  Future<void> signOut() async {
    for (final medicine in medicines) {
      await NotificationService.instance.cancelMedicine(medicine.id);
    }
    await _authDelegate.signOut();
    isSignedIn = false;
    photoUrl = null;
    _repository = firebaseAvailable ? null : LocalMedicineRepository();
    _doseHistoryRepository = firebaseAvailable
        ? null
        : LocalDoseHistoryRepository();
    medicines = [];
    doseHistory = [];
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
    await _repository!.addMedicine(medicine);
    medicines = await _repository!.getMedicines();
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
    await _repository!.updateMedicine(medicine);
    medicines = await _repository!.getMedicines();
    String? warning;
    try {
      await NotificationService.instance.scheduleMedicines(medicines);
      alarmSetupError = null;
    } catch (error) {
      warning =
          'Medicine updated, but its alarm could not be scheduled: '
          '$error';
      alarmSetupError = warning;
    }
    notifyListeners();
    return warning;
  }

  Future<void> deleteMedicine(String id) async {
    await _repository!.deleteMedicine(id);
    medicines = await _repository!.getMedicines();
    notifyListeners();
    try {
      await NotificationService.instance.cancelMedicine(id);
      await NotificationService.instance.scheduleMedicines(medicines);
      alarmSetupError = null;
    } catch (error) {
      alarmSetupError =
          'Medicine deleted, but other medicine alarms could not be '
          'refreshed: $error';
    }
    notifyListeners();
  }

  @override
  void dispose() {
    if (_lifecycleObserverRegistered) {
      WidgetsBinding.instance.removeObserver(this);
    }
    _completionSubscription?.cancel();
    super.dispose();
  }
}
