import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/app_strings.dart';
import '../../providers/medicine_provider.dart';
import '../../routes.dart';
import '../../widgets/medicine_tile.dart';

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
            (medicine) => MedicineTile(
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
