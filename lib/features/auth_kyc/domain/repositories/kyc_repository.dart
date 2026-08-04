library;

import '../../../../../../core/error/failures.dart';

/// Contract for KYC document operations.
abstract interface class KycRepository {
  /// Uploads [imageBytes] to Supabase Storage under the user's uid folder.
  /// Returns the storage path on success or a [Failure].
  Future<(String?, Failure?)> uploadKycImage({
    required List<int> imageBytes,
    required String fileName,
  });

  /// Creates a kyc_submissions row in Supabase and updates profiles.kyc_status.
  Future<Failure?> submitKyc({
    required String fullNameExtracted,
    required String cnicNumber,
    required String frontImagePath,
    required String backImagePath,
    required String selfieImagePath,
    required bool isBusiness,
    String? businessName,
    String? businessType,
    String? businessCategory,
    String? address,
  });
}
