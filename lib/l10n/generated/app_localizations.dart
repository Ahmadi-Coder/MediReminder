import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('ur'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'MediReminder'**
  String get appName;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @addMedicine.
  ///
  /// In en, this message translates to:
  /// **'Add medicine'**
  String get addMedicine;

  /// No description provided for @editMedicine.
  ///
  /// In en, this message translates to:
  /// **'Edit medicine'**
  String get editMedicine;

  /// No description provided for @medicineName.
  ///
  /// In en, this message translates to:
  /// **'Medicine name'**
  String get medicineName;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark mode'**
  String get darkMode;

  /// No description provided for @alarmSound.
  ///
  /// In en, this message translates to:
  /// **'Alarm sound'**
  String get alarmSound;

  /// No description provided for @testAlarm.
  ///
  /// In en, this message translates to:
  /// **'Test alarm'**
  String get testAlarm;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick up right where you left off'**
  String get welcomeSubtitle;

  /// No description provided for @createSomethingNew.
  ///
  /// In en, this message translates to:
  /// **'Create Something New'**
  String get createSomethingNew;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @sendResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send reset link'**
  String get sendResetLink;

  /// No description provided for @orContinueWith.
  ///
  /// In en, this message translates to:
  /// **'or continue with'**
  String get orContinueWith;

  /// No description provided for @newHereSignUp.
  ///
  /// In en, this message translates to:
  /// **'New here? Sign up'**
  String get newHereSignUp;

  /// No description provided for @alreadyHaveAccountLogIn.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Log in'**
  String get alreadyHaveAccountLogIn;

  /// No description provided for @continueWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// No description provided for @forgotPasswordSuccess.
  ///
  /// In en, this message translates to:
  /// **'Check your email for the reset link.'**
  String get forgotPasswordSuccess;

  /// No description provided for @resend.
  ///
  /// In en, this message translates to:
  /// **'Resend'**
  String get resend;

  /// No description provided for @backToLogin.
  ///
  /// In en, this message translates to:
  /// **'Back to log in'**
  String get backToLogin;

  /// No description provided for @passwordShow.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get passwordShow;

  /// No description provided for @passwordHide.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get passwordHide;

  /// No description provided for @google.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get google;

  /// No description provided for @resetLinkSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset link sent.'**
  String get resetLinkSent;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get invalidEmail;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your name.'**
  String get nameRequired;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get passwordTooShort;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordsDoNotMatch;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage your medicines and reminders.'**
  String get signInSubtitle;

  /// No description provided for @resetEmailPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter your email to receive a password reset link.'**
  String get resetEmailPrompt;

  /// No description provided for @demoModeMessage.
  ///
  /// In en, this message translates to:
  /// **'Demo mode: Firebase configuration is not added yet.'**
  String get demoModeMessage;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @onboardingReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart medicine reminders'**
  String get onboardingReminderTitle;

  /// No description provided for @onboardingReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Set your medicine schedule once and get notified on time, every day.'**
  String get onboardingReminderBody;

  /// No description provided for @onboardingTrackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep track of every dose'**
  String get onboardingTrackingTitle;

  /// No description provided for @onboardingTrackingBody.
  ///
  /// In en, this message translates to:
  /// **'See what you have taken and stay consistent with your treatment.'**
  String get onboardingTrackingBody;

  /// No description provided for @onboardingSafeTitle.
  ///
  /// In en, this message translates to:
  /// **'Your health, organized'**
  String get onboardingSafeTitle;

  /// No description provided for @onboardingSafeBody.
  ///
  /// In en, this message translates to:
  /// **'Manage your medicines and reminders in one simple place.'**
  String get onboardingSafeBody;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Create account'**
  String get noAccount;

  /// No description provided for @requestFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not complete the request.'**
  String get requestFailed;

  /// No description provided for @googleFailed.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed.'**
  String get googleFailed;

  /// No description provided for @setupTitle.
  ///
  /// In en, this message translates to:
  /// **'MediReminder setup'**
  String get setupTitle;

  /// No description provided for @firebaseSetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect Firebase to use the real Chrome app'**
  String get firebaseSetupTitle;

  /// No description provided for @firebaseSetupInstructions.
  ///
  /// In en, this message translates to:
  /// **'Add a Firebase Web app and place its web configuration in assets/firebase/firebase_web_config.json. Then restart Chrome.'**
  String get firebaseSetupInstructions;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @medicines.
  ///
  /// In en, this message translates to:
  /// **'Medicines'**
  String get medicines;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @myMedicines.
  ///
  /// In en, this message translates to:
  /// **'My medicines'**
  String get myMedicines;

  /// No description provided for @searchMedicine.
  ///
  /// In en, this message translates to:
  /// **'Search medicine...'**
  String get searchMedicine;

  /// No description provided for @dailyReminders.
  ///
  /// In en, this message translates to:
  /// **'Daily reminders'**
  String get dailyReminders;

  /// No description provided for @nextDose.
  ///
  /// In en, this message translates to:
  /// **'Next dose'**
  String get nextDose;

  /// No description provided for @noUpcomingDose.
  ///
  /// In en, this message translates to:
  /// **'No upcoming dose'**
  String get noUpcomingDose;

  /// No description provided for @yourSchedule.
  ///
  /// In en, this message translates to:
  /// **'Your schedule'**
  String get yourSchedule;

  /// No description provided for @upcomingReminders.
  ///
  /// In en, this message translates to:
  /// **'Upcoming reminders'**
  String get upcomingReminders;

  /// No description provided for @noMedicinesAdded.
  ///
  /// In en, this message translates to:
  /// **'No medicines added yet'**
  String get noMedicinesAdded;

  /// No description provided for @noUpcomingReminders.
  ///
  /// In en, this message translates to:
  /// **'No upcoming reminders'**
  String get noUpcomingReminders;

  /// No description provided for @addMedicineReminderHint.
  ///
  /// In en, this message translates to:
  /// **'Add a medicine and set its reminder time to see it here.'**
  String get addMedicineReminderHint;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get goodEvening;

  /// No description provided for @goodNight.
  ///
  /// In en, this message translates to:
  /// **'Good night'**
  String get goodNight;

  /// No description provided for @dashboardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Here is your medicine plan for today.'**
  String get dashboardSubtitle;

  /// No description provided for @noDoseHistory.
  ///
  /// In en, this message translates to:
  /// **'No dose history yet'**
  String get noDoseHistory;

  /// No description provided for @doseHistoryHint.
  ///
  /// In en, this message translates to:
  /// **'When you take a dose, tap Taken on its alarm and it will be saved here.'**
  String get doseHistoryHint;

  /// No description provided for @type.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get type;

  /// No description provided for @dosage.
  ///
  /// In en, this message translates to:
  /// **'Dosage'**
  String get dosage;

  /// No description provided for @stock.
  ///
  /// In en, this message translates to:
  /// **'Stock'**
  String get stock;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @frequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get frequency;

  /// No description provided for @schedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get schedule;

  /// No description provided for @daily.
  ///
  /// In en, this message translates to:
  /// **'Every day'**
  String get daily;

  /// No description provided for @everyNDays.
  ///
  /// In en, this message translates to:
  /// **'Every N days'**
  String get everyNDays;

  /// No description provided for @selectedWeekdays.
  ///
  /// In en, this message translates to:
  /// **'Selected weekdays'**
  String get selectedWeekdays;

  /// No description provided for @fixedCourse.
  ///
  /// In en, this message translates to:
  /// **'Fixed course'**
  String get fixedCourse;

  /// No description provided for @intervalDays.
  ///
  /// In en, this message translates to:
  /// **'Interval in days'**
  String get intervalDays;

  /// No description provided for @selectWeekdays.
  ///
  /// In en, this message translates to:
  /// **'Select weekdays'**
  String get selectWeekdays;

  /// No description provided for @startDate.
  ///
  /// In en, this message translates to:
  /// **'Start date'**
  String get startDate;

  /// No description provided for @endDate.
  ///
  /// In en, this message translates to:
  /// **'End date'**
  String get endDate;

  /// No description provided for @courseLength.
  ///
  /// In en, this message translates to:
  /// **'Course length in days'**
  String get courseLength;

  /// No description provided for @unitsPerDose.
  ///
  /// In en, this message translates to:
  /// **'Units per dose'**
  String get unitsPerDose;

  /// No description provided for @refillThresholdDays.
  ///
  /// In en, this message translates to:
  /// **'Low stock threshold (days)'**
  String get refillThresholdDays;

  /// No description provided for @scheduleDateHelp.
  ///
  /// In en, this message translates to:
  /// **'Reminders start on the start date. End date is optional; leave it unset for ongoing reminders.'**
  String get scheduleDateHelp;

  /// No description provided for @unitsPerDoseHelp.
  ///
  /// In en, this message translates to:
  /// **'How many stock units are used each time you take this medicine (for example, tablets per dose).'**
  String get unitsPerDoseHelp;

  /// No description provided for @refillThresholdDaysHelp.
  ///
  /// In en, this message translates to:
  /// **'Show a low-stock warning when the estimated supply reaches this many days.'**
  String get refillThresholdDaysHelp;

  /// No description provided for @mondayShort.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get mondayShort;

  /// No description provided for @tuesdayShort.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tuesdayShort;

  /// No description provided for @wednesdayShort.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wednesdayShort;

  /// No description provided for @thursdayShort.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thursdayShort;

  /// No description provided for @fridayShort.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get fridayShort;

  /// No description provided for @saturdayShort.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get saturdayShort;

  /// No description provided for @sundayShort.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sundayShort;

  /// No description provided for @scheduleInvalidDateRange.
  ///
  /// In en, this message translates to:
  /// **'End date must be on or after the start date.'**
  String get scheduleInvalidDateRange;

  /// No description provided for @scheduleSelectWeekdayError.
  ///
  /// In en, this message translates to:
  /// **'Select at least one weekday.'**
  String get scheduleSelectWeekdayError;

  /// No description provided for @scheduleIntervalError.
  ///
  /// In en, this message translates to:
  /// **'Interval must be at least 2 days.'**
  String get scheduleIntervalError;

  /// No description provided for @refillStock.
  ///
  /// In en, this message translates to:
  /// **'Refill / add stock'**
  String get refillStock;

  /// No description provided for @refillAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount to add'**
  String get refillAmount;

  /// No description provided for @refill.
  ///
  /// In en, this message translates to:
  /// **'Add stock'**
  String get refill;

  /// No description provided for @lowStock.
  ///
  /// In en, this message translates to:
  /// **'Low stock'**
  String get lowStock;

  /// No description provided for @markTaken.
  ///
  /// In en, this message translates to:
  /// **'Mark taken'**
  String get markTaken;

  /// No description provided for @markSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skip dose'**
  String get markSkipped;

  /// No description provided for @markMissed.
  ///
  /// In en, this message translates to:
  /// **'Mark missed'**
  String get markMissed;

  /// No description provided for @skipReason.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get skipReason;

  /// No description provided for @reasonSideEffects.
  ///
  /// In en, this message translates to:
  /// **'Side effects'**
  String get reasonSideEffects;

  /// No description provided for @reasonRanOut.
  ///
  /// In en, this message translates to:
  /// **'Ran out'**
  String get reasonRanOut;

  /// No description provided for @reasonDoctorAdvised.
  ///
  /// In en, this message translates to:
  /// **'Doctor advised'**
  String get reasonDoctorAdvised;

  /// No description provided for @statusAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get statusAll;

  /// No description provided for @statusMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed'**
  String get statusMissed;

  /// No description provided for @statusSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get statusSkipped;

  /// No description provided for @statusTaken.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get statusTaken;

  /// No description provided for @markTakenConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Mark this dose as taken?'**
  String get markTakenConfirmation;

  /// No description provided for @doseActions.
  ///
  /// In en, this message translates to:
  /// **'Dose actions'**
  String get doseActions;

  /// No description provided for @noReason.
  ///
  /// In en, this message translates to:
  /// **'No reason'**
  String get noReason;

  /// No description provided for @noMatchingDoseHistory.
  ///
  /// In en, this message translates to:
  /// **'No doses match this filter.'**
  String get noMatchingDoseHistory;

  /// No description provided for @statistics.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// No description provided for @lastSevenDays.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get lastSevenDays;

  /// No description provided for @lastThirtyDays.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get lastThirtyDays;

  /// No description provided for @adherence.
  ///
  /// In en, this message translates to:
  /// **'Adherence'**
  String get adherence;

  /// No description provided for @currentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current streak'**
  String get currentStreak;

  /// No description provided for @bestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best streak'**
  String get bestStreak;

  /// No description provided for @dailyAdherence.
  ///
  /// In en, this message translates to:
  /// **'Daily adherence'**
  String get dailyAdherence;

  /// No description provided for @adherenceFormula.
  ///
  /// In en, this message translates to:
  /// **'Adherence = taken ÷ (taken + missed). Skipped doses are excluded.'**
  String get adherenceFormula;

  /// No description provided for @perMedicine.
  ///
  /// In en, this message translates to:
  /// **'Per medicine'**
  String get perMedicine;

  /// No description provided for @perWeekday.
  ///
  /// In en, this message translates to:
  /// **'Per weekday'**
  String get perWeekday;

  /// No description provided for @statsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add a medicine and record doses to see statistics.'**
  String get statsEmpty;

  /// No description provided for @monday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get monday;

  /// No description provided for @tuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get tuesday;

  /// No description provided for @wednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get wednesday;

  /// No description provided for @thursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get thursday;

  /// No description provided for @friday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get friday;

  /// No description provided for @saturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get saturday;

  /// No description provided for @sunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get sunday;

  /// No description provided for @syncing.
  ///
  /// In en, this message translates to:
  /// **'Syncing changes'**
  String get syncing;

  /// No description provided for @synced.
  ///
  /// In en, this message translates to:
  /// **'Changes synced'**
  String get synced;

  /// No description provided for @notesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get notesOptional;

  /// No description provided for @addTime.
  ///
  /// In en, this message translates to:
  /// **'Add time'**
  String get addTime;

  /// No description provided for @saveMedicine.
  ///
  /// In en, this message translates to:
  /// **'Save medicine'**
  String get saveMedicine;

  /// No description provided for @updateMedicine.
  ///
  /// In en, this message translates to:
  /// **'Update medicine'**
  String get updateMedicine;

  /// No description provided for @enterMedicineNameError.
  ///
  /// In en, this message translates to:
  /// **'Enter a medicine name.'**
  String get enterMedicineNameError;

  /// No description provided for @medicineDetails.
  ///
  /// In en, this message translates to:
  /// **'Medicine details'**
  String get medicineDetails;

  /// No description provided for @reminderTimes.
  ///
  /// In en, this message translates to:
  /// **'Reminder times'**
  String get reminderTimes;

  /// No description provided for @stockRemaining.
  ///
  /// In en, this message translates to:
  /// **'remaining'**
  String get stockRemaining;

  /// No description provided for @none.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get none;

  /// No description provided for @deleteMedicineQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete medicine?'**
  String get deleteMedicineQuestion;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteMedicine.
  ///
  /// In en, this message translates to:
  /// **'Delete medicine'**
  String get deleteMedicine;

  /// No description provided for @medicineDeleteConfirmationTail.
  ///
  /// In en, this message translates to:
  /// **'and all its reminders will be removed.'**
  String get medicineDeleteConfirmationTail;

  /// No description provided for @darkAppearance.
  ///
  /// In en, this message translates to:
  /// **'Dark appearance'**
  String get darkAppearance;

  /// No description provided for @lightAppearance.
  ///
  /// In en, this message translates to:
  /// **'Light appearance'**
  String get lightAppearance;

  /// No description provided for @tone.
  ///
  /// In en, this message translates to:
  /// **'Tone'**
  String get tone;

  /// No description provided for @loudBeep.
  ///
  /// In en, this message translates to:
  /// **'Loud beep'**
  String get loudBeep;

  /// No description provided for @classicAlarm.
  ///
  /// In en, this message translates to:
  /// **'Classic alarm'**
  String get classicAlarm;

  /// No description provided for @gentleChime.
  ///
  /// In en, this message translates to:
  /// **'Gentle chime'**
  String get gentleChime;

  /// No description provided for @volume.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get volume;

  /// No description provided for @fadeIn.
  ///
  /// In en, this message translates to:
  /// **'Fade-in'**
  String get fadeIn;

  /// No description provided for @fadeInDescription.
  ///
  /// In en, this message translates to:
  /// **'Increase volume over 3 seconds'**
  String get fadeInDescription;

  /// No description provided for @vibration.
  ///
  /// In en, this message translates to:
  /// **'Vibration'**
  String get vibration;

  /// No description provided for @alarmTestScheduled.
  ///
  /// In en, this message translates to:
  /// **'Alarm test scheduled for 1 second.'**
  String get alarmTestScheduled;

  /// No description provided for @alarmPermissionNeeded.
  ///
  /// In en, this message translates to:
  /// **'Alarm permission needed'**
  String get alarmPermissionNeeded;

  /// No description provided for @batteryHelp.
  ///
  /// In en, this message translates to:
  /// **'Keep reminders reliable'**
  String get batteryHelp;

  /// No description provided for @batteryHelpIntro.
  ///
  /// In en, this message translates to:
  /// **'Some phones limit background apps to save battery. If reminders are delayed, adjust MediReminder battery settings.'**
  String get batteryHelpIntro;

  /// No description provided for @batteryHelpStepOne.
  ///
  /// In en, this message translates to:
  /// **'Open Settings, then Apps, then MediReminder, then Battery.'**
  String get batteryHelpStepOne;

  /// No description provided for @batteryHelpStepTwo.
  ///
  /// In en, this message translates to:
  /// **'Allow background activity or choose Unrestricted. Wording varies by phone.'**
  String get batteryHelpStepTwo;

  /// No description provided for @batteryHelpStepThree.
  ///
  /// In en, this message translates to:
  /// **'If available, turn off battery optimization for MediReminder. No special battery permission is needed.'**
  String get batteryHelpStepThree;

  /// No description provided for @alarmPermissionDescription.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications and exact alarms for dose reminders.'**
  String get alarmPermissionDescription;

  /// No description provided for @alarmSetupIssue.
  ///
  /// In en, this message translates to:
  /// **'Alarm setup issue'**
  String get alarmSetupIssue;

  /// No description provided for @enable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get enable;

  /// No description provided for @medicineAlarmsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Medicine alarms are enabled.'**
  String get medicineAlarmsEnabled;

  /// No description provided for @alarmPermissionsNotGranted.
  ///
  /// In en, this message translates to:
  /// **'Alarm permissions were not granted.'**
  String get alarmPermissionsNotGranted;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @replayIntro.
  ///
  /// In en, this message translates to:
  /// **'Replay intro'**
  String get replayIntro;

  /// No description provided for @taken.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get taken;

  /// No description provided for @tablet.
  ///
  /// In en, this message translates to:
  /// **'Tablet'**
  String get tablet;

  /// No description provided for @capsule.
  ///
  /// In en, this message translates to:
  /// **'Capsule'**
  String get capsule;

  /// No description provided for @syrup.
  ///
  /// In en, this message translates to:
  /// **'Syrup'**
  String get syrup;

  /// No description provided for @injection.
  ///
  /// In en, this message translates to:
  /// **'Injection'**
  String get injection;

  /// No description provided for @onceDaily.
  ///
  /// In en, this message translates to:
  /// **'Once daily'**
  String get onceDaily;

  /// No description provided for @twiceDaily.
  ///
  /// In en, this message translates to:
  /// **'Twice daily'**
  String get twiceDaily;

  /// No description provided for @threeTimesDaily.
  ///
  /// In en, this message translates to:
  /// **'Three times daily'**
  String get threeTimesDaily;

  /// No description provided for @morning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get morning;

  /// No description provided for @night.
  ///
  /// In en, this message translates to:
  /// **'Night'**
  String get night;

  /// No description provided for @asPrescribed.
  ///
  /// In en, this message translates to:
  /// **'As prescribed'**
  String get asPrescribed;

  /// No description provided for @alarmPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow notifications and exact alarms to schedule medicine alarms.'**
  String get alarmPermissionDenied;

  /// No description provided for @signInToManageMedicines.
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage medicines.'**
  String get signInToManageMedicines;

  /// No description provided for @signInAgainForHistory.
  ///
  /// In en, this message translates to:
  /// **'Sign in again to save this dose to history.'**
  String get signInAgainForHistory;

  /// No description provided for @invalidMedicineRecord.
  ///
  /// In en, this message translates to:
  /// **'Medicine record is missing required fields.'**
  String get invalidMedicineRecord;

  /// No description provided for @authInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Email or password is incorrect.'**
  String get authInvalidCredentials;

  /// No description provided for @authEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'An account already exists for this email.'**
  String get authEmailInUse;

  /// No description provided for @authWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'Choose a stronger password (at least 6 characters).'**
  String get authWeakPassword;

  /// No description provided for @networkError.
  ///
  /// In en, this message translates to:
  /// **'Network error. Check your internet connection.'**
  String get networkError;

  /// No description provided for @googleSignInCancelled.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in was cancelled.'**
  String get googleSignInCancelled;

  /// No description provided for @signInUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This sign-in option is not currently available.'**
  String get signInUnavailable;

  /// No description provided for @firebaseNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'This feature is available after Firebase is configured.'**
  String get firebaseNotConfigured;

  /// No description provided for @authenticationFailed.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed. Please try again.'**
  String get authenticationFailed;

  /// No description provided for @medicinesRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{0 left} one{# left} other{# left}}'**
  String medicinesRemaining(int count);

  /// No description provided for @stockCount.
  ///
  /// In en, this message translates to:
  /// **'{count} remaining'**
  String stockCount(int count);

  /// No description provided for @scheduleEveryDays.
  ///
  /// In en, this message translates to:
  /// **'Every {days} days'**
  String scheduleEveryDays(int days);

  /// No description provided for @courseDaysSummary.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{0-day course} one{#-day course} other{#-day course}}'**
  String courseDaysSummary(int days);

  /// No description provided for @unitsAdded.
  ///
  /// In en, this message translates to:
  /// **'{units, plural, =0{0 units added} one{# unit added} other{# units added}}'**
  String unitsAdded(int units);

  /// No description provided for @streakDays.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{0 days} one{# day} other{# days}}'**
  String streakDays(int days);

  /// No description provided for @volumePercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}%'**
  String volumePercent(int percent);

  /// No description provided for @saveMedicineFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save medicine: {error}'**
  String saveMedicineFailed(String error);

  /// No description provided for @saveMedicineAlarmFailed.
  ///
  /// In en, this message translates to:
  /// **'Medicine saved, but its alarm could not be scheduled: {error}'**
  String saveMedicineAlarmFailed(String error);

  /// No description provided for @updateMedicineAlarmFailed.
  ///
  /// In en, this message translates to:
  /// **'Medicine updated, but its alarm could not be scheduled: {error}'**
  String updateMedicineAlarmFailed(String error);

  /// No description provided for @deleteMedicineAlarmFailed.
  ///
  /// In en, this message translates to:
  /// **'Medicine deleted, but other medicine alarms could not be refreshed: {error}'**
  String deleteMedicineAlarmFailed(String error);

  /// No description provided for @restoreAlarmsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not restore medicine alarms: {error}'**
  String restoreAlarmsFailed(String error);

  /// No description provided for @refreshAlarmsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not refresh medicine alarms: {error}'**
  String refreshAlarmsFailed(String error);

  /// No description provided for @scheduleAlarmsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not schedule medicine alarms: {error}'**
  String scheduleAlarmsFailed(String error);

  /// No description provided for @saveDoseFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the dose to history: {error}'**
  String saveDoseFailed(String error);

  /// No description provided for @authRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not complete the request. {error}'**
  String authRequestFailed(String error);

  /// No description provided for @googleSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed. {error}'**
  String googleSignInFailed(String error);

  /// No description provided for @saveThemeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save theme: {error}'**
  String saveThemeFailed(String error);

  /// No description provided for @playAlarmTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not play alarm test: {error}'**
  String playAlarmTestFailed(String error);

  /// No description provided for @enableAlarmsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not enable alarms: {error}'**
  String enableAlarmsFailed(String error);

  /// No description provided for @deleteMedicineConfirmation.
  ///
  /// In en, this message translates to:
  /// **'{name} and all its reminders will be removed.'**
  String deleteMedicineConfirmation(String name);

  /// No description provided for @systemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get systemDefault;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageUrdu.
  ///
  /// In en, this message translates to:
  /// **'اردو'**
  String get languageUrdu;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageHindi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get languageHindi;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;

  /// No description provided for @languageFrench.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get languageFrench;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @alarmTestTitle.
  ///
  /// In en, this message translates to:
  /// **'MediReminder alarm test'**
  String get alarmTestTitle;

  /// No description provided for @alarmTestBody.
  ///
  /// In en, this message translates to:
  /// **'This is your configured alarm sound.'**
  String get alarmTestBody;

  /// No description provided for @alarmTimeForMedicine.
  ///
  /// In en, this message translates to:
  /// **'Time for {name}'**
  String alarmTimeForMedicine(String name);

  /// No description provided for @alarmDoseBody.
  ///
  /// In en, this message translates to:
  /// **'{dosage}{notes}'**
  String alarmDoseBody(String dosage, String notes);

  /// No description provided for @alarmStop.
  ///
  /// In en, this message translates to:
  /// **'Taken'**
  String get alarmStop;

  /// No description provided for @alarmSnooze.
  ///
  /// In en, this message translates to:
  /// **'Snooze 10 min'**
  String get alarmSnooze;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @localOnly.
  ///
  /// In en, this message translates to:
  /// **'Local only'**
  String get localOnly;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'en',
    'es',
    'fr',
    'hi',
    'ur',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
