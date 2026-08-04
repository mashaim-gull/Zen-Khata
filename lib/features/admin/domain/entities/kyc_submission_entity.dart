/// kyc_submission_entity.dart
///
/// Immutable domain entity representing one KYC submission row,
/// enriched with a denormalised user email/name join from `profiles`.

library;

class KycSubmissionEntity {
  const KycSubmissionEntity({
    required this.id,
    required this.userId,
    required this.fullNameExtracted,
    required this.cnicNumber,
    required this.frontImagePath,
    required this.backImagePath,
    required this.selfiePath,
    required this.status,
    required this.submittedAt,
    this.rejectionReason,
    this.userEmail,
    this.userName,
  });

  final String id;
  final String userId;

  /// Name extracted from CNIC during submission.
  final String fullNameExtracted;

  /// CNIC stored as plain-text in MVP (see kyc_remote_datasource comment).
  final String cnicNumber;

  /// Supabase storage path inside `kyc-documents` bucket.
  final String frontImagePath;
  final String backImagePath;
  final String selfiePath;

  /// 'pending' | 'approved' | 'rejected' | 'resubmit'
  final String status;

  final DateTime submittedAt;

  /// Populated when status == 'rejected'.
  final String? rejectionReason;

  /// Denormalised from `profiles` join.
  final String? userEmail;
  final String? userName;

  bool get isPending => status == 'pending';
  bool get isApproved => status == 'approved';
  bool get isRejected => status == 'rejected' || status == 'resubmit';
}
