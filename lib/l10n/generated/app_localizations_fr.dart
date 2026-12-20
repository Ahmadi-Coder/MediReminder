// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'MediReminder';

  @override
  String get profile => 'Profil';

  @override
  String get addMedicine => 'Add medicine';

  @override
  String get editMedicine => 'Edit medicine';

  @override
  String get medicineName => 'Medicine name';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get alarmSound => 'Alarm sound';

  @override
  String get testAlarm => 'Test alarm';

  @override
  String get welcomeBack => 'Bon retour';

  @override
  String get welcomeSubtitle => 'Pick up right where you left off';

  @override
  String get createSomethingNew => 'Create Something New';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get fullName => 'Nom complet';

  @override
  String get email => 'Adresse e-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get forgotPassword => 'Mot de passe oubli? ?';

  @override
  String get logIn => 'Se connecter';

  @override
  String get createAccount => 'Create account';

  @override
  String get sendResetLink => 'Send reset link';

  @override
  String get orContinueWith => 'or continue with';

  @override
  String get newHereSignUp => 'New here? Sign up';

  @override
  String get alreadyHaveAccountLogIn => 'Already have an account? Log in';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get forgotPasswordSuccess => 'Check your email for the reset link.';

  @override
  String get resend => 'Renvoyer';

  @override
  String get backToLogin => 'Back to log in';

  @override
  String get passwordShow => 'Show password';

  @override
  String get passwordHide => 'Hide password';

  @override
  String get google => 'Google';

  @override
  String get resetLinkSent => 'Password reset link sent.';

  @override
  String get invalidEmail => 'Saisissez une adresse e-mail valide.';

  @override
  String get nameRequired => 'Saisissez votre nom.';

  @override
  String get passwordTooShort => 'Password must be at least 6 characters.';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas.';

  @override
  String get signInSubtitle =>
      'Sign in to manage your medicines and reminders.';

  @override
  String get resetEmailPrompt =>
      'Enter your email to receive a password reset link.';

  @override
  String get demoModeMessage =>
      'Demo mode: Firebase configuration is not added yet.';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get started';

  @override
  String get onboardingReminderTitle => 'Smart medicine reminders';

  @override
  String get onboardingReminderBody =>
      'Set your medicine schedule once and get notified on time, every day.';

  @override
  String get onboardingTrackingTitle => 'Keep track of every dose';

  @override
  String get onboardingTrackingBody =>
      'See what you have taken and stay consistent with your treatment.';

  @override
  String get onboardingSafeTitle => 'Your health, organized';

  @override
  String get onboardingSafeBody =>
      'Manage your medicines and reminders in one simple place.';

  @override
  String get noAccount => 'Don\'t have an account? Create account';

  @override
  String get requestFailed => 'Could not complete the request.';

  @override
  String get googleFailed => 'Google sign-in failed.';

  @override
  String get setupTitle => 'MediReminder setup';

  @override
  String get firebaseSetupTitle =>
      'Connect Firebase to use the real Chrome app';

  @override
  String get firebaseSetupInstructions =>
      'Add a Firebase Web app and place its web configuration in assets/firebase/firebase_web_config.json. Then restart Chrome.';

  @override
  String get home => 'Accueil';

  @override
  String get medicines => 'Medicines';

  @override
  String get history => 'Historique';

  @override
  String get myMedicines => 'My medicines';

  @override
  String get searchMedicine => 'Search medicine...';

  @override
  String get dailyReminders => 'Rappels quotidiens';

  @override
  String get nextDose => 'Prochaine dose';

  @override
  String get noUpcomingDose => 'No upcoming dose';

  @override
  String get yourSchedule => 'Votre programme';

  @override
  String get upcomingReminders => 'Upcoming reminders';

  @override
  String get noMedicinesAdded => 'No medicines added yet';

  @override
  String get noUpcomingReminders => 'No upcoming reminders';

  @override
  String get addMedicineReminderHint =>
      'Add a medicine and set its reminder time to see it here.';

  @override
  String get today => 'Today';

  @override
  String get tomorrow => 'Demain';

  @override
  String get yesterday => 'Hier';

  @override
  String get goodMorning => 'Bonjour';

  @override
  String get goodAfternoon => 'Good afternoon';

  @override
  String get goodEvening => 'Bonsoir';

  @override
  String get goodNight => 'Bonne nuit';

  @override
  String get dashboardSubtitle => 'Here is your medicine plan for today.';

  @override
  String get noDoseHistory => 'No dose history yet';

  @override
  String get doseHistoryHint =>
      'When you take a dose, tap Taken on its alarm and it will be saved here.';

  @override
  String get type => 'Type';

  @override
  String get dosage => 'Dose';

  @override
  String get stock => 'Stock';

  @override
  String get notes => 'Notes';

  @override
  String get frequency => 'Frequency';

  @override
  String get schedule => 'Programme';

  @override
  String get daily => 'Chaque jour';

  @override
  String get everyNDays => 'Tous les N jours';

  @override
  String get selectedWeekdays => 'Jours de la semaine choisis';

  @override
  String get fixedCourse => 'Fixed course';

  @override
  String get intervalDays => 'Intervalle en jours';

  @override
  String get selectWeekdays => 'Choisir les jours';

  @override
  String get startDate => 'Start date';

  @override
  String get endDate => 'Date de fin';

  @override
  String get courseLength => 'Course length in days';

  @override
  String get unitsPerDose => 'Units per dose';

  @override
  String get refillThresholdDays => 'Seuil de stock faible (jours)';

  @override
  String get mondayShort => 'Lun';

  @override
  String get tuesdayShort => 'Mar';

  @override
  String get wednesdayShort => 'Mer';

  @override
  String get thursdayShort => 'Jeu';

  @override
  String get fridayShort => 'Ven';

  @override
  String get saturdayShort => 'Sam';

  @override
  String get sundayShort => 'Dim';

  @override
  String get scheduleInvalidDateRange =>
      'End date must be on or after the start date.';

  @override
  String get scheduleSelectWeekdayError => 'Select at least one weekday.';

  @override
  String get scheduleIntervalError => 'Interval must be at least 2 days.';

  @override
  String get refillStock => 'Refill / add stock';

  @override
  String get refillAmount => 'Amount to add';

  @override
  String get refill => 'Ajouter du stock';

  @override
  String get lowStock => 'Stock faible';

  @override
  String get markTaken => 'Marquer comme prise';

  @override
  String get markSkipped => 'Ignorer la dose';

  @override
  String get markMissed => 'Mark missed';

  @override
  String get skipReason => 'Motif (facultatif)';

  @override
  String get reasonSideEffects => 'Effets secondaires';

  @override
  String get reasonRanOut => 'Ran out';

  @override
  String get reasonDoctorAdvised => 'Doctor advised';

  @override
  String get statusAll => 'Tout';

  @override
  String get statusMissed => 'Missed';

  @override
  String get statusSkipped => 'Skipped';

  @override
  String get statusTaken => 'Prises';

  @override
  String get markTakenConfirmation => 'Mark this dose as taken?';

  @override
  String get doseActions => 'Dose actions';

  @override
  String get noReason => 'No reason';

  @override
  String get noMatchingDoseHistory => 'No doses match this filter.';

  @override
  String get statistics => 'Statistiques';

  @override
  String get lastSevenDays => '7 jours';

  @override
  String get lastThirtyDays => '30 jours';

  @override
  String get adherence => 'Observance';

  @override
  String get currentStreak => 'Current streak';

  @override
  String get bestStreak => 'Best streak';

  @override
  String get dailyAdherence => 'Observance quotidienne';

  @override
  String get adherenceFormula =>
      'Adherence = taken ÷ (taken + missed). Skipped doses are excluded.';

  @override
  String get perMedicine => 'Per medicine';

  @override
  String get perWeekday => 'Par jour de la semaine';

  @override
  String get statsEmpty => 'Add a medicine and record doses to see statistics.';

  @override
  String get monday => 'Monday';

  @override
  String get tuesday => 'Tuesday';

  @override
  String get wednesday => 'Wednesday';

  @override
  String get thursday => 'Thursday';

  @override
  String get friday => 'Friday';

  @override
  String get saturday => 'Saturday';

  @override
  String get sunday => 'Sunday';

  @override
  String get syncing => 'Synchronisation des modifications';

  @override
  String get synced => 'Changes synced';

  @override
  String get notesOptional => 'Notes (facultatif)';

  @override
  String get addTime => 'Ajouter une heure';

  @override
  String get saveMedicine => 'Save medicine';

  @override
  String get updateMedicine => 'Update medicine';

  @override
  String get enterMedicineNameError => 'Enter a medicine name.';

  @override
  String get medicineDetails => 'Medicine details';

  @override
  String get reminderTimes => 'Heures de rappel';

  @override
  String get stockRemaining => 'remaining';

  @override
  String get none => 'Aucun';

  @override
  String get deleteMedicineQuestion => 'Supprimer le m?dicament ?';

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get deleteMedicine => 'Delete medicine';

  @override
  String get medicineDeleteConfirmationTail =>
      'and all its reminders will be removed.';

  @override
  String get darkAppearance => 'Apparence sombre';

  @override
  String get lightAppearance => 'Apparence claire';

  @override
  String get tone => 'Sonnerie';

  @override
  String get loudBeep => 'Loud beep';

  @override
  String get classicAlarm => 'Classic alarm';

  @override
  String get gentleChime => 'Gentle chime';

  @override
  String get volume => 'Volume';

  @override
  String get fadeIn => 'Fade-in';

  @override
  String get fadeInDescription => 'Increase volume over 3 seconds';

  @override
  String get vibration => 'Vibration';

  @override
  String get alarmTestScheduled => 'Alarm test scheduled for 1 second.';

  @override
  String get alarmPermissionNeeded => 'Alarm permission needed';

  @override
  String get alarmPermissionDescription =>
      'Allow notifications and exact alarms for dose reminders.';

  @override
  String get alarmSetupIssue => 'Alarm setup issue';

  @override
  String get enable => 'Activer';

  @override
  String get medicineAlarmsEnabled => 'Medicine alarms are enabled.';

  @override
  String get alarmPermissionsNotGranted =>
      'Alarm permissions were not granted.';

  @override
  String get signOut => 'Sign out';

  @override
  String get replayIntro => 'Replay intro';

  @override
  String get taken => 'Prise';

  @override
  String get tablet => 'Tablet';

  @override
  String get capsule => 'Capsule';

  @override
  String get syrup => 'Sirop';

  @override
  String get injection => 'Injection';

  @override
  String get onceDaily => 'Une fois par jour';

  @override
  String get twiceDaily => 'Deux fois par jour';

  @override
  String get threeTimesDaily => 'Three times daily';

  @override
  String get morning => 'Matin';

  @override
  String get night => 'Soir';

  @override
  String get asPrescribed => 'Selon prescription';

  @override
  String get alarmPermissionDenied =>
      'Allow notifications and exact alarms to schedule medicine alarms.';

  @override
  String get signInToManageMedicines => 'Sign in to manage medicines.';

  @override
  String get signInAgainForHistory =>
      'Sign in again to save this dose to history.';

  @override
  String get invalidMedicineRecord =>
      'Medicine record is missing required fields.';

  @override
  String get authInvalidCredentials => 'Email or password is incorrect.';

  @override
  String get authEmailInUse => 'An account already exists for this email.';

  @override
  String get authWeakPassword =>
      'Choose a stronger password (at least 6 characters).';

  @override
  String get networkError => 'Network error. Check your internet connection.';

  @override
  String get googleSignInCancelled => 'Google sign-in was cancelled.';

  @override
  String get signInUnavailable =>
      'This sign-in option is not currently available.';

  @override
  String get firebaseNotConfigured =>
      'This feature is available after Firebase is configured.';

  @override
  String get authenticationFailed => 'Authentication failed. Please try again.';

  @override
  String medicinesRemaining(int count) {
    return '$count left';
  }

  @override
  String stockCount(int count) {
    return '$count remaining';
  }

  @override
  String scheduleEveryDays(int days) {
    return 'Every $days days';
  }

  @override
  String courseDaysSummary(int days) {
    return '$days-day course';
  }

  @override
  String unitsAdded(int units) {
    return '$units units added';
  }

  @override
  String streakDays(int days) {
    return '$days days';
  }

  @override
  String volumePercent(int percent) {
    return '$percent%';
  }

  @override
  String saveMedicineFailed(String error) {
    return 'Could not save medicine: $error';
  }

  @override
  String saveMedicineAlarmFailed(String error) {
    return 'Medicine saved, but its alarm could not be scheduled: $error';
  }

  @override
  String updateMedicineAlarmFailed(String error) {
    return 'Medicine updated, but its alarm could not be scheduled: $error';
  }

  @override
  String deleteMedicineAlarmFailed(String error) {
    return 'Medicine deleted, but other medicine alarms could not be refreshed: $error';
  }

  @override
  String restoreAlarmsFailed(String error) {
    return 'Could not restore medicine alarms: $error';
  }

  @override
  String refreshAlarmsFailed(String error) {
    return 'Could not refresh medicine alarms: $error';
  }

  @override
  String scheduleAlarmsFailed(String error) {
    return 'Could not schedule medicine alarms: $error';
  }

  @override
  String saveDoseFailed(String error) {
    return 'Could not save the dose to history: $error';
  }

  @override
  String authRequestFailed(String error) {
    return 'Could not complete the request. $error';
  }

  @override
  String googleSignInFailed(String error) {
    return 'Google sign-in failed. $error';
  }

  @override
  String saveThemeFailed(String error) {
    return 'Could not save theme: $error';
  }

  @override
  String playAlarmTestFailed(String error) {
    return 'Could not play alarm test: $error';
  }

  @override
  String enableAlarmsFailed(String error) {
    return 'Could not enable alarms: $error';
  }

  @override
  String deleteMedicineConfirmation(String name) {
    return '$name and all its reminders will be removed.';
  }

  @override
  String get systemDefault => 'System default';

  @override
  String get languageEnglish => 'Anglais';

  @override
  String get languageUrdu => 'Ourdou';

  @override
  String get languageArabic => 'Arabe';

  @override
  String get languageHindi => 'Hindi';

  @override
  String get languageSpanish => 'Espagnol';

  @override
  String get languageFrench => 'Fran?ais';

  @override
  String get language => 'Langue';

  @override
  String get alarmTestTitle => 'MediReminder alarm test';

  @override
  String get alarmTestBody => 'This is your configured alarm sound.';

  @override
  String alarmTimeForMedicine(String name) {
    return 'Time for $name';
  }

  @override
  String alarmDoseBody(String dosage, String notes) {
    return '$dosage$notes';
  }

  @override
  String get alarmStop => 'Taken';

  @override
  String get alarmSnooze => 'Snooze 10 min';
}
