/// route_names.dart
///
/// Compile-time constants for every GoRouter route path.
/// Using constants prevents typos and makes refactoring safe.

library;

abstract final class RouteNames {
  // ─── Root ─────────────────────────────────────────────────────────────────
  static const String splash = '/';

  // ─── Auth / KYC ───────────────────────────────────────────────────────────
  static const String emailInput = '/auth/email-input';
  static const String otpVerify = '/auth/otp-verify';
  static const String pinSetup = '/auth/pin-setup';
  static const String pinUnlock = '/auth/pin-unlock';
  static const String profileSetup = '/auth/kyc/profile-setup';
  static const String kycStatus = '/auth/kyc/status';

  // ─── Main Shell ───────────────────────────────────────────────────────────
  static const String home = '/home';
  static const String party = '/home/party';
  static const String partyDetail = '/home/party/:partyId';
  static const String addParty = '/home/party/add';
  static const String cashBook = '/home/cash-book';
  static const String stockBook = '/home/stock-book';
  static const String stockItemDetail = '/home/stock-book/:itemId';
  static const String dashboard = '/home/dashboard';
  static const String more = '/home/more';

  // ─── Bills ────────────────────────────────────────────────────────────────
  static const String bills = '/home/bills';
  static const String createBill = '/home/bills/create';
  static const String billDetail = '/home/bills/:billId';

  // ─── Staff ────────────────────────────────────────────────────────────────
  static const String staff = '/home/staff';
  static const String addStaff = '/home/staff/add';
  static const String staffDetail = '/home/staff/:staffId';

  // ─── Expenses ─────────────────────────────────────────────────────────────
  static const String expense = '/home/expense';

  // ─── Payments / QR ────────────────────────────────────────────────────────
  static const String payments = '/home/payments';
  static const String qrPay = '/home/payments/qr';

  // ─── Settings ─────────────────────────────────────────────────────────────
  static const String settings = '/home/settings';

  // ─── Admin ────────────────────────────────────────────────────────────────
  static const String adminDashboard = '/admin';
  static const String adminUsers = '/admin/users';
  static const String adminKycQueue = '/admin/kyc-queue';
  static const String adminKycDetail = '/admin/kyc-queue/:submissionId';
  static const String adminBusinesses = '/admin/businesses';
  static const String adminTransactions = '/admin/transactions';
  static const String adminBanners = '/admin/banners';
  static const String adminAnnouncements = '/admin/announcements';
  static const String adminPushNotifications = '/admin/push';
  static const String adminAppSettings = '/admin/app-settings';
  static const String adminReports = '/admin/reports';
}
