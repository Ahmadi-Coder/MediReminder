import 'package:material_ui/material_ui.dart';

import '../core/app_strings.dart';
import '../domain/entities/medicine.dart';
import 'screens/auth/auth_screen.dart';
import 'screens/history/history_screen.dart';
import 'screens/home/dashboard_screen.dart';
import 'screens/home/main_shell.dart';
import 'screens/medicines/add_medicine_screen.dart';
import 'screens/medicines/medicine_details_screen.dart';
import 'screens/medicines/medicines_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/profile/battery_help_screen.dart';
import 'screens/stats/stats_screen.dart';
import 'screens/startup/firebase_setup_screen.dart';
import 'screens/startup/onboarding_screen.dart';
import 'screens/startup/splash_screen.dart';
import 'screens/startup/startup_flow.dart';

class AppRoutes {
  static const startup = '/';
  static const splash = '/startup/splash';
  static const onboarding = '/startup/onboarding';
  static const firebaseSetup = '/startup/firebase-setup';
  static const auth = '/auth';
  static const home = '/home';
  static const dashboard = '/home/dashboard';
  static const medicines = '/medicines';
  static const addMedicine = '/medicines/add';
  static const editMedicine = '/medicines/edit';
  static const medicineDetails = '/medicines/details';
  static const history = '/history';
  static const profile = '/profile';
  static const batteryHelp = '/profile/battery-help';
  static const statistics = '/statistics';

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case startup:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const StartupFlow(),
        );
      case splash:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => SplashScreen(
            onNext: () =>
                Navigator.of(context).pushReplacementNamed(onboarding),
          ),
        );
      case onboarding:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (context) => OnboardingScreen(
            onNext: () => Navigator.of(context).pushReplacementNamed(auth),
          ),
        );
      case firebaseSetup:
        final message = settings.arguments;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => FirebaseSetupScreen(
            message: message is String
                ? message
                : AppStrings.firebaseSetupInstructions,
          ),
        );
      case auth:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AuthShell(),
        );
      case home:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const MainShell(),
        );
      case dashboard:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const DashboardScreen(),
        );
      case medicines:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const MedicinesScreen(),
        );
      case addMedicine:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const AddMedicineScreen(),
        );
      case editMedicine:
        final medicine = settings.arguments;
        if (medicine is! Medicine) return null;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => AddMedicineScreen(medicine: medicine),
        );
      case medicineDetails:
        final medicine = settings.arguments;
        if (medicine is! Medicine) return null;
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => MedicineDetailsScreen(medicine: medicine),
        );
      case history:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const HistoryScreen(),
        );
      case profile:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const ProfileScreen(),
        );
      case batteryHelp:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const BatteryHelpScreen(),
        );
      case statistics:
        return MaterialPageRoute<void>(
          settings: settings,
          builder: (_) => const StatsScreen(),
        );
      default:
        return null;
    }
  }
}
