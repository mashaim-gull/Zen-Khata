library;

import '../../../../core/error/failures.dart';
import '../entities/expense_category_entity.dart';
import '../entities/expense_entity.dart';

abstract class ExpenseRepository {
  Future<List<ExpenseCategoryEntity>> getExpenseCategories(String businessId);
  Future<Failure?> createExpenseCategory({
    required String businessId,
    required String name,
  });
  Future<List<ExpenseEntity>> getExpenses(String businessId);
  Future<Failure?> createExpense(ExpenseEntity expense);
  Future<Failure?> updateExpense(ExpenseEntity expense);
  Future<Failure?> softDeleteExpense(String id);
  Future<Failure?> deleteExpenseCategory(String categoryId);
}
