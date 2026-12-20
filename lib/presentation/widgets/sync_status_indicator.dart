import 'package:material_ui/material_ui.dart';

import '../../core/app_strings.dart';

class SyncStatusIndicator extends StatelessWidget {
  const SyncStatusIndicator({required this.syncing, super.key});

  final bool syncing;

  @override
  Widget build(BuildContext context) => Tooltip(
    message: syncing ? AppStrings.syncing : AppStrings.synced,
    child: Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 8),
      child: Icon(
        syncing ? Icons.sync : Icons.cloud_done_outlined,
        size: 20,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    ),
  );
}
