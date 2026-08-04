/// settings_profile_update_unit_test.dart
///
/// Unit tests for settings profile update validation logic.
/// Tests the business rules (name not empty, phone format) without
/// hitting Supabase.

library;

import 'package:flutter_test/flutter_test.dart';

// ── Standalone validation function (extracted logic from settings screen) ─────

/// Returns null if valid, or an error message.
String? validateProfileUpdate({
  required String fullName,
  required String? phone,
}) {
  if (fullName.trim().isEmpty) {
    return 'Full name cannot be empty.';
  }
  if (phone != null && phone.trim().isNotEmpty) {
    // Simple Pakistan phone validation: starts with 03 or +923, 11 digits total.
    final cleaned = phone.trim().replaceAll(RegExp(r'[\s\-]'), '');
    final localPattern = RegExp(r'^03\d{9}$');
    final intlPattern = RegExp(r'^\+923\d{9}$');
    if (!localPattern.hasMatch(cleaned) && !intlPattern.hasMatch(cleaned)) {
      return 'Enter a valid mobile number (e.g. 03001234567).';
    }
  }
  return null;
}

// ── Tests ─────────────────────────────────────────────────────────────────────

void main() {
  group('Settings Profile Update Validation Unit Tests', () {
    test('1. Valid name with no phone passes', () {
      final result = validateProfileUpdate(fullName: 'Ali Khan', phone: null);
      expect(result, isNull);
    });

    test('2. Empty name fails', () {
      final result = validateProfileUpdate(fullName: '', phone: null);
      expect(result, contains('cannot be empty'));
    });

    test('3. Whitespace-only name fails', () {
      final result = validateProfileUpdate(fullName: '   ', phone: null);
      expect(result, contains('cannot be empty'));
    });

    test('4. Valid local format phone (03xxxxxxxxx) passes', () {
      final result = validateProfileUpdate(
          fullName: 'Ahmed', phone: '03001234567');
      expect(result, isNull);
    });

    test('5. Valid international format phone (+923xxxxxxxxx) passes', () {
      final result = validateProfileUpdate(
          fullName: 'Ahmed', phone: '+923001234567');
      expect(result, isNull);
    });

    test('6. Invalid phone format fails', () {
      final result = validateProfileUpdate(
          fullName: 'Ahmed', phone: '12345');
      expect(result, contains('valid mobile'));
    });

    test('7. Empty string phone is treated as no phone (skips validation)',
        () {
      final result = validateProfileUpdate(fullName: 'Ahmed', phone: '');
      expect(result, isNull);
    });

    test('8. Name with just spaces and invalid phone — name error takes priority',
        () {
      final result = validateProfileUpdate(
          fullName: '   ', phone: 'bad-phone');
      expect(result, contains('cannot be empty'));
    });
  });
}
