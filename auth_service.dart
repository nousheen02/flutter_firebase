import 'package:firebase_auth/firebase_auth.dart';

/// Wraps [FirebaseAuth] so screens stay thin and errors are mapped to readable messages.
class AuthService {
  AuthService({FirebaseAuth? firebaseAuth}) : _authOverride = firebaseAuth;

  /// Injected mock for tests; otherwise resolved lazily so [Firebase.initializeApp] runs first.
  final FirebaseAuth? _authOverride;

  FirebaseAuth get _auth => _authOverride ?? FirebaseAuth.instance;

  /// Emits when sign-in state changes (login, logout, token refresh).
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  User? get currentUser => _auth.currentUser;

  /// Signup — same as calling:
  /// `await FirebaseAuth.instance.createUserWithEmailAndPassword(email: email, password: password)`
  Future<UserCredential> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    final auth = _authOverride ?? FirebaseAuth.instance;
    return auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  /// Login — same as calling:
  /// `await FirebaseAuth.instance.signInWithEmailAndPassword(email: email, password: password)`
  Future<UserCredential> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final auth = _authOverride ?? FirebaseAuth.instance;
    return auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> signOut() => _auth.signOut();

  /// Maps [FirebaseAuthException] codes to user-facing strings for SnackBars.
  static String mapAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No account found for this email.';
      case 'wrong-password':
        return 'Incorrect password. Try again.';
      case 'invalid-email':
        return 'That email address looks invalid.';
      case 'user-disabled':
        return 'This account has been disabled.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait and try again.';
      case 'email-already-in-use':
        return 'An account already exists with this email.';
      case 'weak-password':
        return 'Password is too weak. Use at least 6 characters.';
      case 'invalid-credential':
        return 'Email or password is incorrect.';
      case 'network-request-failed':
        return 'Network error. Check your connection.';
      default:
        return e.message?.isNotEmpty == true
            ? e.message!
            : 'Something went wrong (${e.code}).';
    }
  }
}
