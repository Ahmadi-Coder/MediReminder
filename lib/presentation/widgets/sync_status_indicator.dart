import 'package:material_ui/material_ui.dart';

import '../../core/app_strings.dart';

enum SyncStatus { syncing, offline, local, synced }

class SyncStatusIndicator extends StatelessWidget {
  const SyncStatusIndicator({required this.status, super.key});

  final SyncStatus status;

  String get _message => switch (status) {
    SyncStatus.syncing => AppStrings.syncing,
    SyncStatus.offline => AppStrings.offline,
    SyncStatus.local => AppStrings.localOnly,
    SyncStatus.synced => AppStrings.synced,
  };

  @override
  Widget build(BuildContext context) => Tooltip(
    message: _message,
    child: Padding(
      padding: const EdgeInsetsDirectional.symmetric(horizontal: 8),
      child: Icon(
        switch (status) {
          SyncStatus.syncing => Icons.sync,
          SyncStatus.offline => Icons.cloud_off_outlined,
          SyncStatus.local => Icons.phone_android_outlined,
          SyncStatus.synced => Icons.cloud_done_outlined,
        },
        size: 20,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    ),
  );
}
