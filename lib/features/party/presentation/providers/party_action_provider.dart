library;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../auth_kyc/presentation/providers/auth_provider.dart';
import 'party_repository_provider.dart';
import 'business_provider.dart';

part 'party_action_provider.g.dart';

@Riverpod(keepAlive: true)
class PartyAction extends _$PartyAction {
  @override
  FutureOr<void> build() {}

  Future<Failure?> addParty({
    required String name,
    required String type,
    String? phone,
    required double openingBalance,
  }) async {
    state = const AsyncLoading();
    final businessId = await ref.read(businessProvider.future);
    if (businessId == null) {
      state = AsyncError('Business not found', StackTrace.current);
      return const DatabaseFailure(message: 'Business not found');
    }

    final repo = ref.read(partyRepositoryProvider);
    final failure = await repo.addParty(
      businessId: businessId,
      name: name,
      type: type,
      phone: phone,
      openingBalance: openingBalance,
    );

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> addTransaction({
    required String partyId,
    required String type, // 'debit' or 'credit'
    required double amount,
    String? description,
    List<int>? imageBytes,
    String? fileName,
    required DateTime entryDate,
  }) async {
    state = const AsyncLoading();
    final businessId = await ref.read(businessProvider.future);
    if (businessId == null) {
      state = AsyncError('Business not found', StackTrace.current);
      return const DatabaseFailure(message: 'Business not found');
    }

    final repo = ref.read(partyRepositoryProvider);
    String? imagePath;

    if (imageBytes != null && fileName != null) {
      final uid = ref.read(supabaseClientProvider).auth.currentUser?.id;
      if (uid != null) {
        imagePath = await repo.uploadReceipt(
          uid: uid,
          bytes: imageBytes,
          fileName: fileName,
        );
      }
    }

    final failure = await repo.addTransaction(
      businessId: businessId,
      partyId: partyId,
      type: type,
      amount: amount,
      description: description,
      imagePath: imagePath,
      entryDate: entryDate,
    );

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    state = const AsyncData(null);
    return null;
  }
}
