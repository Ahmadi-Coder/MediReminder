import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'l10n/generated/app_localizations.dart';

import 'core/theme/app_theme.dart';
import 'presentation/theme/app_colors.dart';
import 'core/app_strings.dart';
import 'presentation/providers/settings_provider.dart';
import 'presentation/routes.dart';
import 'presentation/screens/startup/startup_flow.dart';

class MediReminderApp extends StatelessWidget {
  const MediReminderApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.watch<SettingsProvider>().isDarkMode;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appName,
      locale: context.watch<SettingsProvider>().locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: <LocalizationsDelegate<dynamic>>[
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: const StartupFlow(),
      onGenerateRoute: AppRoutes.onGenerateRoute,
      builder: (context, child) {
        AppStrings.bind(AppLocalizations.of(context)!);
        final languageCode = Localizations.localeOf(context).languageCode;
        final fontFallback = switch (languageCode) {
          'ur' => const [
            'NotoNastaliqUrdu',
            'NotoSansArabic',
            'Poppins',
            'sans-serif',
          ],
          'ar' => const ['NotoSansArabic', 'Poppins', 'sans-serif'],
          'hi' => const ['NotoSansDevanagari', 'Poppins', 'sans-serif'],
          _ => const ['Poppins', 'sans-serif'],
        };
        return Theme(
          data: (isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme)
              .copyWith(
                textTheme:
                    (isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme)
                        .textTheme
                        .apply(fontFamilyFallback: fontFallback),
              ),
          child: LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth <= 600 || child == null) {
                return child ?? const SizedBox.shrink();
              }
              final phoneWidth = math.min(390.0, constraints.maxWidth - 64);
              final phoneHeight = math.min(844.0, constraints.maxHeight - 48);
              return ColoredBox(
                color: AppColors.lightBackground,
                child: Center(
                  child: Container(
                    width: phoneWidth,
                    height: phoneHeight,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.darkSurface,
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
      },
    );
  }
}
