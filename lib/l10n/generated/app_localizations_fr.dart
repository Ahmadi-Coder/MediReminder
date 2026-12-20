// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'MédiRappel';

  @override
  String get profile => 'Profil';

  @override
  String get addMedicine => 'Ajouter un médicament';

  @override
  String get editMedicine => 'Modifier le médicament';

  @override
  String get medicineName => 'Nom du médicament';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get alarmSound => 'Son d\'alarme';

  @override
  String get testAlarm => 'Tester l\'alarme';

  @override
  String get welcomeBack => 'Bienvenue à nouveau';

  @override
  String get welcomeSubtitle => 'Reprenez là où vous vous étiez arrêté';

  @override
  String get createSomethingNew => 'Créer quelque chose de nouveau';

  @override
  String get resetPassword => 'Réinitialiser le mot de passe';

  @override
  String get fullName => 'Nom complet';

  @override
  String get email => 'Courriel';

  @override
  String get password => 'Mot de passe';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get logIn => 'Connectez-vous';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get sendResetLink => 'Envoyer le lien de réinitialisation';

  @override
  String get orContinueWith => 'ou continuez avec';

  @override
  String get newHereSignUp => 'Nouveau ici ? Inscrivez-vous';

  @override
  String get alreadyHaveAccountLogIn =>
      'Vous avez déjà un compte ? Connectez-vous';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get forgotPasswordSuccess =>
      'Vérifiez votre courrier électronique pour le lien de réinitialisation.';

  @override
  String get resend => 'Renvoyer';

  @override
  String get backToLogin => 'Retour pour me connecter';

  @override
  String get passwordShow => 'Afficher le mot de passe';

  @override
  String get passwordHide => 'Masquer le mot de passe';

  @override
  String get google => 'Google';

  @override
  String get resetLinkSent =>
      'Lien de réinitialisation du mot de passe envoyé.';

  @override
  String get invalidEmail => 'Entrez une adresse e-mail valide.';

  @override
  String get nameRequired => 'Entrez votre nom.';

  @override
  String get passwordTooShort =>
      'Le mot de passe doit comporter au moins 6 caractères.';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas.';

  @override
  String get signInSubtitle =>
      'Connectez-vous pour gérer vos médicaments et vos rappels.';

  @override
  String get resetEmailPrompt =>
      'Entrez votre e-mail pour recevoir un lien de réinitialisation du mot de passe.';

  @override
  String get demoModeMessage =>
      'Mode démo : la configuration Firebase n\'est pas encore ajoutée.';

  @override
  String get skip => 'Sauter';

  @override
  String get next => 'Suivant';

  @override
  String get getStarted => 'Commencez';

  @override
  String get onboardingReminderTitle => 'Rappels de médecine intelligente';

  @override
  String get onboardingReminderBody =>
      'Définissez votre programme de médicaments une fois et soyez averti à temps, chaque jour.';

  @override
  String get onboardingTrackingTitle => 'Gardez une trace de chaque dose';

  @override
  String get onboardingTrackingBody =>
      'Vérifiez ce que vous avez pris et restez cohérent avec votre traitement.';

  @override
  String get onboardingSafeTitle => 'Votre santé, organisée';

  @override
  String get onboardingSafeBody =>
      'Gérez vos médicaments et rappels en un seul endroit simple.';

  @override
  String get noAccount => 'Vous n\'avez pas de compte ? Créer un compte';

  @override
  String get requestFailed => 'Impossible de finaliser la demande.';

  @override
  String get googleFailed => 'La connexion à Google a échoué.';

  @override
  String get setupTitle => 'Configuration de MediReminder';

  @override
  String get firebaseSetupTitle =>
      'Connectez Firebase pour utiliser la vraie application Chrome';

  @override
  String get firebaseSetupInstructions =>
      'Ajoutez une application Web Firebase et placez sa configuration Web dans Assets/firebase/firebase_web_config.json. Redémarrez ensuite Chrome.';

  @override
  String get home => 'Accueil';

  @override
  String get medicines => 'Médicaments';

  @override
  String get history => 'Histoire';

  @override
  String get myMedicines => 'Mes médicaments';

  @override
  String get searchMedicine => 'Rechercher un médicament...';

  @override
  String get dailyReminders => 'Rappels quotidiens';

  @override
  String get nextDose => 'Prochaine dose';

  @override
  String get noUpcomingDose => 'Aucune dose à venir';

  @override
  String get yourSchedule => 'Votre emploi du temps';

  @override
  String get upcomingReminders => 'Rappels à venir';

  @override
  String get noMedicinesAdded => 'Aucun médicament ajouté pour l\'instant';

  @override
  String get noUpcomingReminders => 'Aucun rappel à venir';

  @override
  String get addMedicineReminderHint =>
      'Ajoutez un médicament et définissez son heure de rappel pour le voir ici.';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get tomorrow => 'Demain';

  @override
  String get yesterday => 'Hier';

  @override
  String get goodMorning => 'Bonjour';

  @override
  String get goodAfternoon => 'Bonjour';

  @override
  String get goodEvening => 'Bonsoir';

  @override
  String get goodNight => 'Bonne nuit';

  @override
  String get dashboardSubtitle =>
      'Voici votre plan de médicaments pour aujourd’hui.';

  @override
  String get noDoseHistory => 'Aucun historique de dose pour l\'instant';

  @override
  String get doseHistoryHint =>
      'Lorsque vous prenez une dose, appuyez sur Prise sur son alarme et elle sera enregistrée ici.';

  @override
  String get type => 'Tapez';

  @override
  String get dosage => 'Posologie';

  @override
  String get stock => 'Actions';

  @override
  String get notes => 'Remarques';

  @override
  String get frequency => 'Fréquence';

  @override
  String get schedule => 'Calendrier';

  @override
  String get daily => 'Chaque jour';

  @override
  String get everyNDays => 'Tous les N jours';

  @override
  String get selectedWeekdays => 'Jours de la semaine sélectionnés';

  @override
  String get fixedCourse => 'Cours fixe';

  @override
  String get intervalDays => 'Intervalle en jours';

  @override
  String get selectWeekdays => 'Sélectionnez les jours de la semaine';

  @override
  String get startDate => 'Date de début';

  @override
  String get endDate => 'Date de fin';

  @override
  String get courseLength => 'Durée du cours en jours';

  @override
  String get unitsPerDose => 'Unités par dose';

  @override
  String get refillThresholdDays => 'Seuil de stock bas (jours)';

  @override
  String get scheduleDateHelp =>
      'Les rappels commencent à la date de début. La date de fin est facultative ; laissez-la vide pour continuer les rappels.';

  @override
  String get unitsPerDoseHelp =>
      'Nombre d’unités de médicament utilisées à chaque prise, par exemple les comprimés par dose.';

  @override
  String get refillThresholdDaysHelp =>
      'Afficher une alerte de stock faible lorsqu’il reste environ ce nombre de jours de traitement.';

  @override
  String get mondayShort => 'lundi';

  @override
  String get tuesdayShort => 'mar.';

  @override
  String get wednesdayShort => 'mer';

  @override
  String get thursdayShort => 'jeu.';

  @override
  String get fridayShort => 'vendredi';

  @override
  String get saturdayShort => 'Samedi';

  @override
  String get sundayShort => 'Soleil';

  @override
  String get scheduleInvalidDateRange =>
      'La date de fin doit être identique ou postérieure à la date de début.';

  @override
  String get scheduleSelectWeekdayError =>
      'Sélectionnez au moins un jour de la semaine.';

  @override
  String get scheduleIntervalError =>
      'L\'intervalle doit être d\'au moins 2 jours.';

  @override
  String get refillStock => 'Recharger/ajouter du stock';

  @override
  String get refillAmount => 'Montant à ajouter';

  @override
  String get refill => 'Ajouter du stock';

  @override
  String get lowStock => 'Stock faible';

  @override
  String get markTaken => 'Marque prise';

  @override
  String get markSkipped => 'Sauter une dose';

  @override
  String get markMissed => 'Marc a raté';

  @override
  String get skipReason => 'Raison (facultatif)';

  @override
  String get reasonSideEffects => 'Effets secondaires';

  @override
  String get reasonRanOut => 'S\'est enfui';

  @override
  String get reasonDoctorAdvised => 'Médecin conseillé';

  @override
  String get statusAll => 'Tout';

  @override
  String get statusMissed => 'Manqué';

  @override
  String get statusSkipped => 'Sauté';

  @override
  String get statusTaken => 'Pris';

  @override
  String get markTakenConfirmation => 'Marquer cette dose comme prise ?';

  @override
  String get doseActions => 'Actions dosées';

  @override
  String get noReason => 'Aucune raison';

  @override
  String get noMatchingDoseHistory => 'Aucune dose ne correspond à ce filtre.';

  @override
  String get statistics => 'Statistiques';

  @override
  String get lastSevenDays => '7 jours';

  @override
  String get lastThirtyDays => '30 jours';

  @override
  String get adherence => 'Adhésion';

  @override
  String get currentStreak => 'Série actuelle';

  @override
  String get bestStreak => 'Meilleure séquence';

  @override
  String get dailyAdherence => 'Adhésion quotidienne';

  @override
  String get adherenceFormula =>
      'Adhérence = prise ÷ (prise + manquée). Les doses sautées sont exclues.';

  @override
  String get perMedicine => 'Par médicament';

  @override
  String get perWeekday => 'Par jour de semaine';

  @override
  String get statsEmpty =>
      'Ajoutez un médicament et enregistrez les doses pour voir les statistiques.';

  @override
  String get monday => 'lundi';

  @override
  String get tuesday => 'mardi';

  @override
  String get wednesday => 'mercredi';

  @override
  String get thursday => 'jeudi';

  @override
  String get friday => 'vendredi';

  @override
  String get saturday => 'samedi';

  @override
  String get sunday => 'dimanche';

  @override
  String get syncing => 'Synchronisation des modifications';

  @override
  String get synced => 'Modifications synchronisées';

  @override
  String get notesOptional => 'Remarques (facultatif)';

  @override
  String get addTime => 'Ajouter du temps';

  @override
  String get saveMedicine => 'Sauver les médicaments';

  @override
  String get updateMedicine => 'Mettre à jour le médicament';

  @override
  String get enterMedicineNameError => 'Entrez un nom de médicament.';

  @override
  String get medicineDetails => 'Détails du médicament';

  @override
  String get reminderTimes => 'Horaires de rappel';

  @override
  String get stockRemaining => 'restant';

  @override
  String get none => 'Aucun';

  @override
  String get deleteMedicineQuestion => 'Supprimer le médicament ?';

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Supprimer';

  @override
  String get deleteMedicine => 'Supprimer le médicament';

  @override
  String get medicineDeleteConfirmationTail =>
      'et tous ses rappels seront supprimés.';

  @override
  String get darkAppearance => 'Aspect sombre';

  @override
  String get lightAppearance => 'Apparence légère';

  @override
  String get tone => 'Ton';

  @override
  String get loudBeep => 'Bip fort';

  @override
  String get classicAlarm => 'Alarme classique';

  @override
  String get gentleChime => 'Carillon doux';

  @override
  String get volume => 'Volume';

  @override
  String get fadeIn => 'Fondu entrant';

  @override
  String get fadeInDescription => 'Augmenter le volume sur 3 secondes';

  @override
  String get vibration => 'Vibrations';

  @override
  String get alarmTestScheduled =>
      'Test d\'alarme programmé pendant 1 seconde.';

  @override
  String get alarmPermissionNeeded => 'Autorisation d\'alarme nécessaire';

  @override
  String get batteryHelp => 'Fiabiliser les rappels';

  @override
  String get batteryHelpIntro =>
      'Certains téléphones limitent les applications en arrière-plan pour économiser la batterie. Si les rappels sont retardés, ajustez les paramètres de batterie de MediReminder.';

  @override
  String get batteryHelpStepOne =>
      'Ouvrez Paramètres, Applications, MediReminder, puis Batterie.';

  @override
  String get batteryHelpStepTwo =>
      'Autorisez l’activité en arrière-plan ou choisissez Sans restriction. Le libellé varie selon le téléphone.';

  @override
  String get batteryHelpStepThree =>
      'Si l’option existe, désactivez l’optimisation de la batterie pour MediReminder. Aucune autorisation spéciale de batterie n’est nécessaire.';

  @override
  String get alarmPermissionDescription =>
      'Autorisez les notifications et les alarmes exactes pour les rappels de dose.';

  @override
  String get alarmSetupIssue => 'Problème de configuration de l\'alarme';

  @override
  String get enable => 'Activer';

  @override
  String get medicineAlarmsEnabled =>
      'Les alarmes de médicaments sont activées.';

  @override
  String get alarmPermissionsNotGranted =>
      'Les autorisations d\'alarme n\'ont pas été accordées.';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get replayIntro => 'Rejouer l\'introduction';

  @override
  String get taken => 'Pris';

  @override
  String get tablet => 'Tablette';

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
  String get threeTimesDaily => 'Trois fois par jour';

  @override
  String get morning => 'Matin';

  @override
  String get night => 'Nuit';

  @override
  String get asPrescribed => 'Comme prescrit';

  @override
  String get alarmPermissionDenied =>
      'Autorisez les notifications et les alarmes exactes pour planifier des alarmes de médicaments.';

  @override
  String get signInToManageMedicines =>
      'Connectez-vous pour gérer les médicaments.';

  @override
  String get signInAgainForHistory =>
      'Connectez-vous à nouveau pour enregistrer cette dose dans l\'historique.';

  @override
  String get invalidMedicineRecord =>
      'Le dossier médical ne contient pas de champs obligatoires.';

  @override
  String get authInvalidCredentials =>
      'L\'e-mail ou le mot de passe est incorrect.';

  @override
  String get authEmailInUse => 'Un compte existe déjà pour cet email.';

  @override
  String get authWeakPassword =>
      'Choisissez un mot de passe plus fort (au moins 6 caractères).';

  @override
  String get networkError =>
      'Erreur réseau. Vérifiez votre connexion Internet.';

  @override
  String get googleSignInCancelled => 'La connexion à Google a été annulée.';

  @override
  String get signInUnavailable =>
      'Cette option de connexion n\'est pas disponible actuellement.';

  @override
  String get firebaseNotConfigured =>
      'Cette fonctionnalité est disponible une fois Firebase configuré.';

  @override
  String get authenticationFailed =>
      'L\'authentification a échoué. Veuillez réessayer.';

  @override
  String medicinesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# restants',
      one: '# restant',
      zero: 'aucun restant',
    );
    return '$_temp0';
  }

  @override
  String stockCount(int count) {
    return '$count restant';
  }

  @override
  String scheduleEveryDays(int days) {
    return 'Tous les jours $days';
  }

  @override
  String courseDaysSummary(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'cure de # jours',
      one: 'cure de # jour',
      zero: 'cure de 0 jours',
    );
    return '$_temp0';
  }

  @override
  String unitsAdded(int units) {
    String _temp0 = intl.Intl.pluralLogic(
      units,
      locale: localeName,
      other: '# unit?s ajout?es',
      one: '# unit? ajout?e',
      zero: '0 unit?s ajout?es',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '# jours',
      one: '# jour',
      zero: '0 jours',
    );
    return '$_temp0';
  }

  @override
  String volumePercent(int percent) {
    return '$percent%';
  }

  @override
  String saveMedicineFailed(String error) {
    return 'Impossible de sauvegarder le médicament : $error';
  }

  @override
  String saveMedicineAlarmFailed(String error) {
    return 'Médicament enregistré, mais son alarme n\'a pas pu être programmée : $error';
  }

  @override
  String updateMedicineAlarmFailed(String error) {
    return 'Médicament mis à jour, mais son alarme n\'a pas pu être programmée : $error';
  }

  @override
  String deleteMedicineAlarmFailed(String error) {
    return 'Médicament supprimé, mais les autres alarmes de médicaments n\'ont pas pu être actualisées : $error';
  }

  @override
  String restoreAlarmsFailed(String error) {
    return 'Impossible de restaurer les alarmes de médicaments : $error';
  }

  @override
  String refreshAlarmsFailed(String error) {
    return 'Impossible d\'actualiser les alarmes de médicaments : $error';
  }

  @override
  String scheduleAlarmsFailed(String error) {
    return 'Impossible de programmer les alarmes de médicaments : $error';
  }

  @override
  String saveDoseFailed(String error) {
    return 'Impossible d\'enregistrer la dose dans l\'historique : $error';
  }

  @override
  String authRequestFailed(String error) {
    return 'Impossible de finaliser la demande. $error';
  }

  @override
  String googleSignInFailed(String error) {
    return 'La connexion à Google a échoué. $error';
  }

  @override
  String saveThemeFailed(String error) {
    return 'Impossible d\'enregistrer le thème : $error';
  }

  @override
  String playAlarmTestFailed(String error) {
    return 'Impossible de lire le test d\'alarme : $error';
  }

  @override
  String enableAlarmsFailed(String error) {
    return 'Impossible d\'activer les alarmes : $error';
  }

  @override
  String deleteMedicineConfirmation(String name) {
    return '$name et tous ses rappels seront supprimés.';
  }

  @override
  String get systemDefault => 'Valeur par défaut du système';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageUrdu => 'اردو';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get languageSpanish => 'Español';

  @override
  String get languageFrench => 'Français';

  @override
  String get language => 'Langue';

  @override
  String get alarmTestTitle => 'Test d\'alarme MediReminder';

  @override
  String get alarmTestBody => 'Il s\'agit du son d\'alarme configuré.';

  @override
  String alarmTimeForMedicine(String name) {
    return 'Il est temps pour $name';
  }

  @override
  String alarmDoseBody(String dosage, String notes) {
    return '$dosage$notes';
  }

  @override
  String get alarmStop => 'Pris';

  @override
  String get alarmSnooze => 'Répéter 10 minutes';

  @override
  String get offline => 'Hors ligne';

  @override
  String get localOnly => 'Local uniquement';
}
