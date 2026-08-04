/// admin_repository_impl.dart
///
/// Concrete implementation of [AdminRepository] that wraps the Supabase
/// data source and converts exceptions into [Failure] values.

library;

import '../../../../../../core/error/exceptions.dart';
import '../../../../../../core/error/failures.dart';
import '../../domain/entities/kyc_submission_entity.dart';
import '../../domain/repositories/admin_repository.dart';
import '../datasources/admin_remote_datasource.dart';

class AdminRepositoryImpl implements AdminRepository {
  const AdminRepositoryImpl(this._dataSource);
  final AdminRemoteDataSource _dataSource;

  @override
  Future<(List<KycSubmissionEntity>, Failure?)> fetchKycSubmissions({
    required String status,
  }) async {
    try {
      final list = await _dataSource.fetchKycSubmissions(status: status);
      return (list, null);
    } on ServerException catch (e) {
      return (<KycSubmissionEntity>[], ServerFailure(message: e.message));
    }
  }

  @override
  Future<String?> getSignedImageUrl(String storagePath) =>
      _dataSource.getSignedImageUrl(storagePath);

  @override
  Future<Failure?> approveKyc({
    required String submissionId,
    required String userId,
  }) async {
    try {
      await _dataSource.approveKyc(
          submissionId: submissionId, userId: userId);
      return null;
    } on ServerException catch (e) {
      return ServerFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> rejectKyc({
    required String submissionId,
    required String userId,
    required String reason,
  }) async {
    try {
      await _dataSource.rejectKyc(
          submissionId: submissionId, userId: userId, reason: reason);
      return null;
    } on ServerException catch (e) {
      return ServerFailure(message: e.message);
    }
  }

  @override
  Future<(List<Map<String, dynamic>>, Failure?)> fetchAllUsers({
    String? search,
    String? kycStatus,
    int page = 0,
    int pageSize = 20,
  }) async {
    try {
      final rows = await _dataSource.fetchAllUsers(
        search: search,
        kycStatus: kycStatus,
        page: page,
        pageSize: pageSize,
      );
      return (rows, null);
    } on ServerException catch (e) {
      return (<Map<String, dynamic>>[], ServerFailure(message: e.message));
    }
  }

  @override
  Future<Failure?> setUserBlocked({
    required String userId,
    required bool blocked,
  }) async {
    try {
      await _dataSource.setUserBlocked(userId: userId, blocked: blocked);
      return null;
    } on ServerException catch (e) {
      return ServerFailure(message: e.message);
    }
  }

  @override
  Future<(PlatformStats?, Failure?)> fetchPlatformStats() async {
    try {
      final stats = await _dataSource.fetchPlatformStats();
      return (stats, null);
    } on ServerException catch (e) {
      return (null, ServerFailure(message: e.message));
    }
  }
}
