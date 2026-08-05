/// app_router.dart
///
/// Zen Khata — GoRouter configuration.
///
/// ── Redirect logic ────────────────────────────────────────────────────────
/// The [redirect] callback runs on every navigation attempt and returns:
///   • null          → allow the navigation as-is
///   • a route path  → override the destination
///
/// Decision tree (evaluated top-to-bottom):
///   1. Auth still loading → send to splash (which will resolve later)
///   2. Not authenticated AND trying to reach a protected route → login
///   3. KYC not submitted AND not on a KYC step → kycIdFront
///   4. KYC pending/rejected AND not on status screen → kycStatus
///   5. Admin user trying to reach normal home → adminDashboard
///   6. Normal user trying to reach /admin → home (forbidden)
///   7. Everything else → allow
///
/// ── GoRouter refreshListenable ────────────────────────────────────────────
/// [authStateStream] is bridged to a [Listenable] so GoRouter re-evaluates
/// redirects on every auth change.

library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../features/auth_kyc/presentation/providers/app_lock_provider.dart';
import '../features/auth_kyc/presentation/providers/auth_provider.dart';
import '../features/auth_kyc/presentation/screens/splash_screen.dart';
import '../features/auth_kyc/presentation/screens/email_input_screen.dart';
import '../features/auth_kyc/presentation/screens/otp_verify_screen.dart';
import '../features/auth_kyc/presentation/screens/pin_screen.dart';
import '../features/auth_kyc/presentation/screens/app_lock_screen.dart';
import '../features/auth_kyc/presentation/screens/profile_setup_screen.dart';
import '../features/auth_kyc/presentation/screens/kyc_status_screen.dart';
import '../features/dashboard/presentation/screens/home_shell.dart';
import '../features/party/presentation/screens/party_list_screen.dart';
import '../features/party/presentation/screens/party_ledger_screen.dart';
import '../features/cash_book/presentation/screens/cash_book_screen.dart';
import '../features/stock_book/presentation/screens/stock_book_screen.dart';
import '../features/stock_book/presentation/screens/stock_item_detail_screen.dart';
import '../features/bills/presentation/screens/bills_list_screen.dart';
import '../features/bills/presentation/screens/add_bill_screen.dart';
import '../features/bills/presentation/screens/bill_detail_screen.dart';
import '../features/staff/presentation/screens/staff_list_screen.dart';
import '../features/staff/presentation/screens/attendance_screen.dart';
import '../features/staff/presentation/screens/staff_detail_screen.dart';
import '../features/expense/presentation/screens/expense_list_screen.dart';
import '../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../features/payments/presentation/screens/payments_screen.dart';
import '../features/admin/presentation/screens/admin_dashboard_screen.dart';
import '../features/admin/presentation/screens/admin_kyc_queue_screen.dart';
import '../features/admin/presentation/screens/admin_kyc_detail_screen.dart';
import '../features/admin/presentation/screens/admin_users_screen.dart';
import '../features/admin/presentation/screens/admin_businesses_screen.dart';
import '../features/admin/presentation/screens/admin_transactions_screen.dart';
import '../features/admin/presentation/screens/admin_settings_screen.dart';
import '../features/admin/presentation/screens/admin_announcements_screen.dart';
import '../features/settings/presentation/screens/settings_screen.dart';
import '../features/settings/presentation/screens/more_options_screen.dart';
import '../shared/widgets/coming_soon_screen.dart';
import 'route_names.dart';

part 'app_router.g.dart';

// ─── Listenable bridge ────────────────────────────────────────────────────────

/// Converts the Supabase auth change stream into a [ChangeNotifier] so
/// GoRouter can refresh its redirect logic automatically.
class _AuthNotifier extends ChangeNotifier {
  _AuthNotifier(this._ref) {
    _ref.listen<AsyncValue<AppAuthState>>(
      appAuthStateProvider,
      (_, __) => notifyListeners(),
    );
    _ref.listen<AppLockState>(
      appLockNotifierProvider,
      (_, __) => notifyListeners(),
    );
  }

  final Ref _ref;
}

