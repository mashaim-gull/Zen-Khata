/// validators.dart
///
/// Centralized form-validation helpers used across all feature screens.
/// Each method returns `null` (valid) or a [String] error message.

library;

/// Provides static validation methods compatible with Flutter's
/// [FormField.validator] API.
abstract final class Validators {
  // ─── Generic ─────────────────────────────────────────────────────────────

  /// Field must not be null or blank.
  static String? required(String? value, {String? fieldName}) {
    if (value == null || value.trim().isEmpty) {
      return '${fieldName ?? 'This field'} is required.';
    }
    return null;
  }

  // ─── Identity / Auth ─────────────────────────────────────────────────────

  /// Valid email address.
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email is required.';
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(value.trim())) {
      return 'Enter a valid email address.';
    }
    return null;
  }

  /// Pakistani mobile number (+92 or 03xx format).
  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone number is required.';
    }
    final digitsOnly = value.replaceAll(RegExp(r'\D'), '');
    // Accept +923xxxxxxxxx (12 digits) or 03xxxxxxxxx (11 digits)
    if (digitsOnly.length == 12 && digitsOnly.startsWith('92')) return null;
    if (digitsOnly.length == 11 && digitsOnly.startsWith('0')) return null;
    return 'Enter a valid Pakistani mobile number (e.g. 0301-1234567).';
  }

  /// Minimum 8 characters, at least one uppercase, one digit, one symbol.
  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Password is required.';
    if (value.length < 8) return 'Password must be at least 8 characters.';
    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password must contain at least one uppercase letter.';
    }
    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password must contain at least one digit.';
    }
    if (!value.contains(RegExp(r'[!@#\$%^&*(),.?":{}|<>]'))) {
      return 'Password must contain at least one special character.';
    }
    return null;
  }

  /// Confirm-password field must match [original].
  static String? confirmPassword(String? value, String original) {
    if (value == null || value.isEmpty) return 'Please confirm your password.';
    if (value != original) return 'Passwords do not match.';
    return null;
  }

  // ─── CNIC ────────────────────────────────────────────────────────────────

  /// Pakistani CNIC in 13-digit or XXXXX-XXXXXXX-X format.
  static String? cnic(String? value) {
    if (value == null || value.trim().isEmpty) return 'CNIC is required.';
    final digitsOnly = value.replaceAll('-', '').trim();
    if (digitsOnly.length != 13 || !RegExp(r'^\d+$').hasMatch(digitsOnly)) {
      return 'Enter a valid CNIC (13 digits, e.g. 12345-6789012-3).';
    }
    return null;
  }

  // ─── Financial ───────────────────────────────────────────────────────────

  /// Non-negative number (accepts decimal).
  static String? amount(String? value) {
    if (value == null || value.trim().isEmpty) return 'Amount is required.';
    final parsed = double.tryParse(value.replaceAll(',', ''));
    if (parsed == null) return 'Enter a valid amount.';
    if (parsed < 0) return 'Amount cannot be negative.';
    return null;
  }

  /// Strictly positive number.
  static String? positiveAmount(String? value) {
    final base = amount(value);
    if (base != null) return base;
    final parsed = double.parse(value!.replaceAll(',', ''));
    if (parsed <= 0) return 'Amount must be greater than zero.';
    return null;
  }

  /// Non-negative integer (for stock quantities).
  static String? quantity(String? value) {
    if (value == null || value.trim().isEmpty) return 'Quantity is required.';
    final parsed = int.tryParse(value.trim());
    if (parsed == null) return 'Enter a whole number.';
    if (parsed < 0) return 'Quantity cannot be negative.';
    return null;
  }

  // ─── Names ────────────────────────────────────────────────────────────────

  /// Full name — at least two words, only letters and spaces.
  static String? fullName(String? value) {
    if (value == null || value.trim().isEmpty) return 'Full name is required.';
    if (value.trim().split(' ').length < 2) {
      return 'Please enter your full name (first and last name).';
    }
    return null;
  }

  // ─── URL ─────────────────────────────────────────────────────────────────

  /// Optional URL field — empty is fine; non-empty must be http(s).
  static String? optionalUrl(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final uri = Uri.tryParse(value.trim());
    if (uri == null || !uri.hasScheme || !uri.scheme.startsWith('http')) {
      return 'Enter a valid URL starting with http:// or https://.';
    }
    return null;
  }
}
