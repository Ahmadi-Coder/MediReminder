// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Recordatorio Medico';

  @override
  String get profile => 'Perfil';

  @override
  String get addMedicine => 'Agregar medicamento';

  @override
  String get editMedicine => 'Editar medicina';

  @override
  String get medicineName => 'Nombre del medicamento';

  @override
  String get darkMode => 'modo oscuro';

  @override
  String get alarmSound => 'Sonido de alarma';

  @override
  String get testAlarm => 'alarma de prueba';

  @override
  String get welcomeBack => 'Bienvenido de nuevo';

  @override
  String get welcomeSubtitle => 'Continúa justo donde lo dejaste';

  @override
  String get createSomethingNew => 'Crea algo nuevo';

  @override
  String get resetPassword => 'Restablecer contraseña';

  @override
  String get fullName => 'nombre completo';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get logIn => 'Iniciar sesión';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get sendResetLink => 'Enviar enlace de reinicio';

  @override
  String get orContinueWith => 'o continuar con';

  @override
  String get newHereSignUp => '¿Nuevo aquí? Regístrate';

  @override
  String get alreadyHaveAccountLogIn => '¿Ya tienes una cuenta? Iniciar sesión';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get forgotPasswordSuccess =>
      'Revise su correo electrónico para ver el enlace de reinicio.';

  @override
  String get resend => 'Reenviar';

  @override
  String get backToLogin => 'Volver a iniciar sesión';

  @override
  String get passwordShow => 'Mostrar contraseña';

  @override
  String get passwordHide => 'Ocultar contraseña';

  @override
  String get google => 'google';

  @override
  String get resetLinkSent =>
      'Se envió el enlace para restablecer la contraseña.';

  @override
  String get invalidEmail =>
      'Ingrese una dirección de correo electrónico válida.';

  @override
  String get nameRequired => 'Introduce tu nombre.';

  @override
  String get passwordTooShort =>
      'La contraseña debe tener al menos 6 caracteres.';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden.';

  @override
  String get signInSubtitle =>
      'Inicie sesión para administrar sus medicamentos y recordatorios.';

  @override
  String get resetEmailPrompt =>
      'Ingrese su correo electrónico para recibir un enlace para restablecer su contraseña.';

  @override
  String get demoModeMessage =>
      'Modo de demostración: la configuración de Firebase aún no se ha agregado.';

  @override
  String get skip => 'Saltar';

  @override
  String get next => 'Siguiente';

  @override
  String get getStarted => 'empezar';

  @override
  String get onboardingReminderTitle =>
      'Recordatorios de medicamentos inteligentes';

  @override
  String get onboardingReminderBody =>
      'Establezca su horario de medicamentos una vez y reciba notificaciones a tiempo, todos los días.';

  @override
  String get onboardingTrackingTitle => 'Mantenga un registro de cada dosis';

  @override
  String get onboardingTrackingBody =>
      'Vea lo que ha tomado y sea constante con su tratamiento.';

  @override
  String get onboardingSafeTitle => 'Tu salud, organizada';

  @override
  String get onboardingSafeBody =>
      'Administre sus medicamentos y recordatorios en un lugar simple.';

  @override
  String get noAccount => '¿No tienes una cuenta? Crear cuenta';

  @override
  String get requestFailed => 'No se pudo completar la solicitud.';

  @override
  String get googleFailed => 'Error al iniciar sesión en Google.';

  @override
  String get setupTitle => 'Configuración de MediReminder';

  @override
  String get firebaseSetupTitle =>
      'Conecte Firebase para usar la aplicación Chrome real';

  @override
  String get firebaseSetupInstructions =>
      'Agregue una aplicación web de Firebase y coloque su configuración web en activos/firebase/firebase_web_config.json. Luego reinicie Chrome.';

  @override
  String get home => 'Inicio';

  @override
  String get medicines => 'Medicamentos';

  @override
  String get history => 'Historia';

  @override
  String get myMedicines => 'mis medicinas';

  @override
  String get searchMedicine => 'Buscar medicina...';

  @override
  String get dailyReminders => 'Recordatorios diarios';

  @override
  String get nextDose => 'Próxima dosis';

  @override
  String get noUpcomingDose => 'No hay dosis próxima';

  @override
  String get yourSchedule => 'Tu horario';

  @override
  String get upcomingReminders => 'Próximos recordatorios';

  @override
  String get noMedicinesAdded => 'Aún no se han agregado medicamentos';

  @override
  String get noUpcomingReminders => 'No hay recordatorios próximos';

  @override
  String get addMedicineReminderHint =>
      'Agregue un medicamento y configure su hora de recordatorio para verlo aquí.';

  @override
  String get today => 'hoy';

  @override
  String get tomorrow => 'mañana';

  @override
  String get yesterday => 'ayer';

  @override
  String get goodMorning => 'Buenos dias';

  @override
  String get goodAfternoon => 'Buenas tardes';

  @override
  String get goodEvening => 'Buenas noches';

  @override
  String get goodNight => 'buenas noches';

  @override
  String get dashboardSubtitle => 'Aquí está su plan de medicamentos para hoy.';

  @override
  String get noDoseHistory => 'Aún no hay historial de dosis';

  @override
  String get doseHistoryHint =>
      'Cuando tome una dosis, toque Tomada en su alarma y se guardará aquí.';

  @override
  String get type => 'Tipo';

  @override
  String get dosage => 'Dosis';

  @override
  String get stock => 'Valores';

  @override
  String get notes => 'Notas';

  @override
  String get frequency => 'Frecuencia';

  @override
  String get schedule => 'Horario';

  @override
  String get daily => 'todos los dias';

  @override
  String get everyNDays => 'Cada N días';

  @override
  String get selectedWeekdays => 'Días laborables seleccionados';

  @override
  String get fixedCourse => 'Curso fijo';

  @override
  String get intervalDays => 'Intervalo en días';

  @override
  String get selectWeekdays => 'Seleccionar días laborables';

  @override
  String get startDate => 'Fecha de inicio';

  @override
  String get endDate => 'Fecha de finalización';

  @override
  String get courseLength => 'Duración del curso en días';

  @override
  String get unitsPerDose => 'Unidades por dosis';

  @override
  String get refillThresholdDays => 'Umbral de stock bajo (días)';

  @override
  String get scheduleDateHelp =>
      'Los recordatorios empiezan en la fecha de inicio. La fecha de finalización es opcional; déjela vacía para mantenerlos activos.';

  @override
  String get unitsPerDoseHelp =>
      'Cuántas unidades del medicamento se usan en cada toma, por ejemplo, comprimidos por dosis.';

  @override
  String get refillThresholdDaysHelp =>
      'Mostrar una alerta de stock bajo cuando queden aproximadamente estos días de tratamiento.';

  @override
  String get mondayShort => 'lun';

  @override
  String get tuesdayShort => 'mar';

  @override
  String get wednesdayShort => 'mié';

  @override
  String get thursdayShort => 'jueves';

  @override
  String get fridayShort => 'viernes';

  @override
  String get saturdayShort => 'sábado';

  @override
  String get sundayShort => 'sol';

  @override
  String get scheduleInvalidDateRange =>
      'La fecha de finalización debe ser igual o posterior a la fecha de inicio.';

  @override
  String get scheduleSelectWeekdayError =>
      'Seleccione al menos un día de la semana.';

  @override
  String get scheduleIntervalError =>
      'El intervalo debe ser de al menos 2 días.';

  @override
  String get refillStock => 'Recargar/añadir stock';

  @override
  String get refillAmount => 'cantidad a agregar';

  @override
  String get refill => 'Añadir acciones';

  @override
  String get lowStock => 'Stock bajo';

  @override
  String get markTaken => 'marca tomada';

  @override
  String get markSkipped => 'Saltar dosis';

  @override
  String get markMissed => 'marca perdida';

  @override
  String get skipReason => 'Razón (opcional)';

  @override
  String get reasonSideEffects => 'Efectos secundarios';

  @override
  String get reasonRanOut => 'Se acabó';

  @override
  String get reasonDoctorAdvised => 'médico aconsejado';

  @override
  String get statusAll => 'Todos';

  @override
  String get statusMissed => 'perdido';

  @override
  String get statusSkipped => 'Saltado';

  @override
  String get statusTaken => 'tomado';

  @override
  String get markTakenConfirmation => '¿Marcar esta dosis como tomada?';

  @override
  String get doseActions => 'Acciones de dosis';

  @override
  String get noReason => 'Sin motivo';

  @override
  String get noMatchingDoseHistory => 'Ninguna dosis coincide con este filtro.';

  @override
  String get statistics => 'Estadísticas';

  @override
  String get lastSevenDays => '7 dias';

  @override
  String get lastThirtyDays => '30 dias';

  @override
  String get adherence => 'adherencia';

  @override
  String get currentStreak => 'Racha actual';

  @override
  String get bestStreak => 'Mejor racha';

  @override
  String get dailyAdherence => 'Cumplimiento diario';

  @override
  String get adherenceFormula =>
      'Adherencia = tomado ÷ (tomado + omitido). Se excluyen las dosis omitidas.';

  @override
  String get perMedicine => 'Por medicamento';

  @override
  String get perWeekday => 'Por día laborable';

  @override
  String get statsEmpty =>
      'Agregue un medicamento y registre las dosis para ver estadísticas.';

  @override
  String get monday => 'lunes';

  @override
  String get tuesday => 'martes';

  @override
  String get wednesday => 'miércoles';

  @override
  String get thursday => 'jueves';

  @override
  String get friday => 'viernes';

  @override
  String get saturday => 'sábado';

  @override
  String get sunday => 'domingo';

  @override
  String get syncing => 'Sincronización de cambios';

  @override
  String get synced => 'Cambios sincronizados';

  @override
  String get notesOptional => 'Notas (opcional)';

  @override
  String get addTime => 'Agregar tiempo';

  @override
  String get saveMedicine => 'guardar medicina';

  @override
  String get updateMedicine => 'Actualizar medicina';

  @override
  String get enterMedicineNameError =>
      'Introduzca el nombre de un medicamento.';

  @override
  String get medicineDetails => 'Detalles de la medicina';

  @override
  String get reminderTimes => 'Horarios de recordatorio';

  @override
  String get stockRemaining => 'restante';

  @override
  String get none => 'Ninguno';

  @override
  String get deleteMedicineQuestion => '¿Eliminar medicamento?';

  @override
  String get cancel => 'Cancelar';

  @override
  String get delete => 'Eliminar';

  @override
  String get deleteMedicine => 'Eliminar medicamento';

  @override
  String get medicineDeleteConfirmationTail =>
      'y todos sus recordatorios serán eliminados.';

  @override
  String get darkAppearance => 'apariencia oscura';

  @override
  String get lightAppearance => 'Aspecto ligero';

  @override
  String get tone => 'tono';

  @override
  String get loudBeep => 'pitido fuerte';

  @override
  String get classicAlarm => 'alarma clásica';

  @override
  String get gentleChime => 'timbre suave';

  @override
  String get volume => 'Volumen';

  @override
  String get fadeIn => 'Fundido de aparición';

  @override
  String get fadeInDescription => 'Aumentar el volumen durante 3 segundos.';

  @override
  String get vibration => 'Vibración';

  @override
  String get alarmTestScheduled =>
      'Prueba de alarma programada para 1 segundo.';

  @override
  String get alarmPermissionNeeded => 'Se necesita permiso de alarma';

  @override
  String get batteryHelp => 'Mantén fiables los recordatorios';

  @override
  String get batteryHelpIntro =>
      'Algunos teléfonos limitan las aplicaciones en segundo plano para ahorrar batería. Si los recordatorios se retrasan, ajusta la batería de MediReminder.';

  @override
  String get batteryHelpStepOne =>
      'Abre Ajustes, Aplicaciones, MediReminder y luego Batería.';

  @override
  String get batteryHelpStepTwo =>
      'Permite la actividad en segundo plano o elige Sin restricciones. El texto puede variar según el teléfono.';

  @override
  String get batteryHelpStepThree =>
      'Si está disponible, desactiva la optimización de batería para MediReminder. No se necesita un permiso especial de batería.';

  @override
  String get alarmPermissionDescription =>
      'Permitir notificaciones y alarmas exactas para recordatorios de dosis.';

  @override
  String get alarmSetupIssue => 'Problema de configuración de alarma';

  @override
  String get enable => 'Habilitar';

  @override
  String get medicineAlarmsEnabled =>
      'Las alarmas de medicamentos están habilitadas.';

  @override
  String get alarmPermissionsNotGranted =>
      'No se otorgaron permisos de alarma.';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get replayIntro => 'Reproducir la introducción';

  @override
  String get taken => 'tomado';

  @override
  String get tablet => 'tableta';

  @override
  String get capsule => 'Cápsula';

  @override
  String get syrup => 'jarabe';

  @override
  String get injection => 'Inyección';

  @override
  String get onceDaily => 'Una vez al día';

  @override
  String get twiceDaily => 'dos veces al día';

  @override
  String get threeTimesDaily => 'Tres veces al día';

  @override
  String get morning => 'mañana';

  @override
  String get night => 'noche';

  @override
  String get asPrescribed => 'Según lo prescrito';

  @override
  String get alarmPermissionDenied =>
      'Permitir notificaciones y alarmas exactas para programar alarmas de medicamentos.';

  @override
  String get signInToManageMedicines =>
      'Inicia sesión para gestionar medicamentos.';

  @override
  String get signInAgainForHistory =>
      'Inicie sesión nuevamente para guardar esta dosis en el historial.';

  @override
  String get invalidMedicineRecord =>
      'Al registro de medicamentos le faltan campos obligatorios.';

  @override
  String get authInvalidCredentials =>
      'El correo electrónico o la contraseña son incorrectos.';

  @override
  String get authEmailInUse =>
      'Ya existe una cuenta para este correo electrónico.';

  @override
  String get authWeakPassword =>
      'Elija una contraseña más segura (al menos 6 caracteres).';

  @override
  String get networkError => 'Error de red. Verifique su conexión a Internet.';

  @override
  String get googleSignInCancelled =>
      'El inicio de sesión de Google fue cancelado.';

  @override
  String get signInUnavailable =>
      'Esta opción de inicio de sesión no está disponible actualmente.';

  @override
  String get firebaseNotConfigured =>
      'Esta función está disponible después de configurar Firebase.';

  @override
  String get authenticationFailed =>
      'La autenticación falló. Por favor inténtalo de nuevo.';

  @override
  String medicinesRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# restantes',
      one: '# restante',
      zero: '0 restantes',
    );
    return '$_temp0';
  }

  @override
  String stockCount(int count) {
    return '$count restante';
  }

  @override
  String scheduleEveryDays(int days) {
    return 'Cada días $days';
  }

  @override
  String courseDaysSummary(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'curso de # d?as',
      one: 'curso de # d?a',
      zero: 'curso de 0 d?as',
    );
    return '$_temp0';
  }

  @override
  String unitsAdded(int units) {
    String _temp0 = intl.Intl.pluralLogic(
      units,
      locale: localeName,
      other: '# unidades a?adidas',
      one: '# unidad a?adida',
      zero: '0 unidades a?adidas',
    );
    return '$_temp0';
  }

  @override
  String streakDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '# d?as',
      one: '# d?a',
      zero: '0 d?as',
    );
    return '$_temp0';
  }

  @override
  String volumePercent(int percent) {
    return '$percent%';
  }

  @override
  String saveMedicineFailed(String error) {
    return 'No se pudo guardar el medicamento: $error';
  }

  @override
  String saveMedicineAlarmFailed(String error) {
    return 'Medicamento guardado, pero no se pudo programar su alarma: $error';
  }

  @override
  String updateMedicineAlarmFailed(String error) {
    return 'Medicamento actualizado, pero no se pudo programar su alarma: $error';
  }

  @override
  String deleteMedicineAlarmFailed(String error) {
    return 'Se eliminó el medicamento, pero no se pudieron actualizar otras alarmas de medicamentos: $error';
  }

  @override
  String restoreAlarmsFailed(String error) {
    return 'No se pudieron restaurar las alarmas de medicamentos: $error';
  }

  @override
  String refreshAlarmsFailed(String error) {
    return 'No se pudieron actualizar las alarmas de medicamentos: $error';
  }

  @override
  String scheduleAlarmsFailed(String error) {
    return 'No se pudieron programar alarmas de medicamentos: $error';
  }

  @override
  String saveDoseFailed(String error) {
    return 'No se pudo guardar la dosis en el historial: $error';
  }

  @override
  String authRequestFailed(String error) {
    return 'No se pudo completar la solicitud. $error';
  }

  @override
  String googleSignInFailed(String error) {
    return 'Error al iniciar sesión en Google. $error';
  }

  @override
  String saveThemeFailed(String error) {
    return 'No se pudo guardar el tema: $error';
  }

  @override
  String playAlarmTestFailed(String error) {
    return 'No se pudo reproducir la prueba de alarma: $error';
  }

  @override
  String enableAlarmsFailed(String error) {
    return 'No se pudieron habilitar las alarmas: $error';
  }

  @override
  String deleteMedicineConfirmation(String name) {
    return 'Se eliminarán $name y todos sus recordatorios.';
  }

  @override
  String get systemDefault => 'Valor predeterminado del sistema';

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
  String get language => 'Idioma';

  @override
  String get alarmTestTitle => 'Prueba de alarma MediReminder';

  @override
  String get alarmTestBody => 'Este es su sonido de alarma configurado.';

  @override
  String alarmTimeForMedicine(String name) {
    return 'Es hora de $name';
  }

  @override
  String alarmDoseBody(String dosage, String notes) {
    return '$dosage$notes';
  }

  @override
  String get alarmStop => 'tomado';

  @override
  String get alarmSnooze => 'Dormir 10 min';

  @override
  String get offline => 'Sin conexión';

  @override
  String get localOnly => 'Sólo locales';
}
