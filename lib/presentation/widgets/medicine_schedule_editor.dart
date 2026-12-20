import 'package:material_ui/material_ui.dart';

import '../../core/app_strings.dart';
import '../../domain/entities/medicine.dart';

class MedicineScheduleEditor extends StatelessWidget {
  const MedicineScheduleEditor({
    required this.scheduleType,
    required this.interval,
    required this.courseLength,
    required this.unitsPerDose,
    required this.refillDays,
    required this.startDate,
    required this.endDate,
    required this.weekdays,
    required this.onTypeChanged,
    required this.onWeekdayChanged,
    required this.onStartDateChanged,
    required this.onEndDateChanged,
    super.key,
  });

  final ScheduleType scheduleType;
  final TextEditingController interval;
  final TextEditingController courseLength;
  final TextEditingController unitsPerDose;
  final TextEditingController refillDays;
  final DateTime startDate;
  final DateTime? endDate;
  final Set<int> weekdays;
  final ValueChanged<ScheduleType> onTypeChanged;
  final ValueChanged<(int, bool)> onWeekdayChanged;
  final ValueChanged<DateTime> onStartDateChanged;
  final ValueChanged<DateTime?> onEndDateChanged;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      DropdownButtonFormField<ScheduleType>(
        initialValue: scheduleType,
        decoration: InputDecoration(labelText: AppStrings.schedule),
        items:
            [
                  (ScheduleType.daily, AppStrings.daily),
                  (ScheduleType.everyNDays, AppStrings.everyNDays),
                  (ScheduleType.weekdays, AppStrings.selectedWeekdays),
                  (ScheduleType.course, AppStrings.fixedCourse),
                ]
                .map(
                  (item) =>
                      DropdownMenuItem(value: item.$1, child: Text(item.$2)),
                )
                .toList(),
        onChanged: (value) {
          if (value != null) onTypeChanged(value);
        },
      ),
      const SizedBox(height: 10),
      if (scheduleType == ScheduleType.everyNDays)
        TextField(
          controller: interval,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(labelText: AppStrings.intervalDays),
        ),
      if (scheduleType == ScheduleType.weekdays) ...[
        const SizedBox(height: 4),
        Text(AppStrings.selectWeekdays),
        Wrap(
          spacing: 4,
          children:
              [
                AppStrings.mondayShort,
                AppStrings.tuesdayShort,
                AppStrings.wednesdayShort,
                AppStrings.thursdayShort,
                AppStrings.fridayShort,
                AppStrings.saturdayShort,
                AppStrings.sundayShort,
              ].asMap().entries.map((entry) {
                final day = entry.key + 1;
                return FilterChip(
                  label: Text(entry.value),
                  selected: weekdays.contains(day),
                  onSelected: (selected) => onWeekdayChanged((day, selected)),
                );
              }).toList(),
        ),
      ],
      if (scheduleType == ScheduleType.course)
        TextField(
          controller: courseLength,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(labelText: AppStrings.courseLength),
        ),
      const SizedBox(height: 8),
      OutlinedButton.icon(
        onPressed: () async {
          final picked = await showDatePicker(
            context: context,
            initialDate: startDate,
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
          );
          if (picked != null) onStartDateChanged(picked);
        },
        icon: const Icon(Icons.calendar_today),
        label: Text(
          '${AppStrings.startDate}: ${MaterialLocalizations.of(context).formatMediumDate(startDate)}',
        ),
      ),
      if (scheduleType != ScheduleType.course) ...[
        const SizedBox(height: 8),
        OutlinedButton.icon(
          onPressed: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: endDate ?? startDate,
              firstDate: startDate,
              lastDate: DateTime(2100),
            );
            if (picked != null) onEndDateChanged(picked);
          },
          icon: const Icon(Icons.event_available),
          label: Text(
            endDate == null
                ? AppStrings.endDate
                : '${AppStrings.endDate}: ${MaterialLocalizations.of(context).formatMediumDate(endDate!)}',
          ),
        ),
      ],
      const SizedBox(height: 6),
      Text(
        AppStrings.scheduleDateHelp,
        style: Theme.of(context).textTheme.bodySmall,
      ),
      const SizedBox(height: 14),
      TextField(
        controller: unitsPerDose,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: AppStrings.unitsPerDose,
          helperText: AppStrings.unitsPerDoseHelp,
          helperMaxLines: 2,
        ),
      ),
      const SizedBox(height: 12),
      TextField(
        controller: refillDays,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: AppStrings.refillThresholdDays,
          helperText: AppStrings.refillThresholdDaysHelp,
          helperMaxLines: 2,
        ),
      ),
    ],
  );
}
