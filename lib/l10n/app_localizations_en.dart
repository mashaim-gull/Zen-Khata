// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Zen Khata';

  @override
  String get businessDashboard => 'Business Dashboard';

  @override
  String get totalReceivable => 'Total Receivable';

  @override
  String get totalPayable => 'Total Payable';

  @override
  String get netCashBalance => 'Net Cash Balance';

  @override
  String get cashFlowAnalytics => 'Cash Flow Analytics';

  @override
  String get recentActivity => 'Recent Activity';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get biometricLock => 'Biometric App Lock';

  @override
  String get biometricLockDesc =>
      'Secure your ledger data with device authentication';

  @override
  String get edit => 'Edit';

  @override
  String get delete => 'Delete';

  @override
  String get deleteConfirmation =>
      'Are you sure you want to delete this record?';

  @override
  String get deleteWarning =>
      'This will remove the transaction from your ledger.';

  @override
  String get cancel => 'Cancel';

  @override
  String get undo => 'Undo';

  @override
  String get transactionDeleted => 'Transaction deleted';

  @override
  String get transactionRestored => 'Transaction restored';

  @override
  String get addCustomer => 'Add Customer';

  @override
  String get cashIn => 'Cash In';

  @override
  String get cashOut => 'Cash Out';

  @override
  String get daily => 'Daily';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';
}
