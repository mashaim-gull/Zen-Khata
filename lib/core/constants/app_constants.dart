/// app_constants.dart
///
/// Single source of truth for all compile-time constants in Zen Khata.
/// Sensitive runtime keys (Supabase URL, anon key) live here as late-filled
/// String constants.  Before running the app:
///   1. Replace [YOUR_SUPABASE_URL] with your project URL.
///   2. Replace [YOUR_SUPABASE_ANON_KEY] with your project's anon key.
///   3. Never commit real keys to version control — use --dart-define or a
///      .env loader for production CI/CD.

// ignore_for_file: constant_identifier_names

library;

/// ─── Supabase ────────────────────────────────────────────────────────────────
class SupabaseConstants {
  SupabaseConstants._();

  /// Replace these two placeholders once you have a Supabase project.
  static const String url = 'https://dzafmpxzduiyrojtjssb.supabase.co/rest/v1/';
  static const String anonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImR6YWZtcHh6ZHVpeXJvanRqc3NiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODU3NTMxOTksImV4cCI6MjEwMTMyOTE5OX0.oLR0ScIsa02DvtU7W-mSr1ZbV6gxkNMyxShxlwZjqAQ';

  // ── Storage buckets ──────────────────────────────────────────────────────
  /// Private bucket for KYC documents (front/back/selfie).
  /// RLS: only the owning user + admin role can read/write.
  static const String kycBucket = 'kyc-documents';

  /// Public bucket for business logos, stock item photos, etc.
  static const String publicAssetsBucket = 'public-assets';

  // ── Table names ──────────────────────────────────────────────────────────
  static const String profilesTable = 'profiles';
  static const String kycSubmissionsTable = 'kyc_submissions';
  static const String businessesTable = 'businesses';
  static const String partiesTable = 'parties';
  static const String banksTable = 'banks';
  static const String transactionsTable = 'transactions';
  static const String cashBookEntriesTable = 'cash_book_entries';
  static const String stockItemsTable = 'stock_items';
  static const String stockMovementsTable = 'stock_movements';
  static const String billsTable = 'bills';
  static const String billItemsTable = 'bill_items';
  static const String staffMembersTable = 'staff_members';
  static const String attendanceTable = 'attendance';
  static const String salaryAdvancesTable = 'salary_advances';
  static const String salaryRunsTable = 'salary_runs';
  static const String expenseCategoriesTable = 'expense_categories';
  static const String expensesTable = 'expenses';
  static const String appSettingsTable = 'app_settings';
  static const String bannersTable = 'banners';
  static const String announcementsTable = 'announcements';

  // ── Edge Function names ──────────────────────────────────────────────────
  /// Supabase Edge Function that proxies Gemini Vision OCR requests.
  /// Keeps the Gemini API key entirely server-side.
  static const String geminiOcrFunction = 'gemini-ocr';
}

/// ─── App Metadata ────────────────────────────────────────────────────────────
class AppConstants {
  AppConstants._();

  static const String appName = 'Zen Khata';
  static const String brandName = 'Zenvyro Labs';
  static const String poweredByText = 'Powered by Zenvyro Labs';

  /// Minimum version string shown in force-update dialogs.
  /// Controlled via the `app_settings` table key `min_app_version`.
  static const String currentVersion = '1.0.0';
}

/// ─── Hive Box Names ──────────────────────────────────────────────────────────
/// Keep all Hive box name strings in one place to avoid typos.
class HiveBoxNames {
  HiveBoxNames._();

  static const String user = 'user_box';
  static const String business = 'business_box';
  static const String parties = 'parties_box';
  static const String transactions = 'transactions_box';
  static const String cashBook = 'cash_book_box';
  static const String stockItems = 'stock_items_box';
  static const String bills = 'bills_box';
  static const String staff = 'staff_box';
  static const String expenses = 'expenses_box';
  static const String syncQueue = 'sync_queue_box';
  static const String settings = 'settings_box';
}

/// ─── Hive Type IDs ───────────────────────────────────────────────────────────
/// Unique integer IDs for Hive type adapters.  Never reuse a retired ID.
class HiveTypeIds {
  HiveTypeIds._();

  static const int userModel = 0;
  static const int businessModel = 1;
  static const int partyModel = 2;
  static const int transactionModel = 3;
  static const int cashBookEntryModel = 4;
  static const int stockItemModel = 5;
  static const int billModel = 6;
  static const int staffMemberModel = 7;
  static const int expenseModel = 8;
  static const int syncQueueItem = 9;
}

/// ─── FCM Topics ──────────────────────────────────────────────────────────────
class FcmTopics {
  FcmTopics._();

  static const String allUsers = 'all_users';
  static const String announcements = 'announcements';
}

/// ─── KYC Status Values ───────────────────────────────────────────────────────
class KycStatus {
  KycStatus._();

  static const String notSubmitted = 'not_submitted';
  static const String pending = 'pending';
  static const String approved = 'approved';
  static const String rejected = 'rejected';
  static const String resubmit = 'resubmit';
}

/// ─── User Roles ──────────────────────────────────────────────────────────────
class UserRole {
  UserRole._();

  static const String user = 'user';
  static const String admin = 'admin';
}
