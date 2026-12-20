// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/foundation.dart'
    show TargetPlatform, debugDefaultTargetPlatformOverride;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

import 'package:medi_reminder/app.dart';
import 'package:medi_reminder/domain/auth/auth_delegate.dart';
import 'package:medi_reminder/presentation/screens/auth/auth_screen.dart';
import 'package:medi_reminder/presentation/providers/auth_provider.dart';
import 'package:medi_reminder/presentation/providers/dose_history_provider.dart';
import 'package:medi_reminder/presentation/providers/medicine_provider.dart';
import 'package:medi_reminder/presentation/providers/settings_provider.dart';

void main() {
  testWidgets('app transitions from splash through onboarding', (tester) async {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    addTearDown(() => debugDefaultTargetPlatformOverride = null);
    final provider = AuthProvider(
      firebaseAvailable: false,
      authDelegate: _SuccessfulResetAuthDelegate(),
    );
    addTearDown(provider.dispose);
    await provider.initialize();

    final medicineProvider = MedicineProvider(firebaseAvailable: false)
      ..connect(provider);
    final historyProvider = DoseHistoryProvider(firebaseAvailable: false)
      ..connect(provider, medicineProvider);
    final settingsProvider = SettingsProvider()..connect(medicineProvider);
    addTearDown(medicineProvider.dispose);
    addTearDown(historyProvider.dispose);
    addTearDown(settingsProvider.dispose);
    await settingsProvider.initialize();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: provider),
          ChangeNotifierProvider.value(value: medicineProvider),
          ChangeNotifierProvider.value(value: historyProvider),
          ChangeNotifierProvider.value(value: settingsProvider),
        ],
        child: const MediReminderApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(seconds: 6));
    await tester.pump();

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.byTooltip('Replay intro'), findsOneWidget);
    await tester.tap(find.text('Forgot password?'));
    await tester.pump(const Duration(milliseconds: 450));
    await tester.enterText(find.byType(TextField).first, 'alex@example.com');
    await tester.tap(find.text('Send reset link'));
    await tester.pump(const Duration(milliseconds: 450));
    expect(find.text('Check your email for the reset link.'), findsOneWidget);
    await tester.tap(find.text('Back to log in'));
    await tester.pump(const Duration(milliseconds: 450));
    expect(find.text('Welcome Back'), findsOneWidget);
  });

  testWidgets('auth intro completes immediately when animations are disabled', (
    tester,
  ) async {
    final provider = AuthProvider(firebaseAvailable: false);
    await provider.initialize();
    addTearDown(provider.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: ChangeNotifierProvider.value(
            value: provider,
            child: const AuthShell(),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Welcome Back'), findsOneWidget);
  });
}

class _SuccessfulResetAuthDelegate implements AuthDelegate {
  @override
  AuthUser? get currentUser => null;

  @override
  Future<AuthResult> createAccount({
    required String name,
    required String email,
    required String password,
  }) async => const AuthResult.failure(AuthFailure.unknown);

  @override
  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async => const AuthResult.failure(AuthFailure.unknown);

  @override
  Future<AuthResult> signInWithGoogle() async =>
      const AuthResult.failure(AuthFailure.unavailable);

  @override
  Future<AuthFailure?> sendPasswordReset(String email) async => null;

  @override
  Future<void> signOut() async {}
}
