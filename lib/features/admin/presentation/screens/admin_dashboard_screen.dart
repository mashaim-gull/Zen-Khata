/// admin_dashboard_screen.dart
///
/// Admin landing screen — shows platform stats and navigation to sub-sections.

library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../auth_kyc/presentation/providers/sign_in_provider.dart';
import '../../domain/repositories/admin_repository.dart';
import '../providers/admin_providers.dart';

class AdminDashboardScreen extends ConsumerWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final statsAsync = ref.watch(platformStatsProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(context, ref),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Stats cards
                statsAsync.when(
                  loading: () => const _StatsLoadingRow(),
                  error: (e, _) => _StatsErrorBanner(e.toString()),
                  data: (s) => _StatsRow(stats: s),
                ),
                const SizedBox(height: 24),

                Text(
                  'Admin Tools',
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
                const SizedBox(height: 12),

                // Quick link grid
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.4,
                  children: [
                    _AdminNavCard(
                      icon: Icons.verified_user_rounded,
                      label: 'KYC Queue',
                      subtitle: 'Review submissions',
                      color: AppColors.kycPending,
                      onTap: () => context.go('/admin/kyc-queue'),
                    ),
                    _AdminNavCard(
                      icon: Icons.people_rounded,
                      label: 'Users',
                      subtitle: 'Manage accounts',
                      color: AppColors.blueMid,
                      onTap: () => context.go('/admin/users'),
                    ),
                    _AdminNavCard(
                      icon: Icons.store_rounded,
                      label: 'Businesses',
                      subtitle: 'Platform businesses',
                      color: AppColors.income,
                      onTap: () => context.go('/admin/businesses'),
                    ),
                    _AdminNavCard(
                      icon: Icons.receipt_long_rounded,
                      label: 'Transactions',
                      subtitle: 'Global ledger',
                      color: AppColors.expense,
                      onTap: () => context.go('/admin/transactions'),
                    ),
                    _AdminNavCard(
                      icon: Icons.campaign_rounded,
                      label: 'Announcements',
                      subtitle: 'Push messages',
                      color: AppColors.kycResubmit,
                      onTap: () => context.go('/admin/announcements'),
                    ),
                    _AdminNavCard(
                      icon: Icons.settings_rounded,
                      label: 'App Settings',
                      subtitle: 'Global config',
                      color: AppColors.grey500,
                      onTap: () => context.go('/admin/app-settings'),
                    ),
                  ],
                ).animate().fadeIn(duration: 400.ms, delay: 200.ms),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildSliverAppBar(BuildContext context, WidgetRef ref) {
    return SliverAppBar(
      expandedHeight: 140,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
          padding: const EdgeInsets.fromLTRB(20, 60, 20, 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Admin Panel',
                      style: GoogleFonts.inter(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'Zen Khata Platform Control',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () async {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Sign Out'),
                      content:
                          const Text('Are you sure you want to sign out?'),
                      actions: [
                        TextButton(
                            onPressed: () => ctx.pop(false),
                            child: const Text('Cancel')),
                        FilledButton(
                            onPressed: () => ctx.pop(true),
                            child: const Text('Sign Out')),
                      ],
                    ),
                  );
                  if (confirm == true) {
                    await ref
                        .read(signInNotifierProvider.notifier)
                        .signOut();
                  }
                },
                icon: const Icon(Icons.logout_rounded, color: Colors.white),
                tooltip: 'Sign Out',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Stats Row ─────────────────────────────────────────────────────────────────

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.stats});
  final PlatformStats stats;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            label: 'Users',
            value: stats.totalUsers.toString(),
            icon: Icons.people_rounded,
            color: AppColors.blueMid,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            label: 'KYC Pending',
            value: stats.pendingKyc.toString(),
            icon: Icons.hourglass_top_rounded,
            color: AppColors.kycPending,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            label: 'Approved',
            value: stats.approvedKyc.toString(),
            icon: Icons.check_circle_rounded,
            color: AppColors.kycApproved,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            label: 'Blocked',
            value: stats.blockedUsers.toString(),
            icon: Icons.block_rounded,
            color: AppColors.error,
          ),
        ),
      ],
    )
        .animate()
        .fadeIn(duration: 400.ms)
        .slideY(begin: 0.2, end: 0, curve: Curves.easeOut);
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 6),
          Text(
            value,
            style: GoogleFonts.inter(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 10,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _StatsLoadingRow extends StatelessWidget {
  const _StatsLoadingRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        4,
        (_) => Expanded(
          child: Container(
            margin: const EdgeInsets.only(right: 10),
            height: 80,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatsErrorBanner extends StatelessWidget {
  const _StatsErrorBanner(this.message);
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.error.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.error.withValues(alpha: 0.2)),
      ),
      child: Text(
        'Stats unavailable — check RLS policies\n$message',
        style: GoogleFonts.inter(fontSize: 12, color: AppColors.error),
      ),
    );
  }
}

// ── Nav Card ──────────────────────────────────────────────────────────────────

class _AdminNavCard extends StatelessWidget {
  const _AdminNavCard({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return Material(
      color: enabled
          ? color.withValues(alpha: 0.08)
          : Theme.of(context).colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
                color: enabled
                    ? color.withValues(alpha: 0.25)
                    : Colors.transparent),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon,
                  color: enabled ? color : AppColors.grey400, size: 28),
              const Spacer(),
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: enabled
                      ? Theme.of(context).colorScheme.onSurface
                      : AppColors.grey400,
                ),
              ),
              Text(
                subtitle,
                style: GoogleFonts.inter(
                    fontSize: 11, color: AppColors.grey500),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
