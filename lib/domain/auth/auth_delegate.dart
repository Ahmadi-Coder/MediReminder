enum AuthFailure {
  invalidEmail,
  invalidCredentials,
  emailAlreadyInUse,
  weakPassword,
  network,
  cancelled,
  unavailable,
  unknown,
}

class AuthUser {
  const AuthUser({
    required this.id,
    required this.email,
    required this.displayName,
    this.photoUrl,
  });

  final String id;
  final String email;
  final String displayName;
  final String? photoUrl;
}

class AuthResult {
  const AuthResult.success(this.user) : failure = null;
  const AuthResult.failure(this.failure) : user = null;

  final AuthUser? user;
  final AuthFailure? failure;
}

abstract interface class AuthDelegate {
  AuthUser? get currentUser;

  Future<AuthResult> signIn({required String email, required String password});

  Future<AuthResult> createAccount({
    required String name,
    required String email,
    required String password,
  });

  Future<AuthResult> signInWithGoogle();

  Future<AuthFailure?> sendPasswordReset(String email);

  Future<void> signOut();
}
