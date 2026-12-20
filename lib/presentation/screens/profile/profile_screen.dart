import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../../../core/services/notification_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/app_strings.dart';
import '../../providers/auth_provider.dart';
import '../../providers/medicine_provider.dart';
import '../../providers/settings_provider.dart';
import '../../widgets/profile_avatar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final medicine = context.watch<MedicineProvider>();
    final settings = context.watch<SettingsProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.profile)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: ProfileAvatar(
              name: auth.name,
              photoUrl: auth.photoUrl,
              radius: 42,
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              auth.name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          Center(
            child: Text(
              auth.email,
              style: const TextStyle(color: AppTheme.muted),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: SwitchListTile(
              secondary: const Icon(Icons.dark_mode_outlined),
              title: const Text(AppStrings.darkMode),
              subtitle: Text(
                settings.isDarkMode
                    ? AppStrings.darkAppearance
                    : AppStrings.lightAppearance,
              ),
              value: settings.isDarkMode,
              onChanged: (enabled) async {
                try {
                  await settings.setDarkMode(enabled);
                } catch (error) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(AppStrings.saveThemeFailed(error))),
                    );
                  }
                }
              },
            ),
          ),
          if (!kIsWeb)
            Card(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const ListTile(
                      leading: Icon(Icons.music_note_outlined),
                      title: Text(AppStrings.alarmSound),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: DropdownButtonFormField<String>(
                        initialValue: settings.alarmSoundSettings.toneId,
                        decoration: const InputDecoration(
                          labelText: AppStrings.tone,
                        ),
                        items: const [
                          DropdownMenuItem(
                            value: 'beep',
                            child: Text(AppStrings.loudBeep),
                          ),
                          DropdownMenuItem(
                            value: 'classic',
                            child: Text(AppStrings.classicAlarm),
                          ),
                          DropdownMenuItem(
                            value: 'gentle',
                            child: Text(AppStrings.gentleChime),
                          ),
                        ],
                        onChanged: (toneId) async {
                          if (toneId == null) return;
                          await settings.setAlarmSoundSettings(
                            settings.alarmSoundSettings.copyWith(
                              toneId: toneId,
                            ),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          const Text(AppStrings.volume),
                          Expanded(
                            child: Slider(
                              value: settings.alarmSoundSettings.volume,
                              min: 0.5,
                              max: 1,
                              divisions: 10,
                                label: AppStrings.volumePercent(
                                  (settings.alarmSoundSettings.volume * 100)
                                      .round(),
                                ),
                              onChanged: (volume) {
                                settings.setAlarmSoundSettings(
                                  settings.alarmSoundSettings.copyWith(
                                    volume: volume,
                                  ),
                                );
                              },
                            ),
                          ),
                          Text(
                            AppStrings.volumePercent(
                              (settings.alarmSoundSettings.volume * 100).round(),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SwitchListTile(
                      title: const Text(AppStrings.fadeIn),
                      subtitle: const Text(AppStrings.fadeInDescription),
                      value: settings.alarmSoundSettings.fadeIn,
                      onChanged: (enabled) => settings.setAlarmSoundSettings(
                        settings.alarmSoundSettings.copyWith(fadeIn: enabled),
                      ),
                    ),
                    SwitchListTile(
                      title: const Text(AppStrings.vibration),
                      value: settings.alarmSoundSettings.vibration,
                      onChanged: (enabled) => settings.setAlarmSoundSettings(
                        settings.alarmSoundSettings.copyWith(
                          vibration: enabled,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          try {
                            await NotificationService.instance.testAlarm();
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    AppStrings.alarmTestScheduled,
                                  ),
                                ),
                              );
                            }
                          } catch (error) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    AppStrings.playAlarmTestFailed(error),
                                  ),
                                ),
                              );
                            }
                          }
                        },
                        icon: const Icon(Icons.play_arrow),
                        label: const Text(AppStrings.testAlarm),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (!kIsWeb && !medicine.alarmPermissionsGranted)
            Card(
              child: ListTile(
                leading: const Icon(Icons.alarm),
                title: const Text(AppStrings.alarmPermissionNeeded),
                subtitle: const Text(AppStrings.alarmPermissionDescription),
                trailing: TextButton(
                  onPressed: () async {
                    try {
                      final enabled = await medicine.enableAlarms();
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            enabled
                                ? AppStrings.medicineAlarmsEnabled
                                : AppStrings.alarmPermissionsNotGranted,
                          ),
                        ),
                      );
                    } catch (error) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(AppStrings.enableAlarmsFailed(error)),
                          ),
                        );
                      }
                    }
                  },
                  child: const Text(AppStrings.enable),
                ),
              ),
            ),
          if (medicine.alarmSetupError != null)
            Card(
              child: ListTile(
                leading: const Icon(Icons.error_outline, color: Colors.red),
                title: const Text(AppStrings.alarmSetupIssue),
                subtitle: Text(medicine.alarmSetupError!),
              ),
            ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFD63939),
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: () => auth.signOut(),
            icon: const Icon(Icons.logout),
            label: const Text(AppStrings.signOut),
          ),
        ],
      ),
    );
  }
}
