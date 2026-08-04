library;

/// Immutable domain entity representing a user profile.
/// This is the single source of truth used across all app layers.
class ProfileEntity {
  const ProfileEntity({
    required this.id,
    required this.fullName,
    required this.phone,
    required this.email,
    required this.role,
    required this.kycStatus,
    this.kycRejectionReason,
    required this.isBlocked,
    required this.biometricEnabled,
    required this.isBusiness,
    this.businessName,
    this.businessType,
    this.businessCategory,
    this.address,
    required this.createdAt,
  });

  final String id;
  final String fullName;
  final String? phone;
  final String? email;
  /// 'user' or 'admin'
  final String role;
  /// 'not_submitted' | 'pending' | 'approved' | 'rejected' | 'resubmit'
  final String kycStatus;
  final String? kycRejectionReason;
  final bool isBlocked;
  final bool biometricEnabled;
  final bool isBusiness;
  final String? businessName;
  final String? businessType;
  final String? businessCategory;
  final String? address;
  final DateTime createdAt;

  bool get isAdmin => role == 'admin';
  bool get kycApproved => kycStatus == 'approved';
}
