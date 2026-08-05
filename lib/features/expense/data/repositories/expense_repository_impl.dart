library;

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/expense_category_entity.dart';
import '../../domain/entities/expense_entity.dart';
import '../../domain/repositories/expense_repository.dart';
import '../datasources/expense_remote_datasource.dart';
import '../models/expense_model.dart';

class ExpenseRepositoryImpl implements ExpenseRepository {
  const ExpenseRepositoryImpl(this._dataSource);
  final ExpenseRemoteDataSource _dataSource;

  @override
  Future<List<ExpenseCategoryEntity>> getExpenseCategories(String businessId) async {
    try {
      final models = await _dataSource.getExpenseCategories(businessId);
      return models.map((m) => m.toEntity()).toList();
    } on ServerException {
      return [];
    }
  }

  @override
  Future<Failure?> createExpenseCategory({
    required String businessId,
    required String name,
  }) async {
    try {
      await _dataSource.createExpenseCategory(
        businessId: businessId,
        name: name,
      );
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<List<ExpenseEntity>> getExpenses(String businessId) async {
    try {
      final models = await _dataSource.getExpenses(businessId);
      return models.map((m) => m.toEntity()).toList();
    } on ServerException {
      return [];
    }
  }

  @override
  Future<Failure?> createExpense(ExpenseEntity expense) async {
    try {
      final model = ExpenseModel(
        id: expense.id,
        businessId: expense.businessId,
        categoryId: expense.categoryId,
        amount: expense.amount,
        description: expense.description,
        createdAt: expense.createdAt,
        isDeleted: expense.isDeleted,
        expenseDate: expense.expenseDate,
      );
      await _dataSource.createExpense(model);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> deleteExpenseCategory(String categoryId) async {
    try {
      final count = await _dataSource.getActiveExpensesCountForCategory(categoryId);
      if (count > 0) {
        return const DatabaseFailure(
          message: 'Cannot delete: Category contains active expenses.',
        );
      }

      await _dataSource.deleteExpenseCategory(categoryId);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> updateExpense(ExpenseEntity expense) async {
    try {
      final model = ExpenseModel(
        id: expense.id,
        businessId: expense.businessId,
        categoryId: expense.categoryId,
        amount: expense.amount,
        description: expense.description,
        createdAt: expense.createdAt,
        isDeleted: expense.isDeleted,
        expenseDate: expense.expenseDate,
      );
      await _dataSource.updateExpense(model);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }

  @override
  Future<Failure?> softDeleteExpense(String id) async {
    try {
      await _dataSource.softDeleteExpense(id);
      return null;
    } on ServerException catch (e) {
      return DatabaseFailure(message: e.message);
    }
  }
}
