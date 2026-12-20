import 'package:flutter/foundation.dart';

import '../../data/auth/demo_auth_delegate.dart';
import '../../data/auth/firebase_auth_delegate.dart';
import '../../domain/auth/auth_delegate.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider({
    required this.firebaseAvailable,
    this.firebaseSetupError,
    AuthDelegate? authDelegate,
  }) : _authDelegate = authDelegate ??
           (firebaseAvailable ? FirebaseAuthDelegate() : DemoAuthDelegate());

  final bool firebaseAvailable;
  final String? firebaseSetupError;
  final AuthDelegate _authDelegate;

  bool isLoading = true;
  bool isSignedIn = false;
  String name = '';
  String email = '';
  String? photoUrl;
  String? userId;

  Future<void> initialize() async {
    final user = _authDelegate.currentUser;
    if (user != null) {
      _setUser(user);
      isSignedIn = true;
    }
    isLoading = false;
    notifyListeners();
  }

  Future<String?> signIn({
    required String email,
    required String password,
  }) async {
    final result = await _authDelegate.signIn(
      email: email,
      password: password,
    );
    if (result.failure != null) return _authError(result.failure!);
    final user = result.user;
    if (user == null) return _authError(AuthFailure.unknown);
    _onAuthenticated(user);
    return null;
  }

  Future<String?> createAccount({
    required String name,
    required String email,
    required String password,
  }) async {
    final result = await _authDelegate.createAccount(
      name: name,
      email: email,
      password: password,
    );
    if (result.failure != null) return _authError(result.failure!);
    final user = result.user;
    if (user == null) return _authError(AuthFailure.unknown);
    _onAuthenticated(user);
    return null;
  }

  Future<String?> sendPasswordReset(String email) async {
    final failure = await _authDelegate.sendPasswordReset(email);
    return failure == null ? null : _authError(failure);
  }

  Future<String?> signInWithGoogle() async {
    final result = await _authDelegate.signInWithGoogle();
    if (result.failure != null) return _authError(result.failure!);
    final user = result.user;
    if (user == null) return _authError(AuthFailure.unknown);
    _onAuthenticated(user);
    return null;
  }

  void _onAuthenticated(AuthUser user) {
    _setUser(user);
    isSignedIn = true;
    notifyListeners();
  }

  void _setUser(AuthUser user) {
    userId = user.id;
    name = user.displayName;
    email = user.email;
    photoUrl = user.photoUrl;
  }

  String _authError(AuthFailure error) => switch (error) {
    AuthFailure.invalidEmail => 'Enter a valid email address.',
    AuthFailure.invalidCredentials => 'Email or password is incorrect.',
    AuthFailure.emailAlreadyInUse =>
      'An account already exists for this email.',
    AuthFailure.weakPassword =>
      'Choose a stronger password (at least 6 characters).',
    AuthFailure.network => 'Network error. Check your internet connection.',
    AuthFailure.cancelled => 'Google sign-in was cancelled.',
    AuthFailure.unavailable => firebaseAvailable
        ? 'This sign-in option is not currently available.'
        : 'This feature is available after Firebase is configured.',
    AuthFailure.unknown => 'Authentication failed. Please try again.',
  };

  Future<void> signOut() async {
    await _authDelegate.signOut();
    isSignedIn = false;
    userId = null;
    name = '';
    email = '';
    photoUrl = null;
    notifyListeners();
  }
}
