library;

import '../../domain/entities/profile_entity.dart';

/// JSON-serializable model that maps to the `profiles` Supabase table.
class ProfileModel {
  const ProfileModel({
    required this.id,
    required this.fullName,
    this.phone,
    this.email,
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
  final String role;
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

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
        id: json['id'] as String,
        fullName: (json['full_name'] as String?) ?? '',
        phone: json['phone'] as String?,
        email: json['email'] as String?,
        role: (json['role'] as String?) ?? 'user',
        kycStatus: (json['kyc_status'] as String?) ?? 'not_submitted',
        kycRejectionReason: json['kyc_rejection_reason'] as String?,
        isBlocked: (json['is_blocked'] as bool?) ?? false,
        biometricEnabled: (json['biometric_enabled'] as bool?) ?? false,
        isBusiness: (json['is_business'] as bool?) ?? false,
        businessName: json['business_name'] as String?,
        businessType: json['business_type'] as String?,
        businessCategory: json['business_category'] as String?,
        address: json['address'] as String?,
        createdAt: DateTime.parse(json['created_at'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'full_name': fullName,
        'phone': phone,
        'email': email,
        'role': role,
        'kyc_status': kycStatus,
        'kyc_rejection_reason': kycRejectionReason,
        'is_blocked': isBlocked,
        'biometric_enabled': biometricEnabled,
        'is_business': isBusiness,
        'business_name': businessName,
        'business_type': businessType,
        'business_category': businessCategory,
        'address': address,
        'created_at': createdAt.toIso8601String(),
      };

  ProfileEntity toEntity() => ProfileEntity(
        id: id,
        fullName: fullName,
        phone: phone,
        email: email,
        role: role,
        kycStatus: kycStatus,
        kycRejectionReason: kycRejectionReason,
        isBlocked: isBlocked,
        biometricEnabled: biometricEnabled,
        isBusiness: isBusiness,
        businessName: businessName,
        businessType: businessType,
        businessCategory: businessCategory,
        address: address,
        createdAt: createdAt,
      );
}
