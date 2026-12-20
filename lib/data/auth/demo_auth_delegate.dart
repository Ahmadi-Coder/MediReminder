import '../../domain/auth/auth_delegate.dart';

class DemoAuthDelegate implements AuthDelegate {
  AuthUser? _currentUser;

  @override
  AuthUser? get currentUser => _currentUser;

  @override
  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    _currentUser = AuthUser(
      id: 'demo-${email.trim().toLowerCase()}',
      email: email.trim(),
      displayName: email.trim().split('@').first,
    );
    return AuthResult.success(_currentUser!);
  }

  @override
  Future<AuthResult> createAccount({
    required String name,
    required String email,
    required String password,
  }) async {
    _currentUser = AuthUser(
      id: 'demo-${email.trim().toLowerCase()}',
      email: email.trim(),
      displayName: name.trim(),
    );
    return AuthResult.success(_currentUser!);
  }

  @override
  Future<AuthResult> signInWithGoogle() async =>
      const AuthResult.failure(AuthFailure.unavailable);

  @override
  Future<AuthFailure?> sendPasswordReset(String email) async =>
      AuthFailure.unavailable;

  @override
  Future<void> signOut() async {
    _currentUser = null;
  }
}
