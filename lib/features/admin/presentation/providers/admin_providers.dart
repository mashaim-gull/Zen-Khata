/// admin_providers.dart
///
/// Riverpod providers for the entire admin feature.

library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/error/failures.dart';
import '../../../auth_kyc/presentation/providers/auth_provider.dart';
import '../../data/datasources/admin_remote_datasource.dart';
import '../../data/repositories/admin_repository_impl.dart';
import '../../domain/entities/kyc_submission_entity.dart';
import '../../domain/repositories/admin_repository.dart';

part 'admin_providers.g.dart';

// ── Infrastructure ────────────────────────────────────────────────────────────

@riverpod
AdminRemoteDataSource adminRemoteDataSource(Ref ref) =>
    AdminRemoteDataSource(ref.watch(supabaseClientProvider));

@riverpod
AdminRepository adminRepository(Ref ref) =>
    AdminRepositoryImpl(ref.watch(adminRemoteDataSourceProvider));

// ── KYC Submissions ───────────────────────────────────────────────────────────

/// Fetches KYC submissions for the given [status] tab.
@riverpod
Future<List<KycSubmissionEntity>> kycSubmissionList(
  Ref ref, {
  required String status,
}) async {
  final repo = ref.watch(adminRepositoryProvider);
  final (list, failure) = await repo.fetchKycSubmissions(status: status);
  if (failure != null) throw failure;
  return list;
}

/// Fetches a signed URL for a storage path — returns null on permission error.
@riverpod
Future<String?> kycSignedUrl(Ref ref, String storagePath) async {
  final repo = ref.watch(adminRepositoryProvider);
  return repo.getSignedImageUrl(storagePath);
}

// ── KYC Action Notifier ───────────────────────────────────────────────────────

class KycActionState {
  const KycActionState({
    this.isLoading = false,
    this.failure,
    this.successMessage,
  });

  final bool isLoading;
  final Failure? failure;
  final String? successMessage;

  bool get hasError => failure != null;
  bool get hasSuccess => successMessage != null;

  KycActionState copyWith({
    bool? isLoading,
    Failure? failure,
    bool clearFailure = false,
    String? successMessage,
    bool clearSuccess = false,
  }) =>
      KycActionState(
        isLoading: isLoading ?? this.isLoading,
        failure: clearFailure ? null : (failure ?? this.failure),
        successMessage:
            clearSuccess ? null : (successMessage ?? this.successMessage),
      );
}

@Riverpod(keepAlive: true)
class KycActionNotifier extends _$KycActionNotifier {
  @override
  KycActionState build() => const KycActionState();

  Future<bool> approve({
    required String submissionId,
    required String userId,
  }) async {
    state = state.copyWith(
        isLoading: true, clearFailure: true, clearSuccess: true);
    final repo = ref.read(adminRepositoryProvider);
    final failure = await repo.approveKyc(
        submissionId: submissionId, userId: userId);
    if (failure != null) {
      state = state.copyWith(isLoading: false, failure: failure);
      return false;
    }
    // Invalidate lists to refresh queue.
    ref.invalidate(kycSubmissionListProvider);
    state = state.copyWith(
        isLoading: false, successMessage: 'KYC approved successfully.');
    return true;
  }

  Future<bool> reject({
    required String submissionId,
    required String userId,
    required String reason,
  }) async {
    state = state.copyWith(
        isLoading: true, clearFailure: true, clearSuccess: true);
    final repo = ref.read(adminRepositoryProvider);
    final failure = await repo.rejectKyc(
        submissionId: submissionId, userId: userId, reason: reason);
    if (failure != null) {
      state = state.copyWith(isLoading: false, failure: failure);
      return false;
    }
    ref.invalidate(kycSubmissionListProvider);
    state = state.copyWith(
        isLoading: false, successMessage: 'KYC rejected.');
    return true;
  }

  void clear() => state = const KycActionState();
}

// ── Users ─────────────────────────────────────────────────────────────────────

@riverpod
Future<List<Map<String, dynamic>>> adminUserList(
  Ref ref, {
  String? search,
  String? kycStatus,
  int page = 0,
}) async {
  final repo = ref.watch(adminRepositoryProvider);
  final (rows, failure) =
      await repo.fetchAllUsers(search: search, kycStatus: kycStatus, page: page);
  if (failure != null) throw failure;
  return rows;
}

@Riverpod(keepAlive: true)
class UserBlockNotifier extends _$UserBlockNotifier {
  @override
  AsyncValue<void> build() => const AsyncValue.data(null);

  Future<void> setBlocked({
    required String userId,
    required bool blocked,
  }) async {
    state = const AsyncValue.loading();
    final repo = ref.read(adminRepositoryProvider);
    final failure = await repo.setUserBlocked(userId: userId, blocked: blocked);
    if (failure != null) {
      state = AsyncValue.error(failure, StackTrace.current);
      return;
    }
    ref.invalidate(adminUserListProvider);
    state = const AsyncValue.data(null);
  }
}

// ── Platform Stats ────────────────────────────────────────────────────────────

@riverpod
Future<PlatformStats> platformStats(Ref ref) async {
  final repo = ref.watch(adminRepositoryProvider);
  final (stats, failure) = await repo.fetchPlatformStats();
  if (failure != null) throw failure;
  return stats!;
}

// ── Businesses ───────────────────────────────────────────────────────────────

@riverpod
Future<List<Map<String, dynamic>>> adminBusinessList(
  Ref ref, {
  String? search,
  int page = 0,
}) async {
  final repo = ref.watch(adminRepositoryProvider);
  final (rows, failure) = await repo.fetchAllBusinesses(search: search, page: page);
  if (failure != null) throw failure;
  return rows;
}

// ── Transactions ─────────────────────────────────────────────────────────────

@riverpod
Future<List<Map<String, dynamic>>> adminTransactionList(
  Ref ref, {
  String? search,
  int page = 0,
}) async {
  final repo = ref.watch(adminRepositoryProvider);
  final (rows, failure) = await repo.fetchAllTransactions(search: search, page: page);
  if (failure != null) throw failure;
  return rows;
}

// ── App Settings ─────────────────────────────────────────────────────────────

@riverpod
Future<Map<String, String>> adminAppSettings(Ref ref) async {
  final repo = ref.watch(adminRepositoryProvider);
  final (settings, failure) = await repo.getAppSettings();
  if (failure != null) throw failure;
  return settings;
}

@riverpod
class AppSettingsActionNotifier extends _$AppSettingsActionNotifier {
  @override
  AsyncValue<void> build() => const AsyncValue.data(null);

  Future<bool> updateSetting(String key, String value) async {
    state = const AsyncValue.loading();
    final repo = ref.read(adminRepositoryProvider);
    final failure = await repo.updateAppSetting(key: key, value: value);
    if (failure != null) {
      state = AsyncValue.error(failure, StackTrace.current);
      return false;
    }
    ref.invalidate(adminAppSettingsProvider);
    state = const AsyncValue.data(null);
    return true;
  }
}

// ── Announcements ────────────────────────────────────────────────────────────

@riverpod
class AnnouncementActionNotifier extends _$AnnouncementActionNotifier {
  @override
  AsyncValue<void> build() => const AsyncValue.data(null);

  Future<bool> post(String title, String body, String sentBy) async {
    state = const AsyncValue.loading();
    final repo = ref.read(adminRepositoryProvider);
    final failure = await repo.postAnnouncement(
      title: title,
      body: body,
      sentBy: sentBy,
    );
    if (failure != null) {
      state = AsyncValue.error(failure, StackTrace.current);
      return false;
    }
    state = const AsyncValue.data(null);
    return true;
  }
}
