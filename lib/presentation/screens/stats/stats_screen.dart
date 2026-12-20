import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../../../core/app_strings.dart';
import '../../../domain/entities/medicine.dart';
import '../../../domain/services/adherence_calculator.dart';
import '../../providers/dose_history_provider.dart';
import '../../providers/medicine_provider.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  int days = 7;
  static const _calculator = AdherenceCalculator();

  @override
  Widget build(BuildContext context) {
    final medicines = context.watch<MedicineProvider>().medicines;
    final records = context.watch<DoseHistoryProvider>().records;
    final summary = _calculator.calculate(
      medicines: medicines,
      records: records,
      now: DateTime.now(),
      days: days,
    );
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.statistics)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SegmentedButton<int>(
            segments: [
              ButtonSegment(value: 7, label: Text(AppStrings.lastSevenDays)),
              ButtonSegment(value: 30, label: Text(AppStrings.lastThirtyDays)),
            ],
            selected: {days},
            onSelectionChanged: (value) => setState(() => days = value.first),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Expanded(
                    child: _metric(
                      context,
                      AppStrings.adherence,
                      _formatPercent(context, summary.percentage),
                    ),
                  ),
                  Expanded(
                    child: _metric(
                      context,
                      AppStrings.currentStreak,
                      AppStrings.streakDays(summary.currentStreak),
                    ),
                  ),
                  Expanded(
                    child: _metric(
                      context,
                      AppStrings.bestStreak,
                      AppStrings.streakDays(summary.bestStreak),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsDirectional.only(top: 12),
            child: Text(AppStrings.adherenceFormula),
          ),
          const SizedBox(height: 16),
          Text(AppStrings.dailyAdherence, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          SizedBox(
            height: 140,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var index = 0; index < summary.dailyPercentages.length; index++)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 6),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(_formatPercent(context, summary.dailyPercentages[index])),
                          const SizedBox(height: 4),
                          Container(
                            width: 18,
                            height: 90 * summary.dailyPercentages[index].clamp(0.04, 1),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text('${index + 1}'),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(AppStrings.perMedicine, style: Theme.of(context).textTheme.titleMedium),
          for (final medicine in medicines)
            _medicineMetric(context, medicine, summary),
          const SizedBox(height: 12),
          Text(AppStrings.perWeekday, style: Theme.of(context).textTheme.titleMedium),
          for (final entry in summary.perWeekdayPercentages.entries)
            ListTile(
              dense: true,
              title: Text(_weekdayName(entry.key)),
              trailing: Text(_formatPercent(context, entry.value)),
            ),
          if (medicines.isEmpty)
            Padding(
              padding: EdgeInsets.all(20),
              child: Text(AppStrings.statsEmpty, textAlign: TextAlign.center),
            ),
        ],
      ),
    );
  }

  Widget _metric(BuildContext context, String label, String value) => Column(
    children: [
      Text(value, style: Theme.of(context).textTheme.titleLarge),
      Text(label, textAlign: TextAlign.center),
    ],
  );

  Widget _medicineMetric(
    BuildContext context,
    Medicine medicine,
    AdherenceSummary summary,
  ) => ListTile(
    title: Text(medicine.name),
    trailing: Text(_formatPercent(context, summary.perMedicinePercentages[medicine.id] ?? 0)),
  );

  String _formatPercent(BuildContext context, double value) =>
      NumberFormat.percentPattern(Localizations.localeOf(context).toString())
          .format(value);

  String _weekdayName(int weekday) => [
    AppStrings.monday,
    AppStrings.tuesday,
    AppStrings.wednesday,
    AppStrings.thursday,
    AppStrings.friday,
    AppStrings.saturday,
    AppStrings.sunday,
  ][weekday - 1];
}
