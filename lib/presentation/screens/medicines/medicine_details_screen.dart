import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/dose_time.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/app_strings.dart';
import '../../../domain/entities/medicine.dart';
import '../../providers/medicine_provider.dart';
import '../../routes.dart';
import '../../widgets/detail_tile.dart';

class MedicineDetailsScreen extends StatelessWidget {
  const MedicineDetailsScreen({required this.medicine, super.key});
  final Medicine medicine;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Medicine details')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 32,
                    backgroundColor: Color(0xFFEFE8FF),
                    child: Icon(
                      Icons.medication,
                      size: 34,
                      color: Color(0xFF7048E8),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    medicine.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${medicine.dosage} · ${medicine.type}',
                    style: const TextStyle(color: AppTheme.muted),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          DetailTile(label: 'Frequency', value: medicine.frequency),
          DetailTile(
            label: 'Reminder times',
            value: medicine.times
                .map((time) {
                  final parsed = DoseTime.fromStorageString(time);
                  if (parsed == null) return time;
                  return MaterialLocalizations.of(context).formatTimeOfDay(
                    TimeOfDay(hour: parsed.hour, minute: parsed.minute),
                    alwaysUse24HourFormat: false,
                  );
                })
                .join(', '),
          ),
          DetailTile(label: 'Stock', value: '${medicine.stock} remaining'),
          DetailTile(
            label: 'Notes',
            value: medicine.notes.isEmpty ? 'None' : medicine.notes,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () =>
                Navigator.of(context)
                    .pushNamed(AppRoutes.editMedicine, arguments: medicine),
            icon: const Icon(Icons.edit),
            label: const Text('Edit medicine'),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFD63939),
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Delete medicine?'),
                  content: Text(
                    '${medicine.name} and all its reminders will be removed.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: const Text('Delete'),
                    ),
                  ],
                ),
              );
              if (confirmed == true && context.mounted) {
                await context.read<MedicineProvider>().deleteMedicine(medicine.id);
                if (context.mounted) Navigator.of(context).pop();
              }
            },
            icon: const Icon(Icons.delete_outline),
            label: const Text('Delete medicine'),
          ),
        ],
      ),
    );
  }
}
