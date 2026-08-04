library;


import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../auth_kyc/presentation/providers/auth_provider.dart';
import '../../../party/presentation/providers/business_provider.dart';
import 'cash_book_repository_provider.dart';
import 'cash_book_list_provider.dart';

part 'cash_book_action_provider.g.dart';

@Riverpod(keepAlive: true)
class CashBookAction extends _$CashBookAction {
  @override
  FutureOr<void> build() {}

  Future<Failure?> addCashEntry({
    required String type,
    required double amount,
    required String category,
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

    final repo = ref.read(cashBookRepositoryProvider);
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

    final failure = await repo.addCashEntry(
      businessId: businessId,
      type: type,
      amount: amount,
      category: category,
      description: description,
      imagePath: imagePath,
      entryDate: entryDate,
    );

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(cashBookListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }
}
