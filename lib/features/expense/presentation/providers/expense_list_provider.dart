library;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../party/presentation/providers/business_provider.dart';
import '../../domain/entities/expense_category_entity.dart';
import '../../domain/entities/expense_entity.dart';
import 'expense_repository_provider.dart';

part 'expense_list_provider.g.dart';

@riverpod
class ExpenseCategories extends _$ExpenseCategories {
  @override
  Future<List<ExpenseCategoryEntity>> build() async {
    final businessId = await ref.watch(businessProvider.future);
    if (businessId == null) return [];
    final repo = ref.watch(expenseRepositoryProvider);
    return repo.getExpenseCategories(businessId);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}

@riverpod
class ExpensesList extends _$ExpensesList {
  @override
  Future<List<ExpenseEntity>> build() async {
    final businessId = await ref.watch(businessProvider.future);
    if (businessId == null) return [];
    final repo = ref.watch(expenseRepositoryProvider);
    return repo.getExpenses(businessId);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}
