import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'core/app_strings.dart';
import 'domain/entities/medicine.dart';
import 'presentation/providers/settings_provider.dart';
import 'presentation/routes.dart';
import 'presentation/screens/startup/startup_flow.dart';
import 'presentation/screens/medicines/add_medicine_screen.dart';
import 'presentation/screens/medicines/medicine_details_screen.dart';

class MediReminderApp extends StatelessWidget {
  const MediReminderApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.watch<SettingsProvider>().isDarkMode;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: const StartupFlow(),
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case AppRoutes.addMedicine:
            return MaterialPageRoute<void>(
              settings: settings,
              builder: (_) => const AddMedicineScreen(),
            );
          case AppRoutes.editMedicine:
            final medicine = settings.arguments;
            if (medicine is Medicine) {
              return MaterialPageRoute<void>(
                settings: settings,
                builder: (_) => AddMedicineScreen(medicine: medicine),
              );
            }
          case AppRoutes.medicineDetails:
            final medicine = settings.arguments;
            if (medicine is Medicine) {
              return MaterialPageRoute<void>(
                settings: settings,
                builder: (_) => MedicineDetailsScreen(medicine: medicine),
              );
            }
        }
        return null;
      },
      builder: (context, child) => LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth <= 600 || child == null) {
            return child ?? const SizedBox.shrink();
          }
          final phoneWidth = math.min(390.0, constraints.maxWidth - 64);
          final phoneHeight = math.min(844.0, constraints.maxHeight - 48);
          return ColoredBox(
            color: const Color(0xFFE7EAF0),
            child: Center(
              child: Container(
                width: phoneWidth,
                height: phoneHeight,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF17191F),
                  borderRadius: BorderRadius.circular(42),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 28,
                      offset: const Offset(0, 14),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(34),
                  child: child,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
