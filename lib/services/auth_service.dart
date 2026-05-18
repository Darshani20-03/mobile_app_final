import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';

class AuthService {
  // Check if Firebase is initialized
  bool get _isInitialized {
    try {
      return Firebase.apps.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  FirebaseAuth? get _auth => _isInitialized ? FirebaseAuth.instance : null;

  // Stream of auth state changes
  Stream<User?> get authStateChanges => _auth?.authStateChanges() ?? Stream.value(null);

  // Get current user
  User? get currentUser => _auth?.currentUser;

  // Sign up with email and password
  Future<UserCredential?> signUp(String email, String password) async {
    if (!_isInitialized) return null;
    try {
      return await _auth!.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Sign in with email and password
  Future<UserCredential?> signIn(String email, String password) async {
    if (!_isInitialized) return null;
    try {
      return await _auth!.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Sign out
  Future<void> signOut() async {
    if (_isInitialized) {
      await _auth!.signOut();
    }
  }

  // Password reset
  Future<void> sendPasswordResetEmail(String email) async {
    if (_isInitialized) {
      await _auth!.sendPasswordResetEmail(email: email);
    }
  }
}
