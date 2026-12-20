import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../../../core/services/notification_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/app_strings.dart';
import '../../providers/app_providers.dart';
import '../../widgets/profile_avatar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: ProfileAvatar(
              name: provider.name,
              photoUrl: provider.photoUrl,
              radius: 42,
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: Text(
              provider.name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
          ),
          Center(
            child: Text(
              provider.email,
              style: const TextStyle(color: AppTheme.muted),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: SwitchListTile(
              secondary: const Icon(Icons.dark_mode_outlined),
              title: const Text('Dark mode'),
              subtitle: Text(
                provider.isDarkMode ? 'Dark appearance' : 'Light appearance',
              ),
              value: provider.isDarkMode,
              onChanged: (enabled) async {
                try {
                  await provider.setDarkMode(enabled);
                } catch (error) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Could not save theme: $error')),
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
                      title: Text('Alarm sound'),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: DropdownButtonFormField<String>(
                        initialValue: provider.alarmSoundSettings.toneId,
                        decoration: const InputDecoration(labelText: 'Tone'),
                        items: const [
                          DropdownMenuItem(
                            value: 'beep',
                            child: Text('Loud beep'),
                          ),
                          DropdownMenuItem(
                            value: 'classic',
                            child: Text('Classic alarm'),
                          ),
                          DropdownMenuItem(
                            value: 'gentle',
                            child: Text('Gentle chime'),
                          ),
                        ],
                        onChanged: (toneId) async {
                          if (toneId == null) return;
                          await provider.setAlarmSoundSettings(
                            provider.alarmSoundSettings.copyWith(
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
                          const Text('Volume'),
                          Expanded(
                            child: Slider(
                              value: provider.alarmSoundSettings.volume,
                              min: 0.5,
                              max: 1,
                              divisions: 10,
                              label:
                                  '${(provider.alarmSoundSettings.volume * 100).round()}%',
                              onChanged: (volume) {
                                provider.setAlarmSoundSettings(
                                  provider.alarmSoundSettings.copyWith(
                                    volume: volume,
                                  ),
                                );
                              },
                            ),
                          ),
                          Text(
                            '${(provider.alarmSoundSettings.volume * 100).round()}%',
                          ),
                        ],
                      ),
                    ),
                    SwitchListTile(
                      title: const Text('Fade-in'),
                      subtitle: const Text('Increase volume over 3 seconds'),
                      value: provider.alarmSoundSettings.fadeIn,
                      onChanged: (enabled) => provider.setAlarmSoundSettings(
                        provider.alarmSoundSettings.copyWith(fadeIn: enabled),
                      ),
                    ),
                    SwitchListTile(
                      title: const Text('Vibration'),
                      value: provider.alarmSoundSettings.vibration,
                      onChanged: (enabled) => provider.setAlarmSoundSettings(
                        provider.alarmSoundSettings.copyWith(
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
                                    'Alarm test scheduled for 1 second.',
                                  ),
                                ),
                              );
                            }
                          } catch (error) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Could not play alarm test: $error',
                                  ),
                                ),
                              );
                            }
                          }
                        },
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('Test alarm'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (!kIsWeb && !provider.alarmPermissionsGranted)
            Card(
              child: ListTile(
                leading: const Icon(Icons.alarm),
                title: const Text('Alarm permission needed'),
                subtitle: const Text(
                  'Allow notifications and exact alarms for dose reminders.',
                ),
                trailing: TextButton(
                  onPressed: () async {
                    try {
                      final enabled = await provider.enableAlarms();
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            enabled
                                ? 'Medicine alarms are enabled.'
                                : 'Alarm permissions were not granted.',
                          ),
                        ),
                      );
                    } catch (error) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Could not enable alarms: $error'),
                          ),
                        );
                      }
                    }
                  },
                  child: const Text('Enable'),
                ),
              ),
            ),
          if (provider.alarmSetupError != null)
            Card(
              child: ListTile(
                leading: const Icon(Icons.error_outline, color: Colors.red),
                title: const Text('Alarm setup issue'),
                subtitle: Text(provider.alarmSetupError!),
              ),
            ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFD63939),
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: () => provider.signOut(),
            icon: const Icon(Icons.logout),
            label: const Text('Sign out'),
          ),
        ],
      ),
    );
  }
}
