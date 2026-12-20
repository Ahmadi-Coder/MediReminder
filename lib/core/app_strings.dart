import '../l10n/generated/app_localizations.dart';

class AppStrings {
  static AppLocalizations? _l10n;
  static void bind(AppLocalizations value) => _l10n = value;
  static void clear() => _l10n = null;
  static String medicineType(String raw) => switch (raw.toLowerCase()) {
    'tablet' => tablet,
    'capsule' => capsule,
    'syrup' => syrup,
    'injection' => injection,
    _ => raw,
  };

  static String get appName => _l10n?.appName ?? "MediReminder";
  static String get profile => _l10n?.profile ?? "Profile";
  static String get addMedicine => _l10n?.addMedicine ?? "Add medicine";
  static String get editMedicine => _l10n?.editMedicine ?? "Edit medicine";
  static String get medicineName => _l10n?.medicineName ?? "Medicine name";
  static String get darkMode => _l10n?.darkMode ?? "Dark mode";
  static String get alarmSound => _l10n?.alarmSound ?? "Alarm sound";
  static String get testAlarm => _l10n?.testAlarm ?? "Test alarm";
  static String get welcomeBack => _l10n?.welcomeBack ?? "Welcome Back";
  static String get welcomeSubtitle =>
      _l10n?.welcomeSubtitle ?? "Pick up right where you left off";
  static String get createSomethingNew =>
      _l10n?.createSomethingNew ?? "Create Something New";
  static String get resetPassword => _l10n?.resetPassword ?? "Reset Password";
  static String get fullName => _l10n?.fullName ?? "Full name";
  static String get email => _l10n?.email ?? "Email";
  static String get password => _l10n?.password ?? "Password";
  static String get confirmPassword =>
      _l10n?.confirmPassword ?? "Confirm password";
  static String get forgotPassword =>
      _l10n?.forgotPassword ?? "Forgot password?";
  static String get logIn => _l10n?.logIn ?? "Log in";
  static String get createAccount => _l10n?.createAccount ?? "Create account";
  static String get sendResetLink => _l10n?.sendResetLink ?? "Send reset link";
  static String get orContinueWith =>
      _l10n?.orContinueWith ?? "or continue with";
  static String get newHereSignUp =>
      _l10n?.newHereSignUp ?? "New here? Sign up";
  static String get alreadyHaveAccountLogIn =>
      _l10n?.alreadyHaveAccountLogIn ?? "Already have an account? Log in";
  static String get continueWithGoogle =>
      _l10n?.continueWithGoogle ?? "Continue with Google";
  static String get forgotPasswordSuccess =>
      _l10n?.forgotPasswordSuccess ?? "Check your email for the reset link.";
  static String get resend => _l10n?.resend ?? "Resend";
  static String get backToLogin => _l10n?.backToLogin ?? "Back to log in";
  static String get passwordShow => _l10n?.passwordShow ?? "Show password";
  static String get passwordHide => _l10n?.passwordHide ?? "Hide password";
  static String get google => _l10n?.google ?? "Google";
  static String get resetLinkSent =>
      _l10n?.resetLinkSent ?? "Password reset link sent.";
  static String get invalidEmail =>
      _l10n?.invalidEmail ?? "Enter a valid email address.";
  static String get nameRequired => _l10n?.nameRequired ?? "Enter your name.";
  static String get passwordTooShort =>
      _l10n?.passwordTooShort ?? "Password must be at least 6 characters.";
  static String get passwordsDoNotMatch =>
      _l10n?.passwordsDoNotMatch ?? "Passwords do not match.";
  static String get signInSubtitle =>
      _l10n?.signInSubtitle ??
      "Sign in to manage your medicines and reminders.";
  static String get resetEmailPrompt =>
      _l10n?.resetEmailPrompt ??
      "Enter your email to receive a password reset link.";
  static String get demoModeMessage =>
      _l10n?.demoModeMessage ??
      "Demo mode: Firebase configuration is not added yet.";
  static String get skip => _l10n?.skip ?? "Skip";
  static String get next => _l10n?.next ?? "Next";
  static String get getStarted => _l10n?.getStarted ?? "Get started";
  static String get onboardingReminderTitle =>
      _l10n?.onboardingReminderTitle ?? "Smart medicine reminders";
  static String get onboardingReminderBody =>
      _l10n?.onboardingReminderBody ??
      "Set your medicine schedule once and get notified on time, every day.";
  static String get onboardingTrackingTitle =>
      _l10n?.onboardingTrackingTitle ?? "Keep track of every dose";
  static String get onboardingTrackingBody =>
      _l10n?.onboardingTrackingBody ??
      "See what you have taken and stay consistent with your treatment.";
  static String get onboardingSafeTitle =>
      _l10n?.onboardingSafeTitle ?? "Your health, organized";
  static String get onboardingSafeBody =>
      _l10n?.onboardingSafeBody ??
      "Manage your medicines and reminders in one simple place.";
  static String get noAccount =>
      _l10n?.noAccount ?? "Don't have an account? Create account";
  static String get requestFailed =>
      _l10n?.requestFailed ?? "Could not complete the request.";
  static String get googleFailed =>
      _l10n?.googleFailed ?? "Google sign-in failed.";
  static String get setupTitle => _l10n?.setupTitle ?? "MediReminder setup";
  static String get firebaseSetupTitle =>
      _l10n?.firebaseSetupTitle ??
      "Connect Firebase to use the real Chrome app";
  static String get firebaseSetupInstructions =>
      _l10n?.firebaseSetupInstructions ??
      "Add a Firebase Web app and place its web configuration in assets/firebase/firebase_web_config.json. Then restart Chrome.";
  static String get home => _l10n?.home ?? "Home";
  static String get medicines => _l10n?.medicines ?? "Medicines";
  static String get history => _l10n?.history ?? "History";
  static String get myMedicines => _l10n?.myMedicines ?? "My medicines";
  static String get searchMedicine =>
      _l10n?.searchMedicine ?? "Search medicine...";
  static String get dailyReminders =>
      _l10n?.dailyReminders ?? "Daily reminders";
  static String get nextDose => _l10n?.nextDose ?? "Next dose";
  static String get noUpcomingDose =>
      _l10n?.noUpcomingDose ?? "No upcoming dose";
  static String get yourSchedule => _l10n?.yourSchedule ?? "Your schedule";
  static String get upcomingReminders =>
      _l10n?.upcomingReminders ?? "Upcoming reminders";
  static String get noMedicinesAdded =>
      _l10n?.noMedicinesAdded ?? "No medicines added yet";
  static String get noUpcomingReminders =>
      _l10n?.noUpcomingReminders ?? "No upcoming reminders";
  static String get addMedicineReminderHint =>
      _l10n?.addMedicineReminderHint ??
      "Add a medicine and set its reminder time to see it here.";
  static String get today => _l10n?.today ?? "Today";
  static String get tomorrow => _l10n?.tomorrow ?? "Tomorrow";
  static String get yesterday => _l10n?.yesterday ?? "Yesterday";
  static String get goodMorning => _l10n?.goodMorning ?? "Good morning";
  static String get goodAfternoon => _l10n?.goodAfternoon ?? "Good afternoon";
  static String get goodEvening => _l10n?.goodEvening ?? "Good evening";
  static String get goodNight => _l10n?.goodNight ?? "Good night";
  static String get dashboardSubtitle =>
      _l10n?.dashboardSubtitle ?? "Here is your medicine plan for today.";
  static String get noDoseHistory =>
      _l10n?.noDoseHistory ?? "No dose history yet";
  static String get doseHistoryHint =>
      _l10n?.doseHistoryHint ??
      "When you take a dose, tap Taken on its alarm and it will be saved here.";
  static String get type => _l10n?.type ?? "Type";
  static String get dosage => _l10n?.dosage ?? "Dosage";
  static String get stock => _l10n?.stock ?? "Stock";
  static String get notes => _l10n?.notes ?? "Notes";
  static String get frequency => _l10n?.frequency ?? "Frequency";
  static String get schedule => _l10n?.schedule ?? "Schedule";
  static String get daily => _l10n?.daily ?? "Every day";
  static String get everyNDays => _l10n?.everyNDays ?? "Every N days";
  static String get selectedWeekdays =>
      _l10n?.selectedWeekdays ?? "Selected weekdays";
  static String get fixedCourse => _l10n?.fixedCourse ?? "Fixed course";
  static String get intervalDays => _l10n?.intervalDays ?? "Interval in days";
  static String get selectWeekdays =>
      _l10n?.selectWeekdays ?? "Select weekdays";
  static String get startDate => _l10n?.startDate ?? "Start date";
  static String get endDate => _l10n?.endDate ?? "End date";
  static String get courseLength =>
      _l10n?.courseLength ?? "Course length in days";
  static String get unitsPerDose => _l10n?.unitsPerDose ?? "Units per dose";
  static String get refillThresholdDays =>
      _l10n?.refillThresholdDays ?? "Low stock threshold (days)";
  static String get scheduleDateHelp =>
      _l10n?.scheduleDateHelp ??
      "Reminders start on the start date. End date is optional; leave it unset for ongoing reminders.";
  static String get unitsPerDoseHelp =>
      _l10n?.unitsPerDoseHelp ??
      "How many stock units are used each time you take this medicine (for example, tablets per dose).";
  static String get refillThresholdDaysHelp =>
      _l10n?.refillThresholdDaysHelp ??
      "Show a low-stock warning when the estimated supply reaches this many days.";
  static String get mondayShort => _l10n?.mondayShort ?? "Mon";
  static String get tuesdayShort => _l10n?.tuesdayShort ?? "Tue";
  static String get wednesdayShort => _l10n?.wednesdayShort ?? "Wed";
  static String get thursdayShort => _l10n?.thursdayShort ?? "Thu";
  static String get fridayShort => _l10n?.fridayShort ?? "Fri";
  static String get saturdayShort => _l10n?.saturdayShort ?? "Sat";
  static String get sundayShort => _l10n?.sundayShort ?? "Sun";
  static String get scheduleInvalidDateRange =>
      _l10n?.scheduleInvalidDateRange ??
      "End date must be on or after the start date.";
  static String get scheduleSelectWeekdayError =>
      _l10n?.scheduleSelectWeekdayError ?? "Select at least one weekday.";
  static String get scheduleIntervalError =>
      _l10n?.scheduleIntervalError ?? "Interval must be at least 2 days.";
  static String get refillStock => _l10n?.refillStock ?? "Refill / add stock";
  static String get refillAmount => _l10n?.refillAmount ?? "Amount to add";
  static String get refill => _l10n?.refill ?? "Add stock";
  static String get lowStock => _l10n?.lowStock ?? "Low stock";
  static String get markTaken => _l10n?.markTaken ?? "Mark taken";
  static String get markSkipped => _l10n?.markSkipped ?? "Skip dose";
  static String get markMissed => _l10n?.markMissed ?? "Mark missed";
  static String get skipReason => _l10n?.skipReason ?? "Reason (optional)";
  static String get reasonSideEffects =>
      _l10n?.reasonSideEffects ?? "Side effects";
  static String get reasonRanOut => _l10n?.reasonRanOut ?? "Ran out";
  static String get reasonDoctorAdvised =>
      _l10n?.reasonDoctorAdvised ?? "Doctor advised";
  static String get statusAll => _l10n?.statusAll ?? "All";
  static String get statusMissed => _l10n?.statusMissed ?? "Missed";
  static String get statusSkipped => _l10n?.statusSkipped ?? "Skipped";
  static String get statusTaken => _l10n?.statusTaken ?? "Taken";
  static String get markTakenConfirmation =>
      _l10n?.markTakenConfirmation ?? "Mark this dose as taken?";
  static String get doseActions => _l10n?.doseActions ?? "Dose actions";
  static String get noReason => _l10n?.noReason ?? "No reason";
  static String get noMatchingDoseHistory =>
      _l10n?.noMatchingDoseHistory ?? "No doses match this filter.";
  static String get statistics => _l10n?.statistics ?? "Statistics";
  static String get lastSevenDays => _l10n?.lastSevenDays ?? "7 days";
  static String get lastThirtyDays => _l10n?.lastThirtyDays ?? "30 days";
  static String get adherence => _l10n?.adherence ?? "Adherence";
  static String get currentStreak => _l10n?.currentStreak ?? "Current streak";
  static String get bestStreak => _l10n?.bestStreak ?? "Best streak";
  static String get dailyAdherence =>
      _l10n?.dailyAdherence ?? "Daily adherence";
  static String get adherenceFormula =>
      _l10n?.adherenceFormula ??
      "Adherence = taken \u00f7 (taken + missed). Skipped doses are excluded.";
  static String get perMedicine => _l10n?.perMedicine ?? "Per medicine";
  static String get perWeekday => _l10n?.perWeekday ?? "Per weekday";
  static String get statsEmpty =>
      _l10n?.statsEmpty ?? "Add a medicine and record doses to see statistics.";
  static String get monday => _l10n?.monday ?? "Monday";
  static String get tuesday => _l10n?.tuesday ?? "Tuesday";
  static String get wednesday => _l10n?.wednesday ?? "Wednesday";
  static String get thursday => _l10n?.thursday ?? "Thursday";
  static String get friday => _l10n?.friday ?? "Friday";
  static String get saturday => _l10n?.saturday ?? "Saturday";
  static String get sunday => _l10n?.sunday ?? "Sunday";
  static String get syncing => _l10n?.syncing ?? "Syncing changes";
  static String get synced => _l10n?.synced ?? "Changes synced";
  static String get offline => _l10n?.offline ?? "Offline";
  static String get localOnly => _l10n?.localOnly ?? "Local only";
  static String get notesOptional => _l10n?.notesOptional ?? "Notes (optional)";
  static String get addTime => _l10n?.addTime ?? "Add time";
  static String get saveMedicine => _l10n?.saveMedicine ?? "Save medicine";
  static String get updateMedicine =>
      _l10n?.updateMedicine ?? "Update medicine";
  static String get enterMedicineNameError =>
      _l10n?.enterMedicineNameError ?? "Enter a medicine name.";
  static String get medicineDetails =>
      _l10n?.medicineDetails ?? "Medicine details";
  static String get reminderTimes => _l10n?.reminderTimes ?? "Reminder times";
  static String get stockRemaining => _l10n?.stockRemaining ?? "remaining";
  static String get none => _l10n?.none ?? "None";
  static String get deleteMedicineQuestion =>
      _l10n?.deleteMedicineQuestion ?? "Delete medicine?";
  static String get cancel => _l10n?.cancel ?? "Cancel";
  static String get delete => _l10n?.delete ?? "Delete";
  static String get deleteMedicine =>
      _l10n?.deleteMedicine ?? "Delete medicine";
  static String get medicineDeleteConfirmationTail =>
      _l10n?.medicineDeleteConfirmationTail ??
      "and all its reminders will be removed.";
  static String get darkAppearance =>
      _l10n?.darkAppearance ?? "Dark appearance";
  static String get lightAppearance =>
      _l10n?.lightAppearance ?? "Light appearance";
  static String get tone => _l10n?.tone ?? "Tone";
  static String get loudBeep => _l10n?.loudBeep ?? "Loud beep";
  static String get classicAlarm => _l10n?.classicAlarm ?? "Classic alarm";
  static String get gentleChime => _l10n?.gentleChime ?? "Gentle chime";
  static String get volume => _l10n?.volume ?? "Volume";
  static String get fadeIn => _l10n?.fadeIn ?? "Fade-in";
  static String get fadeInDescription =>
      _l10n?.fadeInDescription ?? "Increase volume over 3 seconds";
  static String get vibration => _l10n?.vibration ?? "Vibration";
  static String get alarmTestScheduled =>
      _l10n?.alarmTestScheduled ?? "Alarm test scheduled for 1 second.";
  static String get alarmPermissionNeeded =>
      _l10n?.alarmPermissionNeeded ?? "Alarm permission needed";
  static String get alarmPermissionDescription =>
      _l10n?.alarmPermissionDescription ??
      "Allow notifications and exact alarms for dose reminders.";
  static String get batteryHelp =>
      _l10n?.batteryHelp ?? "Keep reminders reliable";
  static String get batteryHelpIntro =>
      _l10n?.batteryHelpIntro ??
      "Some phones limit background apps to save battery. If reminders are delayed, adjust MediReminder battery settings.";
  static String get batteryHelpStepOne =>
      _l10n?.batteryHelpStepOne ??
      "Open Settings, then Apps, then MediReminder, then Battery.";
  static String get batteryHelpStepTwo =>
      _l10n?.batteryHelpStepTwo ??
      "Allow background activity or choose Unrestricted. Wording varies by phone.";
  static String get batteryHelpStepThree =>
      _l10n?.batteryHelpStepThree ??
      "If available, turn off battery optimization for MediReminder. No special battery permission is needed.";
  static String get alarmSetupIssue =>
      _l10n?.alarmSetupIssue ?? "Alarm setup issue";
  static String get enable => _l10n?.enable ?? "Enable";
  static String get medicineAlarmsEnabled =>
      _l10n?.medicineAlarmsEnabled ?? "Medicine alarms are enabled.";
  static String get alarmPermissionsNotGranted =>
      _l10n?.alarmPermissionsNotGranted ??
      "Alarm permissions were not granted.";
  static String get signOut => _l10n?.signOut ?? "Sign out";
  static String get replayIntro => _l10n?.replayIntro ?? "Replay intro";
  static String get taken => _l10n?.taken ?? "Taken";
  static String get tablet => _l10n?.tablet ?? "Tablet";
  static String get capsule => _l10n?.capsule ?? "Capsule";
  static String get syrup => _l10n?.syrup ?? "Syrup";
  static String get injection => _l10n?.injection ?? "Injection";
  static String get onceDaily => _l10n?.onceDaily ?? "Once daily";
  static String get twiceDaily => _l10n?.twiceDaily ?? "Twice daily";
  static String get threeTimesDaily =>
      _l10n?.threeTimesDaily ?? "Three times daily";
  static String get morning => _l10n?.morning ?? "Morning";
  static String get night => _l10n?.night ?? "Night";
  static String get asPrescribed => _l10n?.asPrescribed ?? "As prescribed";
  static String get alarmPermissionDenied =>
      _l10n?.alarmPermissionDenied ??
      "Allow notifications and exact alarms to schedule medicine alarms.";
  static String get signInToManageMedicines =>
      _l10n?.signInToManageMedicines ?? "Sign in to manage medicines.";
  static String get signInAgainForHistory =>
      _l10n?.signInAgainForHistory ??
      "Sign in again to save this dose to history.";
  static String get invalidMedicineRecord =>
      _l10n?.invalidMedicineRecord ??
      "Medicine record is missing required fields.";
  static String get authInvalidCredentials =>
      _l10n?.authInvalidCredentials ?? "Email or password is incorrect.";
  static String get authEmailInUse =>
      _l10n?.authEmailInUse ?? "An account already exists for this email.";
  static String get authWeakPassword =>
      _l10n?.authWeakPassword ??
      "Choose a stronger password (at least 6 characters).";
  static String get networkError =>
      _l10n?.networkError ?? "Network error. Check your internet connection.";
  static String get googleSignInCancelled =>
      _l10n?.googleSignInCancelled ?? "Google sign-in was cancelled.";
  static String get signInUnavailable =>
      _l10n?.signInUnavailable ??
      "This sign-in option is not currently available.";
  static String get firebaseNotConfigured =>
      _l10n?.firebaseNotConfigured ??
      "This feature is available after Firebase is configured.";
  static String get authenticationFailed =>
      _l10n?.authenticationFailed ?? "Authentication failed. Please try again.";
  static String medicinesRemaining(int count) =>
      _l10n?.medicinesRemaining(count) ?? "{count} left";
  static String stockCount(int count) =>
      _l10n?.stockCount(count) ?? "{count} remaining";
  static String scheduleEveryDays(int days) =>
      _l10n?.scheduleEveryDays(days) ?? "Every {days} days";
  static String courseDaysSummary(int days) =>
      _l10n?.courseDaysSummary(days) ?? "{days}-day course";
  static String unitsAdded(int units) =>
      _l10n?.unitsAdded(units) ?? "{units} units added";
  static String streakDays(int days) =>
      _l10n?.streakDays(days) ?? "{days} days";
  static String volumePercent(int percent) =>
      _l10n?.volumePercent(percent) ?? "{percent}%";
  static String saveMedicineFailed(Object error) =>
      _l10n?.saveMedicineFailed(error.toString()) ??
      "Could not save medicine: {error}";
  static String saveMedicineAlarmFailed(Object error) =>
      _l10n?.saveMedicineAlarmFailed(error.toString()) ??
      "Medicine saved, but its alarm could not be scheduled: {error}";
  static String updateMedicineAlarmFailed(Object error) =>
      _l10n?.updateMedicineAlarmFailed(error.toString()) ??
      "Medicine updated, but its alarm could not be scheduled: {error}";
  static String deleteMedicineAlarmFailed(Object error) =>
      _l10n?.deleteMedicineAlarmFailed(error.toString()) ??
      "Medicine deleted, but other medicine alarms could not be refreshed: {error}";
  static String restoreAlarmsFailed(Object error) =>
      _l10n?.restoreAlarmsFailed(error.toString()) ??
      "Could not restore medicine alarms: {error}";
  static String refreshAlarmsFailed(Object error) =>
      _l10n?.refreshAlarmsFailed(error.toString()) ??
      "Could not refresh medicine alarms: {error}";
  static String scheduleAlarmsFailed(Object error) =>
      _l10n?.scheduleAlarmsFailed(error.toString()) ??
      "Could not schedule medicine alarms: {error}";
  static String saveDoseFailed(Object error) =>
      _l10n?.saveDoseFailed(error.toString()) ??
      "Could not save the dose to history: {error}";
  static String authRequestFailed(Object error) =>
      _l10n?.authRequestFailed(error.toString()) ??
      "Could not complete the request. {error}";
  static String googleSignInFailed(Object error) =>
      _l10n?.googleSignInFailed(error.toString()) ??
      "Google sign-in failed. {error}";
  static String saveThemeFailed(Object error) =>
      _l10n?.saveThemeFailed(error.toString()) ??
      "Could not save theme: {error}";
  static String playAlarmTestFailed(Object error) =>
      _l10n?.playAlarmTestFailed(error.toString()) ??
      "Could not play alarm test: {error}";
  static String enableAlarmsFailed(Object error) =>
      _l10n?.enableAlarmsFailed(error.toString()) ??
      "Could not enable alarms: {error}";
  static String deleteMedicineConfirmation(String name) =>
      _l10n?.deleteMedicineConfirmation(name) ??
      "{name} and all its reminders will be removed.";
  static String get systemDefault => _l10n?.systemDefault ?? "System default";
  static String get languageEnglish => _l10n?.languageEnglish ?? "English";
  static String get languageUrdu => _l10n?.languageUrdu ?? "????";
  static String get languageArabic => _l10n?.languageArabic ?? "???????";
  static String get languageHindi => _l10n?.languageHindi ?? "??????";
  static String get languageSpanish => _l10n?.languageSpanish ?? "Espa?ol";
  static String get languageFrench => _l10n?.languageFrench ?? "Fran?ais";
  static String get language => _l10n?.language ?? "Language";
  static String get alarmTestTitle =>
      _l10n?.alarmTestTitle ?? "MediReminder alarm test";
  static String get alarmTestBody =>
      _l10n?.alarmTestBody ?? "This is your configured alarm sound.";
  static String alarmTimeForMedicine(String name) =>
      _l10n?.alarmTimeForMedicine(name) ?? "Time for {name}";
  static String alarmDoseBody(String dosage, String notes) =>
      _l10n?.alarmDoseBody(dosage, notes) ?? "{dosage}{notes}";
  static String get alarmStop => _l10n?.alarmStop ?? "Taken";
  static String get alarmSnooze => _l10n?.alarmSnooze ?? "Snooze 10 min";
}
