import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/utils/dose_time.dart';
import '../../../core/app_strings.dart';
import '../../../domain/entities/medicine.dart';
import '../../providers/medicine_provider.dart';
import '../../widgets/medicine_schedule_editor.dart';

class AddMedicineScreen extends StatefulWidget {
  const AddMedicineScreen({super.key, this.medicine});
  final Medicine? medicine;

  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  bool saving = false;
  late final TextEditingController name;
  late final TextEditingController dosage;
  late final TextEditingController stock;
  late final TextEditingController notes;
  late final TextEditingController interval;
  late final TextEditingController courseLength;
  late final TextEditingController unitsPerDose;
  late final TextEditingController refillDays;
  String type = 'tablet';
  ScheduleType scheduleType = ScheduleType.daily;
  DateTime startDate = DateTime.now();
  DateTime? endDate;
  final weekdays = <int>{};
  final times = <String>[const DoseTime(hour: 8, minute: 0).toStorageString()];

  @override
  void initState() {
    super.initState();
    name = TextEditingController(text: widget.medicine?.name);
    dosage = TextEditingController(text: widget.medicine?.dosage);
    stock = TextEditingController(text: widget.medicine?.stock.toString());
    notes = TextEditingController(text: widget.medicine?.notes);
    interval = TextEditingController(text: '2');
    courseLength = TextEditingController(text: '7');
    unitsPerDose = TextEditingController(text: '1');
    refillDays = TextEditingController(text: '3');
    if (widget.medicine != null) {
      type = switch (widget.medicine!.type.toLowerCase()) {
        'tablet' => 'tablet',
        'capsule' => 'capsule',
        'syrup' => 'syrup',
        'injection' => 'injection',
        _ => widget.medicine!.type,
      };
      scheduleType = widget.medicine!.scheduleType;
      startDate = widget.medicine!.startDate;
      endDate = widget.medicine!.endDate;
      interval.text = widget.medicine!.intervalDays.toString();
      courseLength.text = (widget.medicine!.courseDays ?? 7).toString();
      unitsPerDose.text = widget.medicine!.unitsPerDose.toString();
      refillDays.text = widget.medicine!.refillThresholdDays.toString();
      weekdays.addAll(widget.medicine!.weekdays);
      times
        ..clear()
        ..addAll(
          widget.medicine!.times.map(
            (value) =>
                DoseTime.fromStorageString(value)?.toStorageString() ?? value,
          ),
        );
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  String _scheduleSummary(DateTime? until) {
    final weekdayLabels = [
      AppStrings.mondayShort,
      AppStrings.tuesdayShort,
      AppStrings.wednesdayShort,
      AppStrings.thursdayShort,
      AppStrings.fridayShort,
      AppStrings.saturdayShort,
      AppStrings.sundayShort,
    ];
    final base = switch (scheduleType) {
      ScheduleType.daily => AppStrings.daily,
      ScheduleType.everyNDays => AppStrings.scheduleEveryDays(
        int.tryParse(interval.text) ?? 2,
      ),
      ScheduleType.weekdays =>
        weekdays.map((day) => weekdayLabels[day - 1]).join(', '),
      ScheduleType.course => AppStrings.courseDaysSummary(
        int.tryParse(courseLength.text) ?? 7,
      ),
    };
    final timeLabels = times
        .map((time) {
          final parsed = DoseTime.fromStorageString(time);
          return parsed == null
              ? time
              : MaterialLocalizations.of(context).formatTimeOfDay(
                  TimeOfDay(hour: parsed.hour, minute: parsed.minute),
                );
        })
        .join(', ');
    final end = until == null
        ? ''
        : ' · ${AppStrings.endDate}: ${MaterialLocalizations.of(context).formatMediumDate(until)}';
    return '$base · $timeLabels$end';
  }

  @override
  void dispose() {
    name.dispose();
    dosage.dispose();
    stock.dispose();
    notes.dispose();
    interval.dispose();
    courseLength.dispose();
    unitsPerDose.dispose();
    refillDays.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.medicine != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? AppStrings.editMedicine : AppStrings.addMedicine),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: name,
            decoration: InputDecoration(
              labelText: AppStrings.medicineName,
            ),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: type,
            decoration: InputDecoration(labelText: AppStrings.type),
            items: [
              ('tablet', AppStrings.tablet),
              ('capsule', AppStrings.capsule),
              ('syrup', AppStrings.syrup),
              ('injection', AppStrings.injection),
              if (!const {'tablet', 'capsule', 'syrup', 'injection'}
                  .contains(type))
                (type, type),
            ].map((item) => DropdownMenuItem(
              value: item.$1,
              child: Text(item.$2),
            )).toList(),
            onChanged: (value) => setState(() => type = value!),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: dosage,
                  decoration: InputDecoration(
                    labelText: AppStrings.dosage,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: stock,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: AppStrings.stock,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          MedicineScheduleEditor(
            scheduleType: scheduleType,
            interval: interval,
            courseLength: courseLength,
            unitsPerDose: unitsPerDose,
            refillDays: refillDays,
            startDate: startDate,
            endDate: endDate,
            weekdays: weekdays,
            onTypeChanged: (value) => setState(() => scheduleType = value),
            onWeekdayChanged: (change) => setState(() {
              if (change.$2) {
                weekdays.add(change.$1);
              } else {
                weekdays.remove(change.$1);
              }
            }),
            onStartDateChanged: (value) => setState(() => startDate = value),
            onEndDateChanged: (value) => setState(() => endDate = value),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: Text(
                  AppStrings.reminderTimes,
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
              TextButton.icon(
                onPressed: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (!mounted) return;
                  if (picked == null) return;
                  final stored = DoseTime(
                    hour: picked.hour,
                    minute: picked.minute,
                  ).toStorageString();
                  if (!times.contains(stored)) {
                    setState(() => times.add(stored));
                  }
                },
                icon: const Icon(Icons.add, size: 18),
                label: Text(AppStrings.addTime),
              ),
            ],
          ),
          Wrap(
            spacing: 8,
            children: times.map((time) {
              final parsed = DoseTime.fromStorageString(time);
              final label = parsed == null
                  ? time
                  : MaterialLocalizations.of(context).formatTimeOfDay(
                      TimeOfDay(hour: parsed.hour, minute: parsed.minute),
                      alwaysUse24HourFormat: false,
                    );
              return InputChip(
                label: Text(label),
                onDeleted: times.length == 1
                    ? null
                    : () => setState(() => times.remove(time)),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: notes,
            decoration: InputDecoration(
              labelText: AppStrings.notesOptional,
            ),
            maxLines: 2,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: saving
                ? null
                : () async {
                    if (name.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(AppStrings.enterMedicineNameError),
                        ),
                      );
                      return;
                    }
                    final intervalValue = int.tryParse(interval.text) ?? 0;
                    final courseValue = int.tryParse(courseLength.text) ?? 0;
                    if (scheduleType == ScheduleType.everyNDays &&
                        intervalValue < 2) {
                      _showError(AppStrings.scheduleIntervalError);
                      return;
                    }
                    if (scheduleType == ScheduleType.weekdays &&
                        weekdays.isEmpty) {
                      _showError(AppStrings.scheduleSelectWeekdayError);
                      return;
                    }
                    if (scheduleType == ScheduleType.course &&
                        courseValue < 1) {
                      _showError(AppStrings.courseLength);
                      return;
                    }
                    if (endDate != null && endDate!.isBefore(startDate)) {
                      _showError(AppStrings.scheduleInvalidDateRange);
                      return;
                    }
                    setState(() => saving = true);
                    final computedEnd = scheduleType == ScheduleType.course
                        ? DateTime(
                            startDate.year,
                            startDate.month,
                            startDate.day + courseValue - 1,
                          )
                        : endDate;
                    final medicine = Medicine(
                      id:
                          widget.medicine?.id ??
                          DateTime.now().millisecondsSinceEpoch.toString(),
                      name: name.text.trim(),
                      dosage: dosage.text.trim().isEmpty
                          ? AppStrings.asPrescribed
                          : dosage.text.trim(),
                      type: type,
                      frequency: _scheduleSummary(computedEnd),
                      stock: int.tryParse(stock.text) ?? 0,
                      times: times,
                      notes: notes.text.trim(),
                      scheduleType: scheduleType,
                      intervalDays: scheduleType == ScheduleType.everyNDays
                          ? intervalValue
                          : 1,
                      weekdays: weekdays.toList()..sort(),
                      startDate: startDate,
                      endDate: computedEnd,
                      courseDays: scheduleType == ScheduleType.course
                          ? courseValue
                          : null,
                      unitsPerDose: (int.tryParse(unitsPerDose.text) ?? 1)
                          .clamp(1, 100000),
                      refillThresholdDays: (int.tryParse(refillDays.text) ?? 3)
                          .clamp(0, 365),
                    );
                    final provider = context.read<MedicineProvider>();
                    final messenger = ScaffoldMessenger.of(context);
                    try {
                      final warning = isEdit
                          ? await provider.updateMedicine(medicine)
                          : await provider.addMedicine(medicine);
                      if (context.mounted) {
                        Navigator.of(context).pop();
                        if (warning != null) {
                          messenger.showSnackBar(
                            SnackBar(content: Text(warning)),
                          );
                        }
                      }
                    } catch (error) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              AppStrings.saveMedicineFailed(
                                error.toString().replaceFirst(
                                  'Bad state: ',
                                  '',
                                ),
                              ),
                            ),
                          ),
                        );
                      }
                    } finally {
                      if (context.mounted) setState(() => saving = false);
                    }
                  },
            child: saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    isEdit
                        ? AppStrings.updateMedicine
                        : AppStrings.saveMedicine,
                  ),
          ),
        ],
      ),
    );
  }
}
