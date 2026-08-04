/// exceptions.dart
///
/// Raw exception types thrown inside data-layer implementations (datasources,
/// repositories).  These are caught and converted into [Failure] subclasses
/// before reaching the domain / presentation layer, so the UI never sees a
/// raw exception.

library;

/// Thrown when a Supabase API call returns an error.
class ServerException implements Exception {
  const ServerException({required this.message, this.code});

  final String message;
  final String? code;

  @override
  String toString() => 'ServerException(message: $message, code: $code)';
}

/// Thrown when reading from / writing to a Hive box fails.
class CacheException implements Exception {
  const CacheException({
    this.message = 'Local cache operation failed.',
  });

  final String message;

  @override
  String toString() => 'CacheException(message: $message)';
}

/// Thrown when the device is offline and a network call is attempted.
class NetworkException implements Exception {
  const NetworkException({
    this.message = 'Device is offline.',
  });

  final String message;

  @override
  String toString() => 'NetworkException(message: $message)';
}

/// Thrown when Supabase Auth raises an error.
class AuthException implements Exception {
  const AuthException({required this.message, this.code});

  final String message;
  final String? code;

  @override
  String toString() => 'AuthException(message: $message, code: $code)';
}

/// Thrown when ML Kit text recognition cannot extract useful text.
class OcrException implements Exception {
  const OcrException({
    this.message = 'OCR failed to extract text from the image.',
  });

  final String message;
}

/// Thrown when the liveness detection challenge fails or times out.
class LivenessException implements Exception {
  const LivenessException({
    this.message = 'Liveness check did not pass.',
  });

  final String message;
}

/// Thrown when a Supabase Storage upload/download fails.
class StorageException implements Exception {
  const StorageException({required this.message});

  final String message;

  @override
  String toString() => 'StorageException(message: $message)';
}
