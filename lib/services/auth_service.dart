// lib/services/auth_service.dart
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  AuthService._();
  static final instance = AuthService._();

  final _auth = FirebaseAuth.instance;

  Stream<User?> get authState => _auth.authStateChanges();
  User? get currentUser => _auth.currentUser;

  Future<UserCredential> signUp({
    required String email,
    required String password,
    String? fullName,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    if (fullName != null && fullName.trim().isNotEmpty) {
      await cred.user!.updateDisplayName(fullName.trim());
    }

    return cred;
  }

  Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> sendPasswordReset(String email) {
    return _auth.sendPasswordResetEmail(email: email);
  }

  Future<void> signOut() => _auth.signOut();

  String parseError(Object e) {
    if (e is FirebaseAuthException) {
      switch (e.code) {
        case 'user-not-found':
          return 'User not found.';
        case 'wrong-password':
          return 'Password wrong.';
        case 'email-already-in-use':
          return 'Email already in use.';
        case 'weak-password':
          return 'Password must have at least 6 characters.';
        case 'invalid-email':
          return 'Email invalid.';
      }
      return e.message ?? 'Error authentification.';
    }
    return 'Something wrong.';
  }
}
