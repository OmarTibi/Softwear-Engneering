/// Client-side validation rules for the account forms.
///
/// Supabase Auth remains the final authority; these rules only give fast,
/// clear feedback. Registration password rule (Sprint 1 plan, section 4):
/// at least 8 characters, at least one number, at least one uppercase letter.
class Validators {
  const Validators._();

  static const int minPasswordLength = 8;

  static final RegExp _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static final RegExp _digit = RegExp(r'[0-9]');
  static final RegExp _upperCase = RegExp(r'[A-Z]');

  static String? email(String? value) {
    final String text = value?.trim() ?? '';
    if (text.isEmpty) {
      return 'Please enter your email.';
    }
    if (!_emailPattern.hasMatch(text)) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  /// Rule applied when creating an account.
  static String? newPassword(String? value) {
    final String text = value ?? '';
    if (text.isEmpty) {
      return 'Please enter a password.';
    }
    if (text.length < minPasswordLength) {
      return 'Password must be at least $minPasswordLength characters.';
    }
    if (!text.contains(_digit)) {
      return 'Password must contain at least one number.';
    }
    if (!text.contains(_upperCase)) {
      return 'Password must contain at least one uppercase letter.';
    }
    return null;
  }

  /// Sign-in only requires that something was typed.
  static String? existingPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password.';
    }
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'Please confirm your password.';
    }
    if (value != password) {
      return 'Passwords do not match.';
    }
    return null;
  }
}
