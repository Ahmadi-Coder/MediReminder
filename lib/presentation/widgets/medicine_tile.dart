import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';
import '../../domain/entities/medicine.dart';
import '../../domain/services/stock_calculator.dart';
import '../../core/app_strings.dart';

class MedicineTile extends StatelessWidget {
  const MedicineTile({required this.medicine, this.onTap, super.key});
  final Medicine medicine;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: const Color(0xFFEFE8FF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.medication, color: Color(0xFF7048E8)),
        ),
        title: Text(
          medicine.name,
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
        subtitle: Text('${medicine.dosage} · ${medicine.frequency}'),
        trailing: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              AppStrings.medicinesRemaining(medicine.stock),
              style: const TextStyle(color: AppTheme.muted, fontSize: 12),
            ),
            if (const StockCalculator().isLowStock(medicine))
              const Text(
                AppStrings.lowStock,
                style: TextStyle(color: Colors.deepOrange, fontSize: 11),
              ),
          ],
        ),
      ),
    );
  }
}
