import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zen_khata/features/expense/data/datasources/expense_remote_datasource.dart';
import 'package:zen_khata/features/expense/data/repositories/expense_repository_impl.dart';

// Simple mock data source implementing only the method we need
class MockExpenseRemoteDataSource extends ExpenseRemoteDataSource {
  MockExpenseRemoteDataSource() : super(SupabaseClient('https://placeholder.supabase.co', 'placeholder'));

  int mockActiveExpensesCount = 0;
  bool deleteCalled = false;
  String? lastDeletedCategoryId;

  @override
  Future<int> getActiveExpensesCountForCategory(String categoryId) async {
    return mockActiveExpensesCount;
  }

  @override
  Future<void> deleteExpenseCategory(String categoryId) async {
    deleteCalled = true;
    lastDeletedCategoryId = categoryId;
  }
}

void main() {
  group('Expense Category Delete Guard Boundary Unit Tests', () {
    late MockExpenseRemoteDataSource mockDataSource;
    late ExpenseRepositoryImpl repository;

    setUp(() {
      mockDataSource = MockExpenseRemoteDataSource();
      repository = ExpenseRepositoryImpl(mockDataSource);
    });

    test('1. Category deletion BLOCKED when active expenses count > 0', () async {
      mockDataSource.mockActiveExpensesCount = 1;
      mockDataSource.deleteCalled = false;

      final failure = await repository.deleteExpenseCategory('category-id-123');

      expect(failure, isNotNull);
      expect(failure!.message, equals('Cannot delete: Category contains active expenses.'));
      expect(mockDataSource.deleteCalled, isFalse);
    });

    test('2. Category deletion ALLOWED when active expenses count == 0', () async {
      mockDataSource.mockActiveExpensesCount = 0;
      mockDataSource.deleteCalled = false;

      final failure = await repository.deleteExpenseCategory('category-id-123');

      expect(failure, isNull);
      expect(mockDataSource.deleteCalled, isTrue);
      expect(mockDataSource.lastDeletedCategoryId, equals('category-id-123'));
    });
  });
}
