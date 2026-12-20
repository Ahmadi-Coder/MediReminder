import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/data/auth/demo_auth_delegate.dart';
import 'package:medi_reminder/domain/auth/auth_delegate.dart';

void main() {
  group('DemoAuthDelegate', () {
    test('creates a local user without persisting credentials', () async {
      final delegate = DemoAuthDelegate();

      final result = await delegate.createAccount(
        name: '  Alex Example ',
        email: '  alex@example.com ',
        password: 'not-persisted',
      );

      expect(result.failure, isNull);
      expect(result.user?.displayName, 'Alex Example');
      expect(result.user?.email, 'alex@example.com');
      expect(delegate.currentUser, result.user);
    });

    test('reports remote-only actions as unavailable', () async {
      final delegate = DemoAuthDelegate();

      expect(
        await delegate.sendPasswordReset('alex@example.com'),
        AuthFailure.unavailable,
      );
      expect(
        (await delegate.signInWithGoogle()).failure,
        AuthFailure.unavailable,
      );
    });

    test('clears the local session on sign out', () async {
      final delegate = DemoAuthDelegate();
      await delegate.signIn(email: 'alex@example.com', password: 'password');

      await delegate.signOut();

      expect(delegate.currentUser, isNull);
    });
  });
}
