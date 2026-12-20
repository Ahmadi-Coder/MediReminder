import 'package:material_ui/material_ui.dart';

import '../../../core/app_strings.dart';

class BatteryHelpScreen extends StatelessWidget {
  const BatteryHelpScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(AppStrings.batteryHelp)),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Icon(
          Icons.battery_saver_outlined,
          size: 48,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 16),
        Text(AppStrings.batteryHelpIntro),
        const SizedBox(height: 20),
        _HelpStep(number: '1', text: AppStrings.batteryHelpStepOne),
        _HelpStep(number: '2', text: AppStrings.batteryHelpStepTwo),
        _HelpStep(number: '3', text: AppStrings.batteryHelpStepThree),
      ],
    ),
  );
}

class _HelpStep extends StatelessWidget {
  const _HelpStep({required this.number, required this.text});

  final String number;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Card(
      child: ListTile(
        leading: CircleAvatar(child: Text(number)),
        title: Text(text),
        isThreeLine: true,
      ),
    ),
  );
}
