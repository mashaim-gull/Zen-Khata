/// failures.dart
///
/// Sealed failure hierarchy used across all layers of Zen Khata.
///
/// Pattern: every repository / use-case returns `Either`-style results.
/// Presentation layer maps Failure → a user-readable message via
/// [Failure.message], then shows it in a SnackBar / error widget.

library;

import 'package:flutter/foundation.dart';

/// Base class for all domain-layer failures.
@immutable
sealed class Failure {
  const Failure({required this.message, this.code});

  /// Human-readable description shown to the user (after localisation).
  final String message;

  /// Optional error code (HTTP status, Supabase error code, etc.).
  final String? code;

  @override
  String toString() => '$runtimeType(message: $message, code: $code)';
}

// ── Network / Server ─────────────────────────────────────────────────────────

/// The device is offline or the server is unreachable.
final class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'No internet connection. Please check your network.',
    super.code,
  });
}

/// The Supabase / remote API returned a non-200 error.
final class ServerFailure extends Failure {
  const ServerFailure({
    required super.message,
    super.code,
  });
}

// ── Database ───────────────────────────────────────────────────────────────────

/// A failure originating from the database or remote data source.
final class DatabaseFailure extends Failure {
  const DatabaseFailure({
    required super.message,
    super.code,
  });
}

// ── Auth ─────────────────────────────────────────────────────────────────────

/// Authentication errors (wrong password, expired session, etc.).
final class AuthFailure extends Failure {
  const AuthFailure({
    required super.message,
    super.code,
  });
}

/// The user's KYC has not been approved yet — they cannot perform this action.
final class KycNotApprovedFailure extends Failure {
  const KycNotApprovedFailure({
    super.message =
        'Your ID verification is pending. Please wait for approval before '
            'performing this action.',
    super.code,
  });
}

// ── Local Cache ───────────────────────────────────────────────────────────────

/// Reading from / writing to the local Hive cache failed.
final class CacheFailure extends Failure {
  const CacheFailure({
    super.message = 'Failed to read local data. Please restart the app.',
    super.code,
  });
}

// ── Validation ────────────────────────────────────────────────────────────────

/// Form / business-rule validation failed.
/// [fields] maps field names to their individual error messages.
final class ValidationFailure extends Failure {
  const ValidationFailure({
    super.message = 'Please correct the errors and try again.',
    super.code,
    this.fields = const {},
  });

  final Map<String, String> fields;
}

// ── ML Kit / OCR ─────────────────────────────────────────────────────────────

/// ML Kit text recognition returned no usable data.
final class OcrFailure extends Failure {
  const OcrFailure({
    super.message =
        'Could not read the ID card. Please retake the photo in good lighting.',
    super.code,
  });
}

/// Face detection / liveness check failed.
final class LivenessFailure extends Failure {
  const LivenessFailure({
    super.message =
        'Liveness check failed. Please follow the on-screen instructions.',
    super.code,
  });
}

// ── Storage ───────────────────────────────────────────────────────────────────

/// File upload / download from Supabase Storage failed.
final class StorageFailure extends Failure {
  const StorageFailure({
    super.message = 'File upload failed. Please try again.',
    super.code,
  });
}

// ── Permissions ───────────────────────────────────────────────────────────────

/// A required OS permission was denied by the user.
final class PermissionFailure extends Failure {
  const PermissionFailure({
    required super.message,
    super.code,
  });
}
