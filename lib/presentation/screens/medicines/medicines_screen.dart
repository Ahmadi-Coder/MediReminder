import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/app_strings.dart';
import '../../../domain/entities/medicine.dart';
import '../../providers/medicine_provider.dart';
import '../../routes.dart';

class MedicinesScreen extends StatelessWidget {
  const MedicinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MedicineProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.myMedicines)),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppTheme.lime,
        foregroundColor: AppTheme.navy,
        onPressed: () => Navigator.of(context).pushNamed(AppRoutes.addMedicine),
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: AppStrings.searchMedicine,
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...provider.medicines.map(
            (medicine) => _MedicineTile(
              medicine: medicine,
              onTap: () => Navigator.of(context)
                  .pushNamed(AppRoutes.medicineDetails, arguments: medicine),
            ),
          ),
        ],
      ),
    );
  }
}

class MedicineTile extends StatelessWidget {
  const MedicineTile({required this.medicine, this.onTap});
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
        trailing: Text(
          AppStrings.medicinesRemaining(medicine.stock),
          style: const TextStyle(color: AppTheme.muted, fontSize: 12),
        ),
      ),
    );
  }
}
