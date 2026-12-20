import 'dart:convert';

import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb, kReleaseMode;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart' show rootBundle;

import 'app.dart';
import 'core/services/notification_service.dart';
import 'presentation/providers/auth_provider.dart';
import 'presentation/providers/dose_history_provider.dart';
import 'presentation/providers/medicine_provider.dart';
import 'presentation/providers/settings_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  var firebaseAvailable = false;
  String? firebaseSetupError;
  try {
    if (kIsWeb) {
      final configJson = await rootBundle.loadString(
        'assets/firebase/firebase_web_config.json',
      );
      final config = jsonDecode(configJson) as Map<String, dynamic>;
      const requiredKeys = [
        'apiKey',
        'appId',
        'messagingSenderId',
        'projectId',
        'authDomain',
      ];
      final missing = requiredKeys
          .where((key) => (config[key] as String?)?.trim().isNotEmpty != true)
          .toList();
      if (missing.isNotEmpty) {
        throw StateError('Missing Firebase web fields: ${missing.join(', ')}');
      }

      await Firebase.initializeApp(
        options: FirebaseOptions(
          apiKey: config['apiKey'] as String,
          appId: config['appId'] as String,
          messagingSenderId: config['messagingSenderId'] as String,
          projectId: config['projectId'] as String,
          authDomain: config['authDomain'] as String,
          storageBucket: config['storageBucket'] as String?,
          measurementId: config['measurementId'] as String?,
        ),
      );
    } else {
      await Firebase.initializeApp();
    }
    firebaseAvailable = true;
  } catch (error) {
    if (kIsWeb) {
      firebaseSetupError = 'Firebase for Chrome is not ready: $error';
    } else {
      firebaseAvailable = false;
    }
  }

  const enableAppCheck = bool.fromEnvironment(
    'ENABLE_FIREBASE_APP_CHECK',
    defaultValue: false,
  );
  if (firebaseAvailable && enableAppCheck) {
    if (kIsWeb) {
      const siteKey = String.fromEnvironment('FIREBASE_APP_CHECK_SITE_KEY');
      if (kReleaseMode && siteKey.isEmpty) {
        throw StateError('FIREBASE_APP_CHECK_SITE_KEY is required for release web.');
      }
      await FirebaseAppCheck.instance.activate(
        providerWeb: kReleaseMode
            ? ReCaptchaV3Provider(siteKey)
            : WebDebugProvider(),
      );
    } else if (defaultTargetPlatform == TargetPlatform.iOS) {
      await FirebaseAppCheck.instance.activate(
        providerApple: kReleaseMode
            ? const AppleAppAttestProvider()
            : const AppleDebugProvider(),
      );
    } else {
      await FirebaseAppCheck.instance.activate(
        providerAndroid: kReleaseMode
            ? const AndroidPlayIntegrityProvider()
            : const AndroidDebugProvider(),
      );
    }
  }

  await NotificationService.instance.initialize();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            firebaseAvailable: firebaseAvailable,
            firebaseSetupError: firebaseSetupError,
          )..initialize(),
        ),
        ChangeNotifierProxyProvider<AuthProvider, MedicineProvider>(
          create: (_) => MedicineProvider(firebaseAvailable: firebaseAvailable),
          update: (_, auth, medicine) => medicine!..connect(auth),
        ),
        ChangeNotifierProxyProvider2<
          AuthProvider,
          MedicineProvider,
          DoseHistoryProvider
        >(
          create: (_) =>
              DoseHistoryProvider(firebaseAvailable: firebaseAvailable),
          update: (_, auth, medicines, history) =>
              history!..connect(auth, medicines),
        ),
        ChangeNotifierProxyProvider<MedicineProvider, SettingsProvider>(
          create: (_) => SettingsProvider()..initialize(),
          update: (_, medicine, settings) => settings!..connect(medicine),
        ),
      ],
      child: const MediReminderApp(),
    ),
  );
}
