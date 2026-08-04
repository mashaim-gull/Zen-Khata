library;

import '../../../../../../core/error/failures.dart';
import '../entities/profile_entity.dart';

/// Contract for all authentication operations.
/// Implemented in the data layer; consumed by providers.
abstract interface class AuthRepository {
  /// Initiates an OTP sign-in/sign-up flow.
  /// Sends an OTP to [email].
  Future<Failure?> signInWithOtp({
    required String email,
  });

  /// Verifies the OTP received on the user's email.
  /// On success, establishes a Supabase session.
  Future<Failure?> verifyOtp({
    required String email,
    required String token,
  });

  /// Signs the current user out.
  Future<void> signOut();

  /// Fetches the profile for the currently authenticated user.
  /// Returns null if not authenticated.
  Future<ProfileEntity?> getCurrentProfile();

  /// Re-sends OTP to [email].
  Future<Failure?> resendOtp({required String email});
}
