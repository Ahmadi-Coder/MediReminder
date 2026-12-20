import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../../../core/app_strings.dart';
import '../../providers/dose_history_provider.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DoseHistoryProvider>();
    final records = [...provider.records]
      ..sort((left, right) => right.scheduledAt.compareTo(left.scheduledAt));
    return Scaffold(
      appBar: AppBar(title: const Text('History')),
      body: records.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.history,
                      size: 48,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'No dose history yet',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'When you take a dose, tap Taken on its alarm and it '
                      'will be saved here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final record in records)
                  Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.check_circle,
                        color: Color(0xFF1F9D55),
                      ),
                      title: Text(
                        record.medicineName,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                      subtitle: Text(
                        '${record.dosage} · '
                        '${MaterialLocalizations.of(context).formatMediumDate(record.scheduledAt)} · '
                        '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(record.scheduledAt))}',
                      ),
                      trailing: Text(record.status),
                    ),
                  ),
              ],
            ),
    );
  }
}
