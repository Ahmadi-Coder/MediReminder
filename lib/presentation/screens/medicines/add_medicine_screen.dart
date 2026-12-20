import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../../../core/utils/dose_time.dart';
import '../../../core/app_strings.dart';
import '../../../domain/entities/medicine.dart';
import '../../providers/medicine_provider.dart';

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
  String type = AppStrings.tablet;
  String frequency = AppStrings.onceDaily;
  final times = <String>[const DoseTime(hour: 8, minute: 0).toStorageString()];

  @override
  void initState() {
    super.initState();
    name = TextEditingController(text: widget.medicine?.name);
    dosage = TextEditingController(text: widget.medicine?.dosage);
    stock = TextEditingController(text: widget.medicine?.stock.toString());
    notes = TextEditingController(text: widget.medicine?.notes);
    if (widget.medicine != null) {
      type = widget.medicine!.type;
      frequency = widget.medicine!.frequency;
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
            decoration: const InputDecoration(labelText: AppStrings.medicineName),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: type,
            decoration: const InputDecoration(labelText: AppStrings.type),
            items: [
                  AppStrings.tablet,
                  AppStrings.capsule,
                  AppStrings.syrup,
                  AppStrings.injection,
                ]
                .map(
                  (value) => DropdownMenuItem(value: value, child: Text(value)),
                )
                .toList(),
            onChanged: (value) => setState(() => type = value!),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: dosage,
                  decoration: const InputDecoration(labelText: AppStrings.dosage),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: stock,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: AppStrings.stock),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: frequency,
            decoration: const InputDecoration(labelText: AppStrings.frequency),
            items:
                [
                      AppStrings.onceDaily,
                      AppStrings.twiceDaily,
                      AppStrings.threeTimesDaily,
                      AppStrings.morning,
                      AppStrings.night,
                    ]
                    .map(
                      (value) =>
                          DropdownMenuItem(value: value, child: Text(value)),
                    )
                    .toList(),
            onChanged: (value) => setState(() => frequency = value!),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              const Expanded(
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
                label: const Text(AppStrings.addTime),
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
            decoration: const InputDecoration(labelText: AppStrings.notesOptional),
            maxLines: 2,
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: saving
                ? null
                : () async {
                    if (name.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(AppStrings.enterMedicineNameError),
                        ),
                      );
                      return;
                    }
                    setState(() => saving = true);
                    final medicine = Medicine(
                      id:
                          widget.medicine?.id ??
                          DateTime.now().millisecondsSinceEpoch.toString(),
                      name: name.text.trim(),
                      dosage: dosage.text.trim().isEmpty
                          ? AppStrings.asPrescribed
                          : dosage.text.trim(),
                      type: type,
                      frequency: frequency,
                      stock: int.tryParse(stock.text) ?? 0,
                      times: times,
                      notes: notes.text.trim(),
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
                                error.toString().replaceFirst('Bad state: ', ''),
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
                    isEdit ? AppStrings.updateMedicine : AppStrings.saveMedicine,
                  ),
          ),
        ],
      ),
    );
  }
}
