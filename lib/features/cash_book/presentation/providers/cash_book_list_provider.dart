library;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../party/presentation/providers/business_provider.dart';
import '../../domain/entities/cash_entry_entity.dart';
import 'cash_book_repository_provider.dart';

part 'cash_book_list_provider.g.dart';

@riverpod
class CashBookList extends _$CashBookList {
  @override
  Future<List<CashEntryEntity>> build() async {
    final businessId = await ref.watch(businessProvider.future);
    if (businessId == null) return [];
    final repo = ref.watch(cashBookRepositoryProvider);
    return repo.getCashEntries(businessId);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}
