// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'मेडीरिमाइंडर';

  @override
  String get profile => 'प्रोफाइल';

  @override
  String get addMedicine => 'दवा डालें';

  @override
  String get editMedicine => 'औषधि संपादित करें';

  @override
  String get medicineName => 'दवा का नाम';

  @override
  String get darkMode => 'डार्क मोड';

  @override
  String get alarmSound => 'अलार्म ध्वनि';

  @override
  String get testAlarm => 'परीक्षण अलार्म';

  @override
  String get welcomeBack => 'पुनः स्वागत है';

  @override
  String get welcomeSubtitle => 'वहीं से शुरू करें जहां आपने छोड़ा था';

  @override
  String get createSomethingNew => 'कुछ नया बनाएँ';

  @override
  String get resetPassword => 'पासवर्ड रीसेट करें';

  @override
  String get fullName => 'पूरा नाम';

  @override
  String get email => 'ईमेल';

  @override
  String get password => 'पासवर्ड';

  @override
  String get confirmPassword => 'पासवर्ड की पुष्टि करें';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get logIn => 'लॉग इन करें';

  @override
  String get createAccount => 'खाता बनाएं';

  @override
  String get sendResetLink => 'रीसेट लिंक भेजें';

  @override
  String get orContinueWith => 'या जारी रखें';

  @override
  String get newHereSignUp => 'अब यहां? साइन अप करें';

  @override
  String get alreadyHaveAccountLogIn =>
      'क्या आपके पास पहले से एक खाता मौजूद है? लॉग इन करें';

  @override
  String get continueWithGoogle => 'Google के साथ जारी रखें';

  @override
  String get forgotPasswordSuccess => 'रीसेट लिंक के लिए अपना ईमेल जांचें।';

  @override
  String get resend => 'पुन: भेजें';

  @override
  String get backToLogin => 'लॉगिन पर वापस जाएं';

  @override
  String get passwordShow => 'पासवर्ड दिखाए';

  @override
  String get passwordHide => 'पासवर्ड छिपाएं';

  @override
  String get google => 'गूगल';

  @override
  String get resetLinkSent => 'पासवर्ड रीसेट लिंक भेजा गया.';

  @override
  String get invalidEmail => 'एक मान्य ईमेल पता दर्ज करें।';

  @override
  String get nameRequired => 'अपना नाम दर्ज करें।';

  @override
  String get passwordTooShort => 'पासवर्ड कम से कम 6 अंकों का होना चाहिए।';

  @override
  String get passwordsDoNotMatch => 'सांकेतिक शब्द मेल नहीं खाते।';

  @override
  String get signInSubtitle =>
      'अपनी दवाओं और अनुस्मारक को प्रबंधित करने के लिए साइन इन करें।';

  @override
  String get resetEmailPrompt =>
      'पासवर्ड रीसेट लिंक प्राप्त करने के लिए अपना ईमेल दर्ज करें।';

  @override
  String get demoModeMessage =>
      'डेमो मोड: फायरबेस कॉन्फ़िगरेशन अभी तक नहीं जोड़ा गया है।';

  @override
  String get skip => 'छोडना';

  @override
  String get next => 'अगला';

  @override
  String get getStarted => 'आरंभ करें';

  @override
  String get onboardingReminderTitle => 'स्मार्ट दवा अनुस्मारक';

  @override
  String get onboardingReminderBody =>
      'अपनी दवा का शेड्यूल एक बार निर्धारित करें और हर दिन समय पर सूचित करें।';

  @override
  String get onboardingTrackingTitle => 'प्रत्येक खुराक का ध्यान रखें';

  @override
  String get onboardingTrackingBody =>
      'देखें कि आपने क्या लिया है और अपने उपचार के अनुरूप बने रहें।';

  @override
  String get onboardingSafeTitle => 'आपका स्वास्थ्य, व्यवस्थित';

  @override
  String get onboardingSafeBody =>
      'अपनी दवाएँ और अनुस्मारक एक ही सरल स्थान पर प्रबंधित करें।';

  @override
  String get noAccount => 'कोई खाता नहीं है? खाता बनाएं';

  @override
  String get requestFailed => 'अनुरोध पूरा नहीं किया जा सका.';

  @override
  String get googleFailed => 'Google साइन-इन विफल रहा.';

  @override
  String get setupTitle => 'मेडीरिमाइंडर सेटअप';

  @override
  String get firebaseSetupTitle =>
      'वास्तविक Chrome ऐप का उपयोग करने के लिए Firebase कनेक्ट करें';

  @override
  String get firebaseSetupInstructions =>
      'एक फ़ायरबेस वेब ऐप जोड़ें और उसके वेब कॉन्फ़िगरेशन को एसेट/फ़ायरबेस/फ़ायरबेस_वेब_कॉन्फिग.जेसन में रखें। फिर क्रोम को पुनः आरंभ करें।';

  @override
  String get home => 'घर';

  @override
  String get medicines => 'औषधियाँ';

  @override
  String get history => 'इतिहास';

  @override
  String get myMedicines => 'मेरी दवाइयाँ';

  @override
  String get searchMedicine => 'दवा खोजें...';

  @override
  String get dailyReminders => 'दैनिक अनुस्मारक';

  @override
  String get nextDose => 'अगली खुराक';

  @override
  String get noUpcomingDose => 'कोई आगामी खुराक नहीं';

  @override
  String get yourSchedule => 'आपका शेड्यूल';

  @override
  String get upcomingReminders => 'आगामी अनुस्मारक';

  @override
  String get noMedicinesAdded => 'अभी तक कोई दवा नहीं जोड़ी गई';

  @override
  String get noUpcomingReminders => 'कोई आगामी अनुस्मारक नहीं';

  @override
  String get addMedicineReminderHint =>
      'एक दवा जोड़ें और उसे यहां देखने के लिए उसका अनुस्मारक समय निर्धारित करें।';

  @override
  String get today => 'आज';

  @override
  String get tomorrow => 'कल';

  @override
  String get yesterday => 'कल';

  @override
  String get goodMorning => 'सुप्रभात';

  @override
  String get goodAfternoon => 'शुभ दोपहर';

  @override
  String get goodEvening => 'शुभ संध्या';

  @override
  String get goodNight => 'शुभ रात्रि';

  @override
  String get dashboardSubtitle => 'यहां आज के लिए आपकी दवा योजना है।';

  @override
  String get noDoseHistory => 'अभी तक कोई खुराक इतिहास नहीं है';

  @override
  String get doseHistoryHint =>
      'जब आप खुराक लेते हैं, तो इसके अलार्म पर टेकन पर टैप करें और यह यहां सेव हो जाएगा।';

  @override
  String get type => 'प्रकार';

  @override
  String get dosage => 'खुराक';

  @override
  String get stock => 'भण्डार';

  @override
  String get notes => 'टिप्पणियाँ';

  @override
  String get frequency => 'आवृत्ति';

  @override
  String get schedule => 'अनुसूची';

  @override
  String get daily => 'हर दिन';

  @override
  String get everyNDays => 'हर एन दिन';

  @override
  String get selectedWeekdays => 'चयनित कार्यदिवस';

  @override
  String get fixedCourse => 'निश्चित पाठ्यक्रम';

  @override
  String get intervalDays => 'दिनों में अंतराल';

  @override
  String get selectWeekdays => 'कार्यदिवस चुनें';

  @override
  String get startDate => 'आरंभ तिथि';

  @override
  String get endDate => 'समाप्ति तिथि';

  @override
  String get courseLength => 'पाठ्यक्रम की लंबाई दिनों में';

  @override
  String get unitsPerDose => 'प्रति खुराक इकाइयाँ';

  @override
  String get refillThresholdDays => 'कम स्टॉक सीमा (दिन)';

  @override
  String get scheduleDateHelp =>
      'रिमाइंडर शुरू होने की तारीख से शुरू होंगे। समाप्ति की तारीख वैकल्पिक है; लगातार रिमाइंडर के लिए इसे खाली छोड़ें।';

  @override
  String get unitsPerDoseHelp =>
      'हर खुराक में दवा की कितनी इकाइयाँ उपयोग होती हैं, जैसे एक खुराक में गोलियों की संख्या।';

  @override
  String get refillThresholdDaysHelp =>
      'अनुमानित स्टॉक में इतने दिनों की दवा बचने पर कम स्टॉक की चेतावनी दिखाएँ।';

  @override
  String get mondayShort => 'सोम';

  @override
  String get tuesdayShort => 'मंगल';

  @override
  String get wednesdayShort => 'बुध';

  @override
  String get thursdayShort => 'गुरु';

  @override
  String get fridayShort => 'शुक्र';

  @override
  String get saturdayShort => 'शनि';

  @override
  String get sundayShort => 'रवि';

  @override
  String get scheduleInvalidDateRange =>
      'समाप्ति तिथि आरंभ तिथि पर या उसके बाद की होनी चाहिए.';

  @override
  String get scheduleSelectWeekdayError => 'कम से कम एक कार्यदिवस चुनें.';

  @override
  String get scheduleIntervalError => 'अंतराल कम से कम 2 दिन का होना चाहिए.';

  @override
  String get refillStock => 'फिर से भरना/स्टॉक जोड़ना';

  @override
  String get refillAmount => 'जोड़ने हेतु राशि';

  @override
  String get refill => 'स्टॉक जोड़ें';

  @override
  String get lowStock => 'कम स्टॉक';

  @override
  String get markTaken => 'मार्क लिया गया';

  @override
  String get markSkipped => 'खुराक छोड़ें';

  @override
  String get markMissed => 'मार्क चूक गए';

  @override
  String get skipReason => 'कारण (वैकल्पिक)';

  @override
  String get reasonSideEffects => 'दुष्प्रभाव';

  @override
  String get reasonRanOut => 'भाग गया';

  @override
  String get reasonDoctorAdvised => 'डॉक्टर ने सलाह दी';

  @override
  String get statusAll => 'सब';

  @override
  String get statusMissed => 'छूट गया';

  @override
  String get statusSkipped => 'छोड़ दिया गया';

  @override
  String get statusTaken => 'लिया गया';

  @override
  String get markTakenConfirmation =>
      'इस खुराक को लिया गया के रूप में चिह्नित करें?';

  @override
  String get doseActions => 'खुराक क्रियाएँ';

  @override
  String get noReason => 'कोई कारण नहीं';

  @override
  String get noMatchingDoseHistory =>
      'कोई भी खुराक इस फ़िल्टर से मेल नहीं खाती।';

  @override
  String get statistics => 'सांख्यिकी';

  @override
  String get lastSevenDays => '7 दिन';

  @override
  String get lastThirtyDays => '30 दिन';

  @override
  String get adherence => 'पालन';

  @override
  String get currentStreak => 'वर्तमान धारा';

  @override
  String get bestStreak => 'सर्वोत्तम स्ट्रीक';

  @override
  String get dailyAdherence => 'दैनिक पालन';

  @override
  String get adherenceFormula =>
      'पालन = लिया हुआ ÷ (लिया गया + छूटा हुआ)। छूटी हुई खुराकों को बाहर रखा गया है।';

  @override
  String get perMedicine => 'प्रति दवा';

  @override
  String get perWeekday => 'प्रति कार्यदिवस';

  @override
  String get statsEmpty =>
      'आंकड़े देखने के लिए एक दवा जोड़ें और खुराक रिकॉर्ड करें।';

  @override
  String get monday => 'सोमवार';

  @override
  String get tuesday => 'मंगलवार';

  @override
  String get wednesday => 'बुधवार';

  @override
  String get thursday => 'गुरुवार';

  @override
  String get friday => 'शुक्रवार';

  @override
  String get saturday => 'शनिवार';

  @override
  String get sunday => 'रविवार';

  @override
  String get syncing => 'परिवर्तन समन्वयित हो रहे हैं';

  @override
  String get synced => 'परिवर्तन समन्वयित हुए';

  @override
  String get notesOptional => 'नोट्स (वैकल्पिक)';

  @override
  String get addTime => 'समय जोड़ें';

  @override
  String get saveMedicine => 'दवा बचाओ';

  @override
  String get updateMedicine => 'दवा अद्यतन करें';

  @override
  String get enterMedicineNameError => 'दवा का नाम दर्ज करें.';

  @override
  String get medicineDetails => 'औषधि विवरण';

  @override
  String get reminderTimes => 'अनुस्मारक समय';

  @override
  String get stockRemaining => 'शेष';

  @override
  String get none => 'कोई नहीं';

  @override
  String get deleteMedicineQuestion => 'दवा हटाएं?';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get delete => 'हटाएँ';

  @override
  String get deleteMedicine => 'औषधि हटाएँ';

  @override
  String get medicineDeleteConfirmationTail =>
      'और इसके सभी अनुस्मारक हटा दिए जाएंगे.';

  @override
  String get darkAppearance => 'गहरा रूप';

  @override
  String get lightAppearance => 'हल्की उपस्थिति';

  @override
  String get tone => 'सुर';

  @override
  String get loudBeep => 'जोर से बीप';

  @override
  String get classicAlarm => 'क्लासिक अलार्म';

  @override
  String get gentleChime => 'सौम्य झंकार';

  @override
  String get volume => 'आयतन';

  @override
  String get fadeIn => 'फ़ेड-इन';

  @override
  String get fadeInDescription => 'वॉल्यूम को 3 सेकंड से अधिक बढ़ाएँ';

  @override
  String get vibration => 'कंपन';

  @override
  String get alarmTestScheduled =>
      'अलार्म परीक्षण 1 सेकंड के लिए निर्धारित है।';

  @override
  String get alarmPermissionNeeded => 'अलार्म अनुमति की आवश्यकता है';

  @override
  String get batteryHelp => 'रिमाइंडर भरोसेमंद रखें';

  @override
  String get batteryHelpIntro =>
      'बैटरी बचाने के लिए कुछ फ़ोन बैकग्राउंड ऐप्स को सीमित करते हैं। रिमाइंडर देर से आएँ तो MediReminder की बैटरी सेटिंग बदलें।';

  @override
  String get batteryHelpStepOne =>
      'सेटिंग्स खोलें, फिर ऐप्स, MediReminder और बैटरी चुनें।';

  @override
  String get batteryHelpStepTwo =>
      'बैकग्राउंड गतिविधि की अनुमति दें या अनियंत्रित चुनें। विकल्प का नाम फ़ोन के अनुसार बदल सकता है।';

  @override
  String get batteryHelpStepThree =>
      'यदि विकल्प हो, तो MediReminder के लिए बैटरी ऑप्टिमाइज़ेशन बंद करें। किसी विशेष बैटरी अनुमति की ज़रूरत नहीं है।';

  @override
  String get alarmPermissionDescription =>
      'खुराक अनुस्मारक के लिए सूचनाओं और सटीक अलार्म की अनुमति दें।';

  @override
  String get alarmSetupIssue => 'अलार्म सेटअप समस्या';

  @override
  String get enable => 'सक्षम करें';

  @override
  String get medicineAlarmsEnabled => 'दवा अलार्म सक्षम हैं.';

  @override
  String get alarmPermissionsNotGranted => 'अलार्म अनुमतियाँ नहीं दी गईं.';

  @override
  String get signOut => 'साइन आउट करें';

  @override
  String get replayIntro => 'परिचय फिर से चलाएँ';

  @override
  String get taken => 'लिया गया';

  @override
  String get tablet => 'गोली';

  @override
  String get capsule => 'कैप्सूल';

  @override
  String get syrup => 'सिरप';

  @override
  String get injection => 'इंजेक्शन';

  @override
  String get onceDaily => 'प्रतिदिन एक बार';

  @override
  String get twiceDaily => 'प्रतिदिन दो बार';

  @override
  String get threeTimesDaily => 'प्रतिदिन तीन बार';

  @override
  String get morning => 'सुबह';

  @override
  String get night => 'रात';

  @override
  String get asPrescribed => 'जैसा कि निर्धारित है';

  @override
  String get alarmPermissionDenied =>
      'दवा अलार्म शेड्यूल करने के लिए सूचनाओं और सटीक अलार्म की अनुमति दें।';

  @override
  String get signInToManageMedicines =>
      'दवाओं का प्रबंधन करने के लिए साइन इन करें.';

  @override
  String get signInAgainForHistory =>
      'इस खुराक को इतिहास में सहेजने के लिए फिर से साइन इन करें।';

  @override
  String get invalidMedicineRecord => 'दवा रिकार्ड में आवश्यक फ़ील्ड गायब हैं।';

  @override
  String get authInvalidCredentials => 'ईमेल या पासवर्ड गलत है।';

  @override
  String get authEmailInUse => 'इस ईमेल के लिए एक खाता पहले से मौजूद है.';

  @override
  String get authWeakPassword => 'एक मजबूत पासवर्ड चुनें (कम से कम 6 अक्षर)।';

  @override
  String get networkError => 'नेटवर्क त्रुटि। अपना इंटरनेट कनेक्शन जांचें.';

  @override
  String get googleSignInCancelled => 'Google साइन-इन रद्द कर दिया गया.';

  @override
  String get signInUnavailable =>
      'यह साइन-इन विकल्प वर्तमान में उपलब्ध नहीं है.';

  @override
  String get firebaseNotConfigured =>
      'यह सुविधा फायरबेस कॉन्फ़िगर होने के बाद उपलब्ध है।';

  @override
  String get authenticationFailed =>
      'प्रमाणीकरण विफल होना। कृपया पुन: प्रयास करें।';

  @override
  String medicinesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# ???',
      one: '# ???',
      zero: '??? ???? ???',
    );
    return '$_temp0';
  }

  @override
  String stockCount(int count) {
    return '$count शेष';
  }

  @override
  String scheduleEveryDays(int days) {
    return 'प्रत्येक $days दिन';
  }

  @override
  String courseDaysSummary(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '# ??? ?? ?????',
      one: '# ??? ?? ?????',
      zero: '0 ??? ?? ?????',
    );
    return '$_temp0';
  }

  @override
  String unitsAdded(int units) {
    String _temp0 = intl.Intl.pluralLogic(
      units,
      locale: localeName,
      other: '# ??????? ????? ???',
      one: '# ???? ????? ??',
      zero: '0 ??????? ????? ???',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '# ???',
      one: '# ???',
      zero: '0 ???',
    );
    return '$_temp0';
  }

  @override
  String volumePercent(int percent) {
    return '$percent%';
  }

  @override
  String saveMedicineFailed(String error) {
    return 'दवा नहीं बचाई जा सकी: $error';
  }

  @override
  String saveMedicineAlarmFailed(String error) {
    return 'दवा बच गई, लेकिन उसका अलार्म शेड्यूल नहीं किया जा सका: $error';
  }

  @override
  String updateMedicineAlarmFailed(String error) {
    return 'दवा अपडेट की गई, लेकिन इसका अलार्म शेड्यूल नहीं किया जा सका: $error';
  }

  @override
  String deleteMedicineAlarmFailed(String error) {
    return 'दवा हटा दी गई, लेकिन अन्य दवा अलार्म ताज़ा नहीं किए जा सके: $error';
  }

  @override
  String restoreAlarmsFailed(String error) {
    return 'दवा अलार्म बहाल नहीं किया जा सका: $error';
  }

  @override
  String refreshAlarmsFailed(String error) {
    return 'दवा अलार्म ताज़ा नहीं किया जा सका: $error';
  }

  @override
  String scheduleAlarmsFailed(String error) {
    return 'दवा अलार्म शेड्यूल नहीं किया जा सका: $error';
  }

  @override
  String saveDoseFailed(String error) {
    return 'खुराक को इतिहास में सहेजा नहीं जा सका: $error';
  }

  @override
  String authRequestFailed(String error) {
    return 'अनुरोध पूरा नहीं किया जा सका. $error';
  }

  @override
  String googleSignInFailed(String error) {
    return 'Google साइन-इन विफल रहा. $error';
  }

  @override
  String saveThemeFailed(String error) {
    return 'थीम सहेजा नहीं जा सका: $error';
  }

  @override
  String playAlarmTestFailed(String error) {
    return 'अलार्म परीक्षण नहीं चलाया जा सका: $error';
  }

  @override
  String enableAlarmsFailed(String error) {
    return 'अलार्म सक्षम नहीं किया जा सका: $error';
  }

  @override
  String deleteMedicineConfirmation(String name) {
    return '$name और इसके सभी अनुस्मारक हटा दिए जाएंगे।';
  }

  @override
  String get systemDefault => 'प्रणालीगत चूक';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageUrdu => 'उर्दू';

  @override
  String get languageArabic => 'अरबी';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageFrench => 'Français';

  @override
  String get language => 'भाषा';

  @override
  String get alarmTestTitle => 'मेडीरिमाइंडर अलार्म परीक्षण';

  @override
  String get alarmTestBody => 'यह आपकी कॉन्फ़िगर की गई अलार्म ध्वनि है.';

  @override
  String alarmTimeForMedicine(String name) {
    return '$name के लिए समय';
  }

  @override
  String alarmDoseBody(String dosage, String notes) {
    return '$dosage$notes';
  }

  @override
  String get alarmStop => 'लिया गया';

  @override
  String get alarmSnooze => '10 मिनट के लिए स्नूज़ करें';

  @override
  String get offline => 'ऑफ़लाइन';

  @override
  String get localOnly => 'केवल स्थानीय';
}
