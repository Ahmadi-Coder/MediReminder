import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../auth/auth_screen.dart';
import '../home/main_shell.dart';
import 'firebase_setup_screen.dart';
import 'onboarding_screen.dart';
import 'splash_screen.dart';

class StartupFlow extends StatefulWidget {
  const StartupFlow({super.key});

  @override
  State<StartupFlow> createState() => _StartupFlowState();
}

class _StartupFlowState extends State<StartupFlow> {
  int stage = 0;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AuthProvider>();
    if (provider.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (provider.firebaseSetupError != null) {
      return FirebaseSetupScreen(message: provider.firebaseSetupError!);
    }

    if (provider.isSignedIn) return const MainShell();

    return switch (stage) {
      0 => SplashScreen(onNext: () => setState(() => stage = 1)),
      1 => OnboardingScreen(onNext: () => setState(() => stage = 2)),
      2 => AuthScreen(onNext: () => setState(() => stage = 3)),
      _ => AuthScreen(onNext: () => setState(() => stage = 2)),
    };
  }
}
