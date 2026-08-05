/// admin_kyc_action_unit_test.dart
///
/// Unit tests for admin KYC approve/reject repository logic.
/// Uses mock implementations — no real Supabase calls.

library;

import 'package:flutter_test/flutter_test.dart';
import 'package:zen_khata/core/error/failures.dart';
import 'package:zen_khata/features/admin/domain/entities/kyc_submission_entity.dart';
import 'package:zen_khata/features/admin/domain/repositories/admin_repository.dart';

// ── Minimal in-memory fake repository ─────────────────────────────────────────

class _FakeAdminRepository implements AdminRepository {
  final Map<String, String> _submissionStatuses = {};
  final Map<String, String> _profileKycStatuses = {};
  final Map<String, String?> _profileRejectionReasons = {};
  bool _shouldFail = false;

  void setShouldFail(bool v) => _shouldFail = v;
  String? submissionStatus(String id) => _submissionStatuses[id];
  String? profileKycStatus(String uid) => _profileKycStatuses[uid];
  String? rejectionReason(String uid) => _profileRejectionReasons[uid];

  @override
  Future<Failure?> approveKyc({
    required String submissionId,
    required String userId,
  }) async {
    if (_shouldFail) {
      return const ServerFailure(message: 'DB write failed');
    }
    _submissionStatuses[submissionId] = 'approved';
    _profileKycStatuses[userId] = 'approved';
    _profileRejectionReasons[userId] = null;
    return null;
  }

  @override
  Future<Failure?> rejectKyc({
    required String submissionId,
    required String userId,
    required String reason,
  }) async {
    if (_shouldFail) {
      return const ServerFailure(message: 'DB write failed');
    }
    _submissionStatuses[submissionId] = 'rejected';
    _profileKycStatuses[userId] = 'rejected';
    _profileRejectionReasons[userId] = reason;
    return null;
  }

  @override
  Future<(List<KycSubmissionEntity>, Failure?)> fetchKycSubmissions({
    required String status,
  }) async =>
      (const <KycSubmissionEntity>[], null);

  @override
  Future<String?> getSignedImageUrl(String storagePath) async => null;

  @override
  Future<(List<Map<String, dynamic>>, Failure?)> fetchAllUsers({
    String? search,
    String? kycStatus,
    int page = 0,
    int pageSize = 20,
  }) async =>
      (<Map<String, dynamic>>[], null);

  @override
  Future<Failure?> setUserBlocked({
    required String userId,
    required bool blocked,
  }) async =>
      null;

  @override
  Future<(PlatformStats?, Failure?)> fetchPlatformStats() async =>
      (const PlatformStats(
        totalUsers: 0,
        pendingKyc: 0,
        approvedKyc: 0,
        blockedUsers: 0,
      ), null);

  @override
  Future<(List<Map<String, dynamic>>, Failure?)> fetchAllBusinesses({
    String? search,
    int page = 0,
    int pageSize = 20,
  }) async =>
      (<Map<String, dynamic>>[], null);

  @override
  Future<(List<Map<String, dynamic>>, Failure?)> fetchAllTransactions({
    String? search,
    int page = 0,
    int pageSize = 20,
  }) async =>
      (<Map<String, dynamic>>[], null);

  @override
  Future<(Map<String, String>, Failure?)> getAppSettings() async =>
      (<String, String>{}, null);

  @override
  Future<Failure?> updateAppSetting({
    required String key,
    required String value,
  }) async =>
      null;

  @override
  Future<Failure?> postAnnouncement({
    required String title,
    required String body,
    String targetAudience = 'all',
    required String sentBy,
  }) async =>
      null;
}

// ── Tests ─────────────────────────────────────────────────────────────────────

void main() {
  group('Admin KYC Action Unit Tests', () {
    late _FakeAdminRepository repo;

    setUp(() => repo = _FakeAdminRepository());

    test('1. Approve sets submission and profile status to "approved"',
        () async {
      final failure = await repo.approveKyc(
        submissionId: 'sub-001',
        userId: 'user-001',
      );
      expect(failure, isNull);
      expect(repo.submissionStatus('sub-001'), 'approved');
      expect(repo.profileKycStatus('user-001'), 'approved');
      expect(repo.rejectionReason('user-001'), isNull);
    });

    test('2. Reject sets submission status to "rejected" and writes reason',
        () async {
      final failure = await repo.rejectKyc(
        submissionId: 'sub-002',
        userId: 'user-002',
        reason: 'CNIC image is blurry',
      );
      expect(failure, isNull);
      expect(repo.submissionStatus('sub-002'), 'rejected');
      expect(repo.profileKycStatus('user-002'), 'rejected');
      expect(repo.rejectionReason('user-002'), 'CNIC image is blurry');
    });

    test('3. Approve returns ServerFailure when datasource fails', () async {
      repo.setShouldFail(true);
      final failure = await repo.approveKyc(
        submissionId: 'sub-003',
        userId: 'user-003',
      );
      expect(failure, isA<ServerFailure>());
      expect(repo.submissionStatus('sub-003'), isNull);
    });

    test('4. Reject returns ServerFailure when datasource fails', () async {
      repo.setShouldFail(true);
      final failure = await repo.rejectKyc(
        submissionId: 'sub-004',
        userId: 'user-004',
        reason: 'Test',
      );
      expect(failure, isA<ServerFailure>());
      expect(repo.submissionStatus('sub-004'), isNull);
    });

    test('5. Independent approve and reject do not clobber each other',
        () async {
      await repo.approveKyc(submissionId: 'sub-A', userId: 'user-A');
      await repo.rejectKyc(
          submissionId: 'sub-B', userId: 'user-B', reason: 'Bad photo');

      expect(repo.submissionStatus('sub-A'), 'approved');
      expect(repo.submissionStatus('sub-B'), 'rejected');
      expect(repo.profileKycStatus('user-A'), 'approved');
      expect(repo.profileKycStatus('user-B'), 'rejected');
    });
  });
}
