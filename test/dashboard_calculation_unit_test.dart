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
  group('Dashboard Stats Aggregation Calculations Unit Tests', () {
    test('Aggregates cash balance, receivables, payables, and low stock correctly', () async {
      final cashList = [
        CashEntryEntity(
          id: 'c1',
          businessId: 'b1',
          type: 'income',
          amount: 5000.0,
          category: 'Sale',
          entryDate: DateTime.now(),
          createdAt: DateTime.now().subtract(const Duration(minutes: 10)),
          isDeleted: false,
        ),
        CashEntryEntity(
          id: 'c2',
          businessId: 'b1',
          type: 'expense',
          amount: 2000.0,
          category: 'Rent',
          entryDate: DateTime.now(),
          createdAt: DateTime.now().subtract(const Duration(minutes: 5)),
          isDeleted: false,
        ),
      ];

      final partyList = [
        PartyEntity(
          id: 'p1',
          businessId: 'b1',
          type: 'customer',
          name: 'Customer A',
          phone: '111',
          openingBalance: 0,
          balance: 1500.0,
          isArchived: false,
          createdAt: DateTime.now(),
        ),
        PartyEntity(
          id: 'p2',
          businessId: 'b1',
          type: 'supplier',
          name: 'Supplier B',
          phone: '222',
          openingBalance: 0,
          balance: -800.0,
          isArchived: false,
          createdAt: DateTime.now(),
        ),
      ];

      final stockList = [
        StockItemEntity(
          id: 's1',
          businessId: 'b1',
          name: 'Low Item',
          unit: 'pcs',
          openingStock: 10,
          currentStock: 2,
          lowStockThreshold: 5,
          costPrice: 10,
          sellingPrice: 15,
          isArchived: false,
          createdAt: DateTime.now(),
        ),
        StockItemEntity(
          id: 's2',
          businessId: 'b1',
          name: 'Good Item',
          unit: 'pcs',
          openingStock: 20,
          currentStock: 15,
          lowStockThreshold: 5,
          costPrice: 10,
          sellingPrice: 15,
          isArchived: false,
          createdAt: DateTime.now(),
        ),
      ];

      // Create ProviderContainer with overridden mock notifier classes
      final container = ProviderContainer(
        overrides: [
          cashBookListProvider.overrideWith(() => MockCashBookList(cashList)),
          partyListProvider.overrideWith(() => MockPartyList(partyList)),
          stockItemListProvider.overrideWith(() => MockStockItemList(stockList)),
          billsListProvider.overrideWith(() => MockBillsList([])),
          expenseCategoriesProvider.overrideWith(() => MockExpenseCategories([])),
          expensesListProvider.overrideWith(() => MockExpensesList([])),
        ],
      );

      addTearDown(container.dispose);

      // Read dashboard provider and verify values
      final stats = await container.read(dashboardDataProvider.future);

      expect(stats.netCashBalance, equals(3000.0));
      expect(stats.totalReceivable, equals(1500.0));
      expect(stats.totalPayable, equals(800.0));
      expect(stats.lowStockCount, equals(1));
      expect(stats.lowStockItems.first.name, equals('Low Item'));
    });
  });
}
