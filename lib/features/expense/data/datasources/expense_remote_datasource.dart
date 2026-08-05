library;

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/error/exceptions.dart';
import '../models/expense_category_model.dart';
import '../models/expense_model.dart';

class ExpenseRemoteDataSource {
  const ExpenseRemoteDataSource(this._client);
  final SupabaseClient _client;

  SupabaseClient get client => _client;

  Future<List<ExpenseCategoryModel>> getExpenseCategories(String businessId) async {
    try {
      final res = await _client
          .from('expense_categories')
          .select()
          .eq('business_id', businessId)
          .order('name', ascending: true);
      return (res as List).map((e) => ExpenseCategoryModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> createExpenseCategory({
    required String businessId,
    required String name,
  }) async {
    try {
      await _client.from('expense_categories').insert({
        'business_id': businessId,
        'name': name,
      });
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<List<ExpenseModel>> getExpenses(String businessId) async {
    try {
      final res = await _client
          .from('expenses')
          .select()
          .eq('business_id', businessId)
          .eq('is_deleted', false)
          .order('expense_date', ascending: false)
          .order('created_at', ascending: false);
      return (res as List).map((e) => ExpenseModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> createExpense(ExpenseModel expense) async {
    try {
      await _client.from('expenses').insert({
        'id': expense.id,
        'business_id': expense.businessId,
        'category_id': expense.categoryId,
        'amount': expense.amount,
        'description': expense.description,
        'expense_date': expense.expenseDate.toIso8601String().split('T').first,
      });
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<int> getActiveExpensesCountForCategory(String categoryId) async {
    try {
      final res = await _client
          .from('expenses')
          .select('id')
          .eq('category_id', categoryId)
          .eq('is_deleted', false);
      return (res as List).length;
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> deleteExpenseCategory(String categoryId) async {
    try {
      // Direct hard delete. If Postgres has CASCADE configuration it deletes references,
      // but we block deletion client-side/repository-side if there are active expenses anyway.
      await _client.from('expense_categories').delete().eq('id', categoryId);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> updateExpense(ExpenseModel expense) async {
    try {
      await _client.from('expenses').update({
        'category_id': expense.categoryId,
        'amount': expense.amount,
        'description': expense.description,
        'expense_date': expense.expenseDate.toIso8601String().split('T').first,
      }).eq('id', expense.id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> softDeleteExpense(String id) async {
    try {
      await _client.from('expenses').update({
        'is_deleted': true,
      }).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
