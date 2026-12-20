import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/theme/app_theme.dart';
import '../../theme/app_colors.dart';
import '../../../core/utils/greeting.dart';
import '../../../domain/entities/medicine.dart';
import '../../../domain/entities/dose_record.dart';
import '../../../domain/services/missed_dose_detector.dart';
import '../../../domain/scheduling/dose_schedule.dart';
import '../../../domain/services/stock_calculator.dart';
import '../../../core/app_strings.dart';
import '../../providers/auth_provider.dart';
import '../../providers/medicine_provider.dart';
import '../../providers/dose_history_provider.dart';
import '../../routes.dart';
import '../../widgets/profile_avatar.dart';
import '../../widgets/home_stat_card.dart';
import '../../widgets/sync_status_indicator.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MedicineProvider>();
    final historyProvider = context.watch<DoseHistoryProvider>();
    final auth = context.watch<AuthProvider>();
    final now = DateTime.now();
    final upcoming = _upcomingDoses(provider.medicines, now);
    final nextDose = upcoming.isEmpty ? null : upcoming.first;
    final dailyDoseCount = provider.medicines
        .fold<double>(
          0,
          (total, medicine) =>
              total + const DoseSchedule().dosesPerDayAverage(medicine),
        )
        .round();

    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.appName),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: ProfileAvatar(
              name: auth.name,
              photoUrl: auth.photoUrl,
              radius: 20,
            ),
          ),
          SyncStatusIndicator(
            status: provider.isSyncing || historyProvider.isSyncing
                ? SyncStatus.syncing
                : provider.isOffline || historyProvider.isOffline
                ? SyncStatus.offline
                : !provider.firebaseAvailable
                ? SyncStatus.local
                : SyncStatus.synced,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '${greetingLabelFor(DateTime.now())}${auth.name.trim().isEmpty ? '' : ', ${auth.name.trim().split(' ').first}'}.',
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(
            AppStrings.dashboardSubtitle,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: HomeStatCard(
                  label: AppStrings.medicines,
                  value: '${provider.medicines.length}',
                  icon: Icons.medication_outlined,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: HomeStatCard(
                  label: AppStrings.dailyReminders,
                  value: '$dailyDoseCount',
                  icon: Icons.alarm_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.navy,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.nextDose,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 8),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.lavender,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: nextDose == null
                      ? Text(
                          AppStrings.noUpcomingDose,
                          style: TextStyle(
                            color: AppTheme.navy,
                            fontWeight: FontWeight.w700,
                          ),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              nextDose.medicine.name,
                              style: const TextStyle(
                                color: AppTheme.navy,
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${nextDose.medicine.dosage} · '
                              '${_doseDateLabel(nextDose.scheduledAt, now)} '
                              '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(nextDose.scheduledAt))}',
                              style: const TextStyle(color: AppTheme.navy),
                            ),
                          ],
                        ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(
            upcoming.isEmpty
                ? AppStrings.yourSchedule
                : AppStrings.upcomingReminders,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          if (upcoming.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    const Icon(
                      Icons.medication_outlined,
                      size: 36,
                      color: AppTheme.blue,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      provider.medicines.isEmpty
                          ? AppStrings.noMedicinesAdded
                          : AppStrings.noUpcomingReminders,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      AppStrings.addMedicineReminderHint,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    TextButton.icon(
                      onPressed: () =>
                          Navigator.of(context)
                              .pushNamed(AppRoutes.addMedicine),
                      icon: const Icon(Icons.add),
                      label: Text(AppStrings.addMedicine),
                    ),
                  ],
                ),
              ),
            )
          else
            ...upcoming.map(
              (dose) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppColors.lavender,
                    child: Icon(Icons.alarm, color: AppTheme.blue),
                  ),
                  title: Text(
                    dose.medicine.name,
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Text(
                    '${dose.medicine.dosage} · '
                    '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(dose.scheduledAt))}'
                    '${const StockCalculator().isLowStock(dose.medicine) ? ' · ${AppStrings.lowStock}' : ''}',
                  ),
                  trailing: PopupMenuButton<DoseStatus>(
                    tooltip: AppStrings.doseActions,
                    onSelected: (status) {
                      final record = _toRecord(dose);
                      context.read<DoseHistoryProvider>().setDoseStatus(
                        record.copyWith(status: status),
                      );
                    },
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: DoseStatus.taken,
                        child: Text(AppStrings.markTaken),
                      ),
                      PopupMenuItem(
                        value: DoseStatus.skipped,
                        child: Text(AppStrings.markSkipped),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

typedef _UpcomingDose = ({Medicine medicine, DateTime scheduledAt});

List<_UpcomingDose> _upcomingDoses(List<Medicine> medicines, DateTime now) {
  final doses = <_UpcomingDose>[];
  for (final medicine in medicines) {
    for (final scheduledAt in const DoseSchedule().dosesBetween(
      medicine,
      now,
      now.add(const Duration(days: 2)),
    )) {
      if (scheduledAt.isAfter(now)) {
        doses.add((medicine: medicine, scheduledAt: scheduledAt));
      }
    }
  }
  doses.sort((left, right) => left.scheduledAt.compareTo(right.scheduledAt));
  return doses.take(4).toList();
}

DoseRecord _toRecord(_UpcomingDose dose) => DoseRecord(
  id: doseRecordId(dose.medicine.id, dose.scheduledAt),
  medicineId: dose.medicine.id,
  medicineName: dose.medicine.name,
  dosage: dose.medicine.dosage,
  scheduledAt: dose.scheduledAt,
  status: DoseStatus.taken,
);

String _doseDateLabel(DateTime dose, DateTime now) {
  if (dose.year == now.year && dose.month == now.month && dose.day == now.day) {
    return AppStrings.today;
  }
  return AppStrings.tomorrow;
}
