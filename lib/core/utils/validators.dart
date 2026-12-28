/// Form validation helpers shared by login, registration and profile forms.
class Validators {
  Validators._();

  static String? name(String? value) {
    final String v = (value ?? '').trim();
    if (v.isEmpty) return 'Please enter your full name.';
    if (v.length < 2) return 'Name must be at least 2 characters.';
    if (!RegExp(r"^[A-Za-z\u00C0-\u024F .'-]+$").hasMatch(v)) {
      return 'Name can only contain letters, spaces, apostrophes and hyphens.';
    }
    return null;
  }

  static String? email(String? value) {
    final String v = (value ?? '').trim();
    if (v.isEmpty) return 'Please enter your email address.';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v)) {
      return 'Enter a valid email, like name@example.com.';
    }
    return null;
  }

  static String? password(String? value) {
    final String v = value ?? '';
    if (v.isEmpty) return 'Please enter your password.';
    if (v.length < 8) return 'Password must be at least 8 characters.';
    if (!RegExp(r'[A-Za-z]').hasMatch(v) || !RegExp(r'\d').hasMatch(v)) {
      return 'Use at least one letter and one number.';
    }
    return null;
  }

  static String? loginPassword(String? value) {
    final String v = value ?? '';
    if (v.isEmpty) return 'Please enter your password.';
    if (v.length < 6) return 'Password is too short.';
    return null;
  }

  static String? confirmPassword(String? value, String original) {
    final String v = value ?? '';
    if (v.isEmpty) return 'Please re-enter your password.';
    if (v != original) return 'Passwords do not match.';
    return null;
  }

  static String? phoneOptional(String? value) {
    final String v = (value ?? '').trim();
    if (v.isEmpty) return null;
    if (!RegExp(r'^[0-9+\-\s]{7,16}$').hasMatch(v)) {
      return 'Enter a valid phone number (7–16 digits).';
    }
    return null;
  }
}
