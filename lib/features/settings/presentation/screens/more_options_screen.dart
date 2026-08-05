/// more_options_screen.dart
///
/// Main hub for the "More" tab: displays profile info, business tools
/// (Bills, Staff, Expense, QR Pay), settings, and admin shortcuts.

library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../routing/route_names.dart';
import '../../../../shared/widgets/zenvyro_footer.dart';
import '../../../auth_kyc/presentation/providers/sign_in_provider.dart';

class MoreOptionsScreen extends ConsumerStatefulWidget {
  const MoreOptionsScreen({super.key});

  @override
  ConsumerState<MoreOptionsScreen> createState() => _MoreOptionsScreenState();
}

class _MoreOptionsScreenState extends ConsumerState<MoreOptionsScreen> {
  Map<String, dynamic>? _profile;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final client = Supabase.instance.client;
    final userId = client.auth.currentUser?.id;
    if (userId == null) {
      if (mounted) setState(() => _isLoading = false);
      return;
    }

    try {
      final data = await client
          .from('profiles')
          .select('full_name, email, business_name, kyc_status, role')
          .eq('id', userId)
          .maybeSingle();

      if (mounted) {
        setState(() {
          _profile = data;
          _isLoading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final email = _profile?['email'] as String? ??
        Supabase.instance.client.auth.currentUser?.email ??
        'User';
    final rawName = _profile?['full_name'] as String?;
    final businessName = _profile?['business_name'] as String?;
    final kycStatus = _profile?['kyc_status'] as String? ?? 'not_submitted';
    final role = _profile?['role'] as String? ?? 'user';
    final isAdmin = role == 'admin';

    // Display Name calculation
    final String displayName;
    if (rawName != null && rawName.trim().isNotEmpty) {
      displayName = rawName.trim();
    } else if (email.contains('@')) {
      displayName = email.split('@').first.replaceAll('.', ' ');
    } else {
      displayName = 'Zen Khata User';
    }

    final initial = displayName.isNotEmpty ? displayName[0].toUpperCase() : 'U';

    return Scaffold(
      backgroundColor: AppColors.grey50,
      appBar: AppBar(
        title: Text(
          'More Options',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: AppColors.blueDark,
        elevation: 0,
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: Colors.white),
            onPressed: () {
              setState(() => _isLoading = true);
              _loadProfile();
            },
            tooltip: 'Refresh Profile',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _loadProfile,
        color: AppColors.blueMid,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── 1. Profile Header Card ──
              _buildProfileCard(
                context,
                displayName: displayName,
                email: email,
                businessName: businessName,
                initial: initial,
                kycStatus: kycStatus,
                isAdmin: isAdmin,
              ).animate().fadeIn().slideY(begin: 0.05, end: 0),

              const SizedBox(height: 16),

              // ── Admin Panel Shortcut (if Admin) ──
              if (isAdmin) ...[
                _buildAdminBanner(context)
                    .animate(delay: 50.ms)
                    .fadeIn()
                    .slideY(begin: 0.05, end: 0),
                const SizedBox(height: 16),
              ],

              // ── 2. Business Tools Section ──
              _buildSectionHeader('BUSINESS TOOLS'),
              const SizedBox(height: 8),
              _buildMenuItem(
                context,
                icon: Icons.receipt_long_rounded,
                iconColor: const Color(0xFF2563EB),
                title: 'Bills & Invoices',
                subtitle: 'Create customer bills and export PDF invoices',
                onTap: () => context.push('/home/more/bills'),
              ),
              const SizedBox(height: 8),
              _buildMenuItem(
                context,
                icon: Icons.people_alt_rounded,
                iconColor: const Color(0xFF059669),
                title: 'Staff & Payroll',
                subtitle: 'Manage staff, attendance, and salary ledgers',
                onTap: () => context.push('/home/more/staff'),
              ),
              const SizedBox(height: 8),
              _buildMenuItem(
                context,
                icon: Icons.account_balance_wallet_rounded,
                iconColor: const Color(0xFFD97706),
                title: 'Expense Tracker',
                subtitle: 'Track operational and business expenses',
                onTap: () => context.push('/home/more/expense'),
              ),
              const SizedBox(height: 8),
              _buildMenuItem(
                context,
                icon: Icons.qr_code_2_rounded,
                iconColor: const Color(0xFF7C3AED),
                title: 'QR Code Payments',
                subtitle: 'Collect payment via Raast, Easypaisa, JazzCash & UPI',
                onTap: () => context.push('/home/payments/qr'),
              ),

              const SizedBox(height: 20),

              // ── 3. App & Security Section ──
              _buildSectionHeader('PREFERENCES & SECURITY'),
              const SizedBox(height: 8),
              _buildMenuItem(
                context,
                icon: Icons.person_outline_rounded,
                iconColor: AppColors.blueMid,
                title: 'Account Settings',
                subtitle: 'Edit profile name, phone number, and address',
                onTap: () => context.push('/home/more/settings'),
              ),
              const SizedBox(height: 8),
              _buildMenuItem(
                context,
                icon: Icons.lock_outline_rounded,
                iconColor: AppColors.grey700,
                title: 'Security & PIN Lock',
                subtitle: 'Manage PIN code and biometric lock',
                onTap: () => context.push('/home/more/settings'),
              ),
              const SizedBox(height: 8),
              _buildMenuItem(
                context,
                icon: Icons.help_outline_rounded,
                iconColor: AppColors.grey600,
                title: 'Help & Support',
                subtitle: 'Contact support@zenvyro.com or view FAQs',
                onTap: () => _showSupportDialog(context),
              ),

              const SizedBox(height: 24),

              // ── 4. Sign Out Button ──
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () => _confirmSignOut(context),
                  icon: const Icon(Icons.logout_rounded, color: AppColors.error),
                  label: Text(
                    'Sign Out Account',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      color: AppColors.error,
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: const BorderSide(color: AppColors.error),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),
              const Center(child: ZenvyroFooter()),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ── Widgets Helpers ──

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppColors.grey500,
        letterSpacing: 1.0,
      ),
    );
  }

  Widget _buildProfileCard(
    BuildContext context, {
    required String displayName,
    required String email,
    required String? businessName,
    required String initial,
    required String kycStatus,
    required bool isAdmin,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(color: AppColors.grey200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [AppColors.blueDark, AppColors.blueBright],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Center(
                child: Text(
                  initial,
                  style: GoogleFonts.inter(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          displayName,
                          style: GoogleFonts.inter(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.grey900,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isAdmin) ...[
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.blueDark,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'ADMIN',
                            style: GoogleFonts.inter(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    email,
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      color: AppColors.grey600,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (businessName != null && businessName.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      businessName,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: AppColors.grey800,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  const SizedBox(height: 6),
                  _buildKycBadge(kycStatus),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAdminBanner(BuildContext context) {
    return InkWell(
      onTap: () => context.go('/admin'),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.15),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.admin_panel_settings_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Admin Operations Panel',
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'KYC queue, user controls & system stats',
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: Colors.white,
              size: 24,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKycBadge(String status) {
    final (color, label) = switch (status) {
      'approved' => (AppColors.kycApproved, 'KYC Verified ✓'),
      'rejected' => (AppColors.kycRejected, 'KYC Rejected ✖'),
      'pending' => (AppColors.kycPending, 'KYC Pending ⏳'),
      _ => (AppColors.grey500, 'KYC Not Submitted'),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required Color iconColor,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.grey200),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.grey900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: AppColors.grey500,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppColors.grey400,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSupportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.help_outline_rounded, color: AppColors.blueMid),
            const SizedBox(width: 10),
            Text('Help & Support',
                style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'For technical support, account assistance, or feedback, please contact Zenvyro Labs team:',
              style: GoogleFonts.inter(fontSize: 13),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.grey100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.email_outlined,
                      size: 18, color: AppColors.blueDark),
                  const SizedBox(width: 8),
                  Text(
                    'support@zenvyro.com',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(),
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.blueDark,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _confirmSignOut(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Sign Out?',
            style: GoogleFonts.inter(fontWeight: FontWeight.bold)),
        content: Text(
          'Are you sure you want to log out of Zen Khata?',
          style: GoogleFonts.inter(fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.of(ctx).pop();
              await ref.read(signInNotifierProvider.notifier).signOut();
            },
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.error,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}
