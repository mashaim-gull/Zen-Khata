/// admin_remote_datasource.dart
///
/// All raw Supabase calls for admin operations.
///
/// ── RLS pre-requisites ────────────────────────────────────────────────────
/// These queries will silently return empty results (not errors) if the
/// correct RLS policies are missing. Before testing, verify in the Supabase
/// Dashboard → Authentication → Policies:
///
///   Table: kyc_submissions
///   Policy: "Admin full access"
///     USING: (SELECT role FROM profiles WHERE id = auth.uid()) = 'admin'
///
///   Table: profiles
///   Policy: "Admin read all profiles"
///     USING: (SELECT role FROM profiles WHERE id = auth.uid()) = 'admin'
///
/// Storage bucket: kyc-documents
///   Policy: "Admin signed URL"
///     Allow createSignedUrl for role = 'admin'
/// ─────────────────────────────────────────────────────────────────────────

library;

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../../../core/error/exceptions.dart' hide StorageException;
import '../../domain/entities/kyc_submission_entity.dart';
import '../../domain/repositories/admin_repository.dart';

class AdminRemoteDataSource {
  const AdminRemoteDataSource(this._client);
  final SupabaseClient _client;

  // ── KYC Submissions ───────────────────────────────────────────────────────

  Future<List<KycSubmissionEntity>> fetchKycSubmissions({
    required String status,
  }) async {
    try {
      // Note: Supabase JS-style join — requires FK relationship configured.
      // Falls back gracefully if join columns are null.
      final rows = await _client
          .from('kyc_submissions')
          .select('*, profiles!user_id(full_name, email)')
          .eq('status', status)
          .order('created_at', ascending: false);

      return rows.map((row) {
        final profile = row['profiles'] as Map<String, dynamic>?;
        return KycSubmissionEntity(
          id: row['id'] as String,
          userId: row['user_id'] as String,
          fullNameExtracted:
              (row['full_name_extracted'] as String?) ?? 'Unknown',
          cnicNumber: (row['cnic_number_encrypted'] as String?) ?? '',
          frontImagePath: (row['front_image_path'] as String?) ?? '',
          backImagePath: (row['back_image_path'] as String?) ?? '',
          selfiePath: (row['selfie_image_path'] as String?) ?? '',
          status: row['status'] as String,
          submittedAt: DateTime.parse(
              row['created_at'] as String? ??
                  DateTime.now().toIso8601String()),
          rejectionReason: row['rejection_reason'] as String?,
          userEmail: profile?['email'] as String?,
          userName: profile?['full_name'] as String?,
        );
      }).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: 'KYC fetch failed: ${e.message}');
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// Returns a 60-second signed URL. Returns null (never throws) so the
  /// UI can distinguish "couldn't load — check storage permissions" from
  /// "still loading".
  Future<String?> getSignedImageUrl(String storagePath) async {
    if (storagePath.isEmpty) return null;
    try {
      final url = await _client.storage
          .from('kyc-documents')
          .createSignedUrl(storagePath, 60);
      return url;
    } catch (_) {
      // Permission error or network failure — return null for explicit
      // "couldn't load" state in UI.
      return null;
    }
  }

  Future<void> approveKyc({
    required String submissionId,
    required String userId,
  }) async {
    try {
      await _client
          .from('kyc_submissions')
          .update({'status': 'approved'})
          .eq('id', submissionId);
      await _client
          .from('profiles')
          .update({'kyc_status': 'approved', 'kyc_rejection_reason': null})
          .eq('id', userId);
    } on PostgrestException catch (e) {
      throw ServerException(message: 'Approve failed: ${e.message}');
    }
  }

  Future<void> rejectKyc({
    required String submissionId,
    required String userId,
    required String reason,
  }) async {
    try {
      await _client
          .from('kyc_submissions')
          .update({'status': 'rejected', 'rejection_reason': reason})
          .eq('id', submissionId);
      await _client
          .from('profiles')
          .update({
            'kyc_status': 'rejected',
            'kyc_rejection_reason': reason,
          })
          .eq('id', userId);
    } on PostgrestException catch (e) {
      throw ServerException(message: 'Reject failed: ${e.message}');
    }
  }

  // ── User Management ───────────────────────────────────────────────────────

  Future<List<Map<String, dynamic>>> fetchAllUsers({
    String? search,
    String? kycStatus,
    int page = 0,
    int pageSize = 20,
  }) async {
    try {
      // Build query: apply optional filter BEFORE order/range.
      var filterQuery = _client
          .from('profiles')
          .select(
              'id, full_name, email, kyc_status, is_blocked, business_name, role, created_at');

      final filtered = (kycStatus != null && kycStatus.isNotEmpty)
          ? filterQuery.eq('kyc_status', kycStatus)
          : filterQuery;

      final rows = await filtered
          .order('created_at', ascending: false)
          .range(page * pageSize, (page + 1) * pageSize - 1);

      if (search != null && search.isNotEmpty) {
        final lc = search.toLowerCase();
        return rows.where((r) {
          final name = ((r['full_name'] as String?) ?? '').toLowerCase();
          final email = ((r['email'] as String?) ?? '').toLowerCase();
          return name.contains(lc) || email.contains(lc);
        }).toList();
      }
      return rows;
    } on PostgrestException catch (e) {
      throw ServerException(message: 'Users fetch failed: ${e.message}');
    }
  }

  Future<void> setUserBlocked({
    required String userId,
    required bool blocked,
  }) async {
    try {
      await _client
          .from('profiles')
          .update({'is_blocked': blocked})
          .eq('id', userId);
    } on PostgrestException catch (e) {
      throw ServerException(message: 'Block/unblock failed: ${e.message}');
    }
  }

  // ── Platform Stats ────────────────────────────────────────────────────────

  Future<PlatformStats> fetchPlatformStats() async {
    try {
      // Fetch minimal columns and use list length as count.
      final totalRows = await _client.from('profiles').select('id');
      final pendingRows = await _client
          .from('profiles')
          .select('id')
          .eq('kyc_status', 'pending');
      final approvedRows = await _client
          .from('profiles')
          .select('id')
          .eq('kyc_status', 'approved');
      final blockedRows = await _client
          .from('profiles')
          .select('id')
          .eq('is_blocked', true);

      return PlatformStats(
        totalUsers: totalRows.length,
        pendingKyc: pendingRows.length,
        approvedKyc: approvedRows.length,
        blockedUsers: blockedRows.length,
      );
    } on PostgrestException catch (e) {
      throw ServerException(message: 'Stats fetch failed: ${e.message}');
    }
  }
}