// ─── Router provider ─────────────────────────────────────────────────────────

@riverpod
GoRouter appRouter(Ref ref) {
  final notifier = _AuthNotifier(ref);

  return GoRouter(
    initialLocation: RouteNames.splash,
    refreshListenable: notifier,
    debugLogDiagnostics: true, // Disable in production builds.

    // ── Global redirect logic ─────────────────────────────────────────────
    redirect: (context, state) {
      final authAsync = ref.read(appAuthStateProvider);
      final lockState = ref.read(appLockNotifierProvider);
      final path = state.uri.path;

      if (authAsync.isLoading || lockState.status == AppLockStatus.loading) {
        return path == RouteNames.splash ? null : RouteNames.splash;
      }

      final authState = authAsync.valueOrNull ?? AppAuthState.unauthenticated;
      final isSplash = path == RouteNames.splash;
      final isOnAuthRoute = path.startsWith('/auth');
      
      // If unauthenticated, allow auth routes (email/otp), redirect else to emailInput
      if (authState == AppAuthState.unauthenticated || authState == AppAuthState.loading) {
        if (isSplash) return null;
        if (path == RouteNames.emailInput || path == RouteNames.otpVerify) return null;
        return RouteNames.emailInput;
      }

      // If we are authenticated but need PIN setup or unlock
      if (lockState.status == AppLockStatus.setup) {
        return path == RouteNames.pinSetup ? null : RouteNames.pinSetup;
      } else if (lockState.status == AppLockStatus.locked) {
        // If locked but on OTP screen (re-verification flow), allow it
        if (path == RouteNames.otpVerify) return null;
        return path == RouteNames.pinUnlock ? null : RouteNames.pinUnlock;
      }

      // Past this point: Authenticated AND Unlocked

      switch (authState) {
        case AppAuthState.kycNotSubmitted:
          if (isSplash || path == RouteNames.profileSetup) return null;
          return RouteNames.profileSetup;

        case AppAuthState.kycPending:
        case AppAuthState.kycRejected:
          if (isSplash || path == RouteNames.kycStatus) return null;
          return RouteNames.kycStatus;

        case AppAuthState.admin:
          if (isSplash || isOnAuthRoute || path.startsWith('/admin')) return null;
          return RouteNames.adminDashboard;

        case AppAuthState.authenticated:
          if (isSplash || isOnAuthRoute) return RouteNames.home;
          if (path.startsWith('/admin')) return RouteNames.home;
          return null;
        
        default:
          return null;
      }
    },

    // ── Route tree ────────────────────────────────────────────────────────
    routes: [
      // Splash
      GoRoute(
        path: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),

      // ── Auth & KYC ──────────────────────────────────────────────────
      GoRoute(
        path: RouteNames.emailInput,
        builder: (context, state) => const EmailInputScreen(),
      ),
      GoRoute(
        path: RouteNames.otpVerify,
        builder: (context, state) {
          final email = state.extra as String? ?? '';
          return OtpVerifyScreen(email: email);
        },
      ),
      GoRoute(
        path: RouteNames.pinSetup,
        builder: (context, state) => const PinScreen(isSetup: true),
      ),
      GoRoute(
        path: RouteNames.pinUnlock,
        builder: (context, state) => const AppLockScreen(),
      ),
      GoRoute(
        path: RouteNames.profileSetup,
        builder: (context, state) => const ProfileSetupScreen(),
      ),
      GoRoute(
        path: RouteNames.kycStatus,
        builder: (context, state) => const KycStatusScreen(),
      ),

      // ── Main App Shell (5 tabs) ──────────────────────────────────────
      GoRoute(
        path: RouteNames.home,
        redirect: (context, state) => RouteNames.party,
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) =>
            HomeShell(navigationShell: shell),
        branches: [
          // Tab 0 — Party
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.party,
                builder: (context, state) => const PartyListScreen(),
                routes: [
                  GoRoute(
                    path: ':partyId',
                    builder: (context, state) {
                      final partyId = state.pathParameters['partyId']!;
                      return PartyLedgerScreen(partyId: partyId);
                    },
                  ),
                ],
              ),
            ],
          ),

          // Tab 1 — Cash Book
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.cashBook,
                builder: (context, state) => const CashBookScreen(),
              ),
            ],
          ),

          // Tab 2 — Stock Book
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.stockBook,
                builder: (context, state) => const StockBookScreen(),
                routes: [
                  GoRoute(
                    path: ':itemId',
                    builder: (context, state) {
                      final itemId = state.pathParameters['itemId']!;
                      return StockItemDetailScreen(itemId: itemId);
                    },
                  ),
                ],
              ),
            ],
          ),

          // Tab 3 — Dashboard
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.dashboard,
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),

          // Tab 4 — More
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RouteNames.more,
                builder: (context, state) => const MoreOptionsScreen(),
                routes: [
                  GoRoute(
                    path: 'bills',
                    builder: (context, state) => const BillsListScreen(),
                    routes: [
                      GoRoute(
                        path: 'add',
                        builder: (context, state) => const AddBillScreen(),
                      ),
                      GoRoute(
                        path: ':billId',
                        builder: (context, state) => BillDetailScreen(
                          billId: state.pathParameters['billId']!,
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'staff',
                    builder: (context, state) => const StaffListScreen(),
                    routes: [
                      GoRoute(
                        path: 'attendance',
                        builder: (context, state) => const AttendanceScreen(),
                      ),
                      GoRoute(
                        path: ':staffId',
                        builder: (context, state) => StaffDetailScreen(
                          staffId: state.pathParameters['staffId']!,
                        ),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'expense',
                    builder: (context, state) => const ExpenseListScreen(),
                  ),
                  GoRoute(
                    path: 'payments',
                    builder: (context, state) => const PaymentsScreen(),
                    routes: [
                      GoRoute(
                        path: 'qr',
                        builder: (context, state) => const PaymentsScreen(),
                      ),
                    ],
                  ),
                  GoRoute(
                    path: 'settings',
                    builder: (context, state) => const SettingsScreen(),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),

      // ── Payments & QR Top-level Routes ──────────────────────────────
      GoRoute(
        path: RouteNames.payments,
        builder: (context, state) => const PaymentsScreen(),
      ),
      GoRoute(
        path: RouteNames.qrPay,
        builder: (context, state) => const PaymentsScreen(),
      ),

      // ── Admin Panel ──────────────────────────────────────────────────
      GoRoute(
        path: RouteNames.adminDashboard,
        builder: (context, state) => const AdminDashboardScreen(),
        routes: [
          GoRoute(
            path: 'users',
            builder: (context, state) => const AdminUsersScreen(),
          ),
          GoRoute(
            path: 'kyc-queue',
            builder: (context, state) => const AdminKycQueueScreen(),
            routes: [
              GoRoute(
                path: ':submissionId',
                builder: (context, state) => AdminKycDetailScreen(
                  submissionId: state.pathParameters['submissionId']!,
                  submission: state.extra as dynamic,
                ),
              ),
            ],
          ),
          GoRoute(
            path: 'businesses',
            builder: (context, state) => const AdminBusinessesScreen(),
          ),
          GoRoute(
            path: 'transactions',
            builder: (context, state) => const AdminTransactionsScreen(),
          ),
          GoRoute(
            path: 'banners',
            builder: (context, state) => const AdminSettingsScreen(),
          ),
          GoRoute(
            path: 'announcements',
            builder: (context, state) => const AdminAnnouncementsScreen(),
          ),
          GoRoute(
            path: 'push',
            builder: (context, state) => const AdminAnnouncementsScreen(),
          ),
          GoRoute(
            path: 'app-settings',
            builder: (context, state) => const AdminSettingsScreen(),
          ),
          GoRoute(
            path: 'reports',
            builder: (context, state) =>
                const ComingSoonScreen(featureName: 'Reports', phase: 8),
          ),
        ],
      ),
    ],

    // ── Global error page ────────────────────────────────────────────────
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline_rounded, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(state.error?.message ?? 'Unknown error'),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () => context.go(RouteNames.home),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
}
