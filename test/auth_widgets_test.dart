import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:medi_reminder/presentation/widgets/auth_widgets.dart';

void main() {
  testWidgets('password field visibility button toggles obscuring', (
    tester,
  ) async {
    final controller = TextEditingController();
    addTearDown(controller.dispose);
    var visible = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => AuthTextField(
              controller: controller,
              label: 'Password',
              icon: Icons.lock_outline,
              passwordField: true,
              obscureText: !visible,
              onToggleVisibility: () => setState(() => visible = !visible),
            ),
          ),
        ),
      ),
    );

    expect(
      tester.widget<TextField>(find.byType(TextField)).obscureText,
      isTrue,
    );
    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();

    expect(
      tester.widget<TextField>(find.byType(TextField)).obscureText,
      isFalse,
    );
    expect(find.byTooltip('Hide password'), findsOneWidget);
  });

  testWidgets('loading primary button is disabled', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: PrimaryButton(
            label: 'Continue',
            loading: true,
            onPressed: null,
          ),
        ),
      ),
    );

    expect(
      tester.widget<FilledButton>(find.byType(FilledButton)).onPressed,
      isNull,
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('social provider button stays disabled without a callback', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SocialButtonRow(
            providers: [
              SocialProviderOption(
                name: 'Google',
                icon: Icons.g_mobiledata,
                onPressed: null,
              ),
            ],
          ),
        ),
      ),
    );

    expect(
      tester.widget<OutlinedButton>(find.byType(OutlinedButton)).onPressed,
      isNull,
    );
    expect(find.text('Google'), findsOneWidget);
  });
}
