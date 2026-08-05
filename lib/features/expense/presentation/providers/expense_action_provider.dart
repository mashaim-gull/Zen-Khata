library;

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/error/failures.dart';
import '../../../party/presentation/providers/business_provider.dart';
import '../../domain/entities/expense_entity.dart';
import 'expense_repository_provider.dart';
import 'expense_list_provider.dart';

part 'expense_action_provider.g.dart';

@Riverpod(keepAlive: true)
class ExpenseAction extends _$ExpenseAction {
  @override
  FutureOr<void> build() {}

  Future<Failure?> createExpenseCategory({
    required String name,
  }) async {
    state = const AsyncLoading();

    final businessId = await ref.read(businessProvider.future);
    if (businessId == null) {
      state = AsyncError('Business not found', StackTrace.current);
      return const DatabaseFailure(message: 'Business not found');
    }

    final repo = ref.read(expenseRepositoryProvider);
    final failure = await repo.createExpenseCategory(
      businessId: businessId,
      name: name,
    );

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(expenseCategoriesProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> createExpense({
    required String categoryId,
    required double amount,
    String? description,
    required DateTime expenseDate,
  }) async {
    state = const AsyncLoading();

    final businessId = await ref.read(businessProvider.future);
    if (businessId == null) {
      state = AsyncError('Business not found', StackTrace.current);
      return const DatabaseFailure(message: 'Business not found');
    }

    final id = const Uuid().v4();
    final expense = ExpenseEntity(
      id: id,
      businessId: businessId,
      categoryId: categoryId,
      amount: amount,
      description: description,
      createdAt: DateTime.now(),
      isDeleted: false,
      expenseDate: expenseDate,
    );

    final repo = ref.read(expenseRepositoryProvider);
    final failure = await repo.createExpense(expense);

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(expensesListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> deleteExpenseCategory({
    required String categoryId,
  }) async {
    state = const AsyncLoading();

    final repo = ref.read(expenseRepositoryProvider);
    final failure = await repo.deleteExpenseCategory(categoryId);

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(expenseCategoriesProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> updateExpense({
    required ExpenseEntity existingExpense,
    required String categoryId,
    required double amount,
    String? description,
    required DateTime expenseDate,
  }) async {
    state = const AsyncLoading();

    final updatedExpense = existingExpense.copyWith(
      categoryId: categoryId,
      amount: amount,
      description: description,
      expenseDate: expenseDate,
    );

    final repo = ref.read(expenseRepositoryProvider);
    final failure = await repo.updateExpense(updatedExpense);

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(expensesListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> softDeleteExpense(String expenseId) async {
    state = const AsyncLoading();

    final repo = ref.read(expenseRepositoryProvider);
    final failure = await repo.softDeleteExpense(expenseId);

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(expensesListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }
}
