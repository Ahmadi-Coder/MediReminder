import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../theme/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/app_logo.dart';
import '../auth/auth_screen.dart';
import '../home/main_shell.dart';
import 'firebase_setup_screen.dart';

class StartupFlow extends StatelessWidget {
  const StartupFlow({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AuthProvider>();
    final Widget destination;
    final String stateKey;
    if (provider.isLoading) {
      stateKey = 'loading';
      destination = const Scaffold(
        backgroundColor: AppColors.royalBlue,
        body: Center(child: AppLogo(size: 72)),
      );
    } else if (provider.firebaseSetupError != null) {
      stateKey = 'setup';
      destination = FirebaseSetupScreen(message: provider.firebaseSetupError!);
    } else if (provider.isSignedIn) {
      stateKey = 'home';
      destination = const MainShell();
    } else {
      stateKey = 'auth';
      destination = const AuthShell();
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 260),
      child: KeyedSubtree(key: ValueKey(stateKey), child: destination),
    );
  }
}
