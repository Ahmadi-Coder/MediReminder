import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';

import '../../domain/auth/auth_delegate.dart';

class FirebaseAuthDelegate implements AuthDelegate {
  FirebaseAuthDelegate({FirebaseAuth? firebaseAuth, GoogleSignIn? googleSignIn})
    : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
      _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;
  bool _googleSignInInitialized = false;

  @override
  AuthUser? get currentUser {
    final user = _firebaseAuth.currentUser;
    return user == null ? null : _mapUser(user);
  }

  @override
  Future<AuthResult> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final result = await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = result.user;
      return user == null
          ? const AuthResult.failure(AuthFailure.unknown)
          : AuthResult.success(_mapUser(user));
    } on FirebaseAuthException catch (error) {
      return AuthResult.failure(_mapFirebaseError(error));
    }
  }

  @override
  Future<AuthResult> createAccount({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final result = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = result.user;
      if (user == null) return const AuthResult.failure(AuthFailure.unknown);
      await user.updateDisplayName(name.trim());
      await user.reload();
      return AuthResult.success(_mapUser(_firebaseAuth.currentUser ?? user));
    } on FirebaseAuthException catch (error) {
      return AuthResult.failure(_mapFirebaseError(error));
    }
  }

  @override
  Future<AuthResult> signInWithGoogle() async {
    try {
      if (kIsWeb) {
        final result = await _firebaseAuth.signInWithPopup(
          GoogleAuthProvider(),
        );
        final user = result.user;
        return user == null
            ? const AuthResult.failure(AuthFailure.unknown)
            : AuthResult.success(_mapUser(user));
      }

      if (!_googleSignInInitialized) {
        await _googleSignIn.initialize();
        _googleSignInInitialized = true;
      }
      final account = await _googleSignIn.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null || idToken.isEmpty) {
        return const AuthResult.failure(AuthFailure.unknown);
      }
      final credential = GoogleAuthProvider.credential(idToken: idToken);
      final result = await _firebaseAuth.signInWithCredential(credential);
      final user = result.user;
      return user == null
          ? const AuthResult.failure(AuthFailure.unknown)
          : AuthResult.success(_mapUser(user));
    } on GoogleSignInException catch (error) {
      return AuthResult.failure(
        error.code == GoogleSignInExceptionCode.canceled
            ? AuthFailure.cancelled
            : AuthFailure.unknown,
      );
    } on FirebaseAuthException catch (error) {
      return AuthResult.failure(_mapFirebaseError(error));
    }
  }

  @override
  Future<AuthFailure?> sendPasswordReset(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
      return null;
    } on FirebaseAuthException catch (error) {
      return _mapFirebaseError(error);
    }
  }

  @override
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
    if (_googleSignInInitialized) await _googleSignIn.signOut();
  }

  static AuthUser _mapUser(User user) => AuthUser(
    id: user.uid,
    email: user.email ?? '',
    displayName: user.displayName?.trim().isNotEmpty == true
        ? user.displayName!
        : user.email?.split('@').first ?? 'MediReminder User',
    photoUrl: user.photoURL,
  );

  static AuthFailure _mapFirebaseError(FirebaseAuthException error) =>
      switch (error.code) {
        'invalid-email' => AuthFailure.invalidEmail,
        'user-not-found' ||
        'wrong-password' ||
        'invalid-credential' => AuthFailure.invalidCredentials,
        'email-already-in-use' => AuthFailure.emailAlreadyInUse,
        'weak-password' => AuthFailure.weakPassword,
        'network-request-failed' => AuthFailure.network,
        _ => AuthFailure.unknown,
      };
}
