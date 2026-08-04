import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../bills/presentation/providers/bills_list_provider.dart';
import '../../../cash_book/presentation/providers/cash_book_list_provider.dart';
import '../../../expense/presentation/providers/expense_list_provider.dart';
import '../../../party/presentation/providers/party_list_provider.dart';
import '../../../stock_book/domain/entities/stock_item_entity.dart';
import '../../../stock_book/presentation/providers/stock_item_list_provider.dart';
import '../../domain/entities/activity_log_item.dart';

part 'dashboard_provider.g.dart';

class DashboardStats {
  final double netCashBalance;
  final double totalReceivable;
  final double totalPayable;
  final int lowStockCount;
  final List<StockItemEntity> lowStockItems;
  final List<ActivityLogItem> recentActivity;
  final Map<String, double> categoryExpenseShare;

  DashboardStats({
    required this.netCashBalance,
    required this.totalReceivable,
    required this.totalPayable,
    required this.lowStockCount,
    required this.lowStockItems,
    required this.recentActivity,
    required this.categoryExpenseShare,
  });
}

@riverpod
class DashboardData extends _$DashboardData {
  @override
  Future<DashboardStats> build() async {
    // 1. Load all required providers reactively by awaiting their futures
    final cashEntries = await ref.watch(cashBookListProvider.future);
    final stockItems = await ref.watch(stockItemListProvider.future);
    final parties = await ref.watch(partyListProvider.future);
    final bills = await ref.watch(billsListProvider.future);
    final categories = await ref.watch(expenseCategoriesProvider.future);
    final expenses = await ref.watch(expensesListProvider.future);

    // ── 1. Calculate Net Cash Book Balance ──
    double netCash = 0.0;
    for (final entry in cashEntries) {
      if (entry.type.toLowerCase() == 'income') {
        netCash += entry.amount;
      } else if (entry.type.toLowerCase() == 'expense') {
        netCash -= entry.amount;
      }
    }

    // ── 2. Calculate Receivable / Payable from Party Balances ──
    double receivable = 0.0;
    double payable = 0.0;
    for (final party in parties) {
      if (party.balance > 0) {
        receivable += party.balance;
      } else if (party.balance < 0) {
        payable += party.balance.abs();
      }
    }

    // ── 3. Calculate Low Stock Items ──
    final lowStock = stockItems.where((item) {
      return item.currentStock <= item.lowStockThreshold;
    }).toList();

    // Helper map of Expense Category ID -> Name
    final categoryMap = {for (final c in categories) c.id: c.name};

    // ── 4. Calculate Category Expense Shares ──
    final Map<String, double> expenseShare = {};
    for (final exp in expenses) {
      if (exp.isDeleted) continue;
      final categoryName = categoryMap[exp.categoryId] ?? 'General';
      expenseShare[categoryName] = (expenseShare[categoryName] ?? 0.0) + exp.amount;
    }

    // ── 5. Merge, Sort and Slice Chronological Activity Log ──
    final List<ActivityLogItem> mergedLog = [];

    // Map Cash Entries
    for (final entry in cashEntries) {
      if (entry.isDeleted) continue;
      mergedLog.add(
        CashBookActivityItem(
          id: entry.id,
          dateTime: entry.createdAt,
          description: 'Cash ${entry.type} (${entry.category})',
          amount: entry.amount,
          type: entry.type,
        ),
      );
    }

    // Map Bills
    for (final bill in bills) {
      if (bill.isDeleted) continue;
      mergedLog.add(
        BillActivityItem(
          id: bill.id,
          dateTime: bill.createdAt,
          description: 'Bill #${bill.billNumber}',
          amount: bill.amount,
          billNumber: bill.billNumber,
          status: bill.status,
        ),
      );
    }

    // Map Expenses
    for (final exp in expenses) {
      if (exp.isDeleted) continue;
      final categoryName = categoryMap[exp.categoryId] ?? 'General';
      mergedLog.add(
        ExpenseActivityItem(
          id: exp.id,
          dateTime: exp.createdAt,
          description: exp.description != null && exp.description!.isNotEmpty
              ? exp.description!
              : '$categoryName Expense',
          amount: exp.amount,
          categoryName: categoryName,
        ),
      );
    }

    // Sort chronologically descending (newest first)
    mergedLog.sort((a, b) => b.dateTime.compareTo(a.dateTime));

    // TODO: Implement server-side offset pagination for dashboard activity feed
    final slicedLog = mergedLog.take(15).toList();

    return DashboardStats(
      netCashBalance: netCash,
      totalReceivable: receivable,
      totalPayable: payable,
      lowStockCount: lowStock.length,
      lowStockItems: lowStock,
      recentActivity: slicedLog,
      categoryExpenseShare: expenseShare,
    );
  }
}
