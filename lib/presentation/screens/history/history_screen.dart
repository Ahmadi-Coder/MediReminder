import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/app_strings.dart';
import '../../../domain/entities/dose_record.dart';
import '../../theme/app_colors.dart';
import '../../providers/dose_history_provider.dart';

enum _HistoryFilter { all, taken, missed, skipped }

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  _HistoryFilter filter = _HistoryFilter.all;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DoseHistoryProvider>();
    final records = [...provider.records]
      ..sort((left, right) => right.scheduledAt.compareTo(left.scheduledAt));
    final filtered = records
        .where(
          (record) => switch (filter) {
            _HistoryFilter.all => true,
            _HistoryFilter.taken => record.status == DoseStatus.taken,
            _HistoryFilter.missed => record.status == DoseStatus.missed,
            _HistoryFilter.skipped => record.status == DoseStatus.skipped,
          },
        )
        .toList();
    return Scaffold(
      appBar: AppBar(title: Text(AppStrings.history)),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 12, 4),
            child: Row(
              children: [
                for (final item in _HistoryFilter.values)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      label: Text(_label(item)),
                      selected: filter == item,
                      onSelected: (_) => setState(() => filter = item),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(28),
                      child: Text(
                        records.isEmpty
                            ? AppStrings.noDoseHistory
                            : AppStrings.noMatchingDoseHistory,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      for (var index = 0; index < filtered.length; index++) ...[
                        if (index == 0 ||
                            !_sameDay(
                              filtered[index - 1].scheduledAt,
                              filtered[index].scheduledAt,
                            ))
                          Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                              4,
                              12,
                              4,
                              8,
                            ),
                            child: Text(
                              _dateGroup(filtered[index].scheduledAt),
                              style: Theme.of(context).textTheme.titleSmall,
                            ),
                          ),
                        _recordTile(filtered[index]),
                      ],
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  String _label(_HistoryFilter value) => switch (value) {
    _HistoryFilter.all => AppStrings.statusAll,
    _HistoryFilter.taken => AppStrings.statusTaken,
    _HistoryFilter.missed => AppStrings.statusMissed,
    _HistoryFilter.skipped => AppStrings.statusSkipped,
  };

  bool _sameDay(DateTime left, DateTime right) =>
      left.year == right.year &&
      left.month == right.month &&
      left.day == right.day;

  String _dateGroup(DateTime value) {
    final today = DateTime.now();
    final date = DateTime(value.year, value.month, value.day);
    final todayDate = DateTime(today.year, today.month, today.day);
    if (date == todayDate) return AppStrings.today;
    if (date == todayDate.subtract(const Duration(days: 1))) {
      return AppStrings.yesterday;
    }
    return MaterialLocalizations.of(context).formatMediumDate(value);
  }

  Widget _recordTile(DoseRecord record) {
    final (icon, color) = switch (record.status) {
      DoseStatus.taken => (Icons.check_circle, const Color(0xFF1F9D55)),
      DoseStatus.missed => (Icons.error_outline, const Color(0xFFD63939)),
      DoseStatus.skipped => (Icons.skip_next, AppColors.indigo),
      DoseStatus.unknown => (
        Icons.help_outline,
        Theme.of(context).colorScheme.outline,
      ),
    };
    final canAct = record.status != DoseStatus.unknown;
    return Card(
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(record.medicineName),
        subtitle: Text(
          '${record.dosage} · '
          '${MaterialLocalizations.of(context).formatMediumDate(record.scheduledAt)} · '
          '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(record.scheduledAt))}'
          '${record.skipReason == null ? '' : ' · ${record.skipReason}'}',
        ),
        trailing: canAct
            ? PopupMenuButton<DoseStatus>(
                tooltip: AppStrings.doseActions,
                onSelected: (status) => _changeStatus(record, status),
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
              )
            : Text(record.status.storageValue),
      ),
    );
  }

  Future<void> _changeStatus(DoseRecord record, DoseStatus status) async {
    final provider = context.read<DoseHistoryProvider>();
    String? reason;
    if (status == DoseStatus.skipped) {
      reason = await showDialog<String>(
        context: context,
        builder: (context) => SimpleDialog(
          title: Text(AppStrings.skipReason),
          children: [
            for (final value in [
              AppStrings.reasonSideEffects,
              AppStrings.reasonRanOut,
              AppStrings.reasonDoctorAdvised,
            ])
              SimpleDialogOption(
                onPressed: () => Navigator.pop(context, value),
                child: Text(value),
              ),
            SimpleDialogOption(
              onPressed: () => Navigator.pop(context, ''),
              child: Text(AppStrings.noReason),
            ),
          ],
        ),
      );
      if (!mounted || reason == null) return;
    }
    await provider.setDoseStatus(
      record.copyWith(
        status: status,
        skipReason: reason,
        clearSkipReason: status != DoseStatus.skipped,
      ),
      skipReason: reason,
    );
  }
}
