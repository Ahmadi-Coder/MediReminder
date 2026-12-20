import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_theme.dart';

class DetailTile extends StatelessWidget {
  const DetailTile({required this.label, required this.value, super.key});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(
          label,
          style: const TextStyle(color: AppTheme.muted, fontSize: 12),
        ),
        trailing: Text(
          value,
          style: const TextStyle(fontWeight: FontWeight.w400),
        ),
      ),
    );
  }
}
