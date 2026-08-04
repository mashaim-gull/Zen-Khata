sealed class ActivityLogItem {
  final String id;
  final DateTime dateTime;
  final String description;
  final double amount;

  ActivityLogItem({
    required this.id,
    required this.dateTime,
    required this.description,
    required this.amount,
  });
}

class CashBookActivityItem extends ActivityLogItem {
  final String type; // 'income' or 'expense'

  CashBookActivityItem({
    required super.id,
    required super.dateTime,
    required super.description,
    required super.amount,
    required this.type,
  });
}

class BillActivityItem extends ActivityLogItem {
  final String billNumber;
  final String status; // 'unpaid', 'partial', 'paid'

  BillActivityItem({
    required super.id,
    required super.dateTime,
    required super.description,
    required super.amount,
    required this.billNumber,
    required this.status,
  });
}

class ExpenseActivityItem extends ActivityLogItem {
  final String categoryName;

  ExpenseActivityItem({
    required super.id,
    required super.dateTime,
    required super.description,
    required super.amount,
    required this.categoryName,
  });
}
