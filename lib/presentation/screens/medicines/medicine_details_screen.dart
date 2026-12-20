import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/dose_time.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/app_strings.dart';
import '../../../domain/entities/medicine.dart';
import '../../../domain/services/stock_calculator.dart';
import '../../providers/medicine_provider.dart';
import '../../routes.dart';
import '../../widgets/detail_tile.dart';

class MedicineDetailsScreen extends StatelessWidget {
  const MedicineDetailsScreen({required this.medicine, super.key});
  final Medicine medicine;

  @override
  Widget build(BuildContext context) {
    final currentMedicine =
        context
            .watch<MedicineProvider>()
            .medicines
            .where((item) => item.id == medicine.id)
            .firstOrNull ??
        medicine;
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.medicineDetails)),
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
                    currentMedicine.name,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '${currentMedicine.dosage} · ${currentMedicine.type}',
                    style: const TextStyle(color: AppTheme.muted),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          DetailTile(
            label: AppStrings.frequency,
            value: currentMedicine.frequency,
          ),
          DetailTile(
            label: AppStrings.reminderTimes,
            value: currentMedicine.times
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
          DetailTile(
            label: AppStrings.stock,
            value: AppStrings.stockCount(currentMedicine.stock),
          ),
          if (const StockCalculator().isLowStock(currentMedicine))
            const ListTile(
              leading: Icon(Icons.warning_amber_rounded, color: Colors.orange),
              title: Text(AppStrings.lowStock),
            ),
          DetailTile(
            label: AppStrings.notes,
            value: currentMedicine.notes.isEmpty
                ? AppStrings.none
                : currentMedicine.notes,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () => Navigator.of(context)
                .pushNamed(AppRoutes.editMedicine, arguments: currentMedicine),
            icon: const Icon(Icons.edit),
            label: const Text(AppStrings.editMedicine),
          ),
          const SizedBox(height: 10),
          OutlinedButton.icon(
            onPressed: () async {
              final amount = TextEditingController(text: '1');
              final picked = await showDialog<int>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text(AppStrings.refillStock),
                  content: TextField(
                    controller: amount,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: AppStrings.refillAmount,
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(dialogContext).pop(),
                      child: const Text(AppStrings.cancel),
                    ),
                    FilledButton(
                      onPressed: () =>
                          Navigator.of(dialogContext)
                              .pop(int.tryParse(amount.text)),
                      child: const Text(AppStrings.refill),
                    ),
                  ],
                ),
              );
              amount.dispose();
              if (picked != null && picked > 0 && context.mounted) {
                await context.read<MedicineProvider>().addStock(
                  currentMedicine.id,
                  picked,
                );
              }
            },
            icon: const Icon(Icons.add_box_outlined),
            label: const Text(AppStrings.refillStock),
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
                  title: const Text(AppStrings.deleteMedicineQuestion),
                  content: Text(
                    AppStrings.deleteMedicineConfirmation(currentMedicine.name),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, false),
                      child: const Text(AppStrings.cancel),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: const Text(AppStrings.delete),
                    ),
                  ],
                ),
              );
              if (confirmed == true && context.mounted) {
                await context.read<MedicineProvider>().deleteMedicine(
                  currentMedicine.id,
                );
                if (context.mounted) Navigator.of(context).pop();
              }
            },
            icon: const Icon(Icons.delete_outline),
            label: const Text(AppStrings.deleteMedicine),
          ),
        ],
      ),
    );
  }
}
