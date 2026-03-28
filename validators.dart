/// Form validation helpers for email and password fields.
class Validators {
  Validators._();

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  /// Returns null if valid, otherwise an error message.
  static String? email(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) {
      return 'Please enter your email';
    }
    if (!_emailRegex.hasMatch(v)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  /// Minimum length for passwords (Firebase default weak-password threshold is 6).
  static const int minPasswordLength = 6;

  static String? password(String? value) {
    final v = value ?? '';
    if (v.isEmpty) {
      return 'Please enter your password';
    }
    if (v.length < minPasswordLength) {
      return 'Password must be at least $minPasswordLength characters';
    }
    return null;
  }

  /// Sign-up: confirm password matches.
  static String? confirmPassword(String? value, String password) {
    final v = value ?? '';
    if (v.isEmpty) {
      return 'Please confirm your password';
    }
    if (v != password) {
      return 'Passwords do not match';
    }
    return null;
  }
}
