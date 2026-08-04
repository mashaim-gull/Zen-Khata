class BankAccountEntity {
  final String id;
  final String businessId;
  final String bankName;
  final String branch;
  final double balance;
  final DateTime createdAt;

  BankAccountEntity({
    required this.id,
    required this.businessId,
    required this.bankName,
    required this.branch,
    required this.balance,
    required this.createdAt,
  });
}
