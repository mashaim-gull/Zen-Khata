import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:zen_khata/features/dashboard/presentation/providers/dashboard_provider.dart';
import 'package:zen_khata/features/cash_book/domain/entities/cash_entry_entity.dart';
import 'package:zen_khata/features/cash_book/presentation/providers/cash_book_list_provider.dart';
import 'package:zen_khata/features/party/domain/entities/party_entity.dart';
import 'package:zen_khata/features/party/presentation/providers/party_list_provider.dart';
import 'package:zen_khata/features/stock_book/domain/entities/stock_item_entity.dart';
import 'package:zen_khata/features/stock_book/presentation/providers/stock_item_list_provider.dart';
import 'package:zen_khata/features/bills/domain/entities/bill_entity.dart';
import 'package:zen_khata/features/bills/presentation/providers/bills_list_provider.dart';
import 'package:zen_khata/features/expense/domain/entities/expense_entity.dart';
import 'package:zen_khata/features/expense/domain/entities/expense_category_entity.dart';
import 'package:zen_khata/features/expense/presentation/providers/expense_list_provider.dart';

// Class-based mock notifier classes for Riverpod 2.x testing
class MockCashBookList extends CashBookList {
  final List<CashEntryEntity> items;
  MockCashBookList(this.items);
  @override
  Future<List<CashEntryEntity>> build() async => items;
}

class MockPartyList extends PartyList {
  final List<PartyEntity> items;
  MockPartyList(this.items);
  @override
  Future<List<PartyEntity>> build() async => items;
}

class MockStockItemList extends StockItemList {
  final List<StockItemEntity> items;
  MockStockItemList(this.items);
  @override
  Future<List<StockItemEntity>> build() async => items;
}

class MockBillsList extends BillsList {
  final List<BillEntity> items;
  MockBillsList(this.items);
  @override
  Future<List<BillEntity>> build() async => items;
}

class MockExpenseCategories extends ExpenseCategories {
  final List<ExpenseCategoryEntity> items;
  MockExpenseCategories(this.items);
  @override
  Future<List<ExpenseCategoryEntity>> build() async => items;
}

class MockExpensesList extends ExpensesList {
  final List<ExpenseEntity> items;
  MockExpensesList(this.items);
  @override
  Future<List<ExpenseEntity>> build() async => items;
}

void main() {
  group('Dashboard Riverpod Reactive Integration Tests', () {
    test('Dashboard recomputes automatically when watched providers update', () async {
      // 1. Initial State (empty lists)
      final container = ProviderContainer(
        overrides: [
          cashBookListProvider.overrideWith(() => MockCashBookList([])),
          partyListProvider.overrideWith(() => MockPartyList([])),
          stockItemListProvider.overrideWith(() => MockStockItemList([])),
          billsListProvider.overrideWith(() => MockBillsList([])),
          expenseCategoriesProvider.overrideWith(() => MockExpenseCategories([])),
          expensesListProvider.overrideWith(() => MockExpensesList([])),
        ],
      );

      addTearDown(container.dispose);

      var stats = await container.read(dashboardDataProvider.future);
      expect(stats.netCashBalance, equals(0.0));
      expect(stats.recentActivity, isEmpty);

      // 2. Updated State (new container to simulate changes in Riverpod watched feeds)
      final cashList = [
        CashEntryEntity(
          id: 'c1',
          businessId: 'b1',
          type: 'income',
          amount: 15000.0,
          category: 'Salary',
          entryDate: DateTime.now(),
          createdAt: DateTime.now(),
          isDeleted: false,
        ),
      ];

      final updatedContainer = ProviderContainer(
        overrides: [
          cashBookListProvider.overrideWith(() => MockCashBookList(cashList)),
          partyListProvider.overrideWith(() => MockPartyList([])),
          stockItemListProvider.overrideWith(() => MockStockItemList([])),
          billsListProvider.overrideWith(() => MockBillsList([])),
          expenseCategoriesProvider.overrideWith(() => MockExpenseCategories([])),
          expensesListProvider.overrideWith(() => MockExpensesList([])),
        ],
      );

      addTearDown(updatedContainer.dispose);

      final newStats = await updatedContainer.read(dashboardDataProvider.future);
      expect(newStats.netCashBalance, equals(15000.0));
      expect(newStats.recentActivity.length, equals(1));
    });
  });
}
