/// admin_repository.dart
///
/// Abstract interface for all admin operations. Backed by
/// [AdminRepositoryImpl] in the data layer.

library;

import '../../../../../../core/error/failures.dart';
import '../entities/kyc_submission_entity.dart';

/// Platform-wide stats shown on the admin dashboard.
class PlatformStats {
  const PlatformStats({
    required this.totalUsers,
    required this.pendingKyc,
    required this.approvedKyc,
    required this.blockedUsers,
  });

  final int totalUsers;
  final int pendingKyc;
  final int approvedKyc;
  final int blockedUsers;
}

abstract class AdminRepository {
  // ── KYC submissions ────────────────────────────────────────────────────────

  /// Fetches KYC submissions filtered by [status] ('pending', 'approved',
  /// 'rejected'). Joins `profiles` for user name/email.
  Future<(List<KycSubmissionEntity>, Failure?)> fetchKycSubmissions({
    required String status,
  });

  /// Returns a signed URL for a storage object in `kyc-documents`.
  /// Expires in 60 seconds. Returns null on any permission error so the
  /// UI can show a distinguishable "couldn't load" state.
  Future<String?> getSignedImageUrl(String storagePath);

  /// Approves a KYC submission — updates both `kyc_submissions.status`
  /// and `profiles.kyc_status` for [userId].
  Future<Failure?> approveKyc({
    required String submissionId,
    required String userId,
  });

  /// Rejects a KYC submission and sets the rejection reason on the profile.
  Future<Failure?> rejectKyc({
    required String submissionId,
    required String userId,
    required String reason,
  });

  // ── User management ────────────────────────────────────────────────────────

  /// Paginated read of all profiles. Optionally filtered by [search]
  /// (matches full_name or email) and [kycStatus].
  Future<(List<Map<String, dynamic>>, Failure?)> fetchAllUsers({
    String? search,
    String? kycStatus,
    int page = 0,
    int pageSize = 20,
  });

  /// Blocks or unblocks a user by setting `profiles.is_blocked`.
  Future<Failure?> setUserBlocked({
    required String userId,
    required bool blocked,
  });

  // ── Platform statistics ────────────────────────────────────────────────────

  Future<(PlatformStats?, Failure?)> fetchPlatformStats();

  // ── Businesses ─────────────────────────────────────────────────────────────

  /// Paginated read of all businesses across the platform.
  Future<(List<Map<String, dynamic>>, Failure?)> fetchAllBusinesses({
    String? search,
    int page = 0,
    int pageSize = 20,
  });

  // ── Transactions ───────────────────────────────────────────────────────────

  /// Paginated read of all global transactions.
  Future<(List<Map<String, dynamic>>, Failure?)> fetchAllTransactions({
    String? search,
    int page = 0,
    int pageSize = 20,
  });

  // ── App Settings ───────────────────────────────────────────────────────────

  /// Get all app settings
  Future<(Map<String, String>, Failure?)> getAppSettings();

  /// Update a specific app setting
  Future<Failure?> updateAppSetting({
    required String key,
    required String value,
  });

  // ── Announcements ──────────────────────────────────────────────────────────

  /// Create a new global announcement
  Future<Failure?> postAnnouncement({
    required String title,
    required String body,
    String targetAudience = 'all',
    required String sentBy,
  });
}
