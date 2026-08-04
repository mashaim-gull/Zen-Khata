library;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../party/presentation/providers/business_provider.dart';
import '../../domain/entities/bank_account_entity.dart';
import 'bank_repository_provider.dart';

part 'bank_list_provider.g.dart';

@riverpod
class BankList extends _$BankList {
  @override
  Future<List<BankAccountEntity>> build() async {
    final businessId = await ref.watch(businessProvider.future);
    if (businessId == null) return [];
    final repo = ref.watch(bankRepositoryProvider);
    return repo.getBankAccounts(businessId);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}
