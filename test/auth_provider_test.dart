import 'package:flutter_test/flutter_test.dart';
import 'package:medi_reminder/data/auth/demo_auth_delegate.dart';
import 'package:medi_reminder/presentation/providers/auth_provider.dart';

void main() {
  test(
    'auth provider publishes initialization, sign-in, and sign-out state',
    () async {
    final provider = AuthProvider(
      firebaseAvailable: false,
      authDelegate: DemoAuthDelegate(),
    );
    addTearDown(provider.dispose);

    await provider.initialize();
    expect(provider.isLoading, isFalse);
    expect(provider.isSignedIn, isFalse);

    final error = await provider.signIn(
      email: 'alex@example.com',
      password: 'password',
    );
    expect(error, isNull);
    expect(provider.isSignedIn, isTrue);
    expect(provider.userId, 'demo-alex@example.com');
    expect(provider.name, 'alex');

    await provider.signOut();
    expect(provider.isSignedIn, isFalse);
    expect(provider.userId, isNull);
    expect(provider.name, isEmpty);
    },
  );
}
