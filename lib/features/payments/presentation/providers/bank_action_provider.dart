library;

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/error/failures.dart';
import '../../../party/presentation/providers/business_provider.dart';
import '../../domain/entities/bank_account_entity.dart';
import 'bank_repository_provider.dart';
import 'bank_list_provider.dart';

part 'bank_action_provider.g.dart';

@Riverpod(keepAlive: true)
class BankAction extends _$BankAction {
  @override
  FutureOr<void> build() {}

  Future<Failure?> addBankAccount({
    required String bankName,
    required String branch,
    required double balance,
  }) async {
    state = const AsyncLoading();

    final businessId = await ref.read(businessProvider.future);
    if (businessId == null) {
      state = AsyncError('Business not found', StackTrace.current);
      return const DatabaseFailure(message: 'Business not found');
    }

    final repo = ref.read(bankRepositoryProvider);
    final account = BankAccountEntity(
      id: const Uuid().v4(),
      businessId: businessId,
      bankName: bankName,
      branch: branch,
      balance: balance,
      createdAt: DateTime.now(),
    );

    final failure = await repo.addBankAccount(account);

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(bankListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> updateBankBalance({
    required String id,
    required double newBalance,
  }) async {
    state = const AsyncLoading();

    final repo = ref.read(bankRepositoryProvider);
    final failure = await repo.updateBankBalance(id, newBalance);

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(bankListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> deleteBankAccount(String id) async {
    state = const AsyncLoading();

    final repo = ref.read(bankRepositoryProvider);
    final failure = await repo.deleteBankAccount(id);

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(bankListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }
}
