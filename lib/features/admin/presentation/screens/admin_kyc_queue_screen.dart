/// admin_kyc_queue_screen.dart
///
/// Lists KYC submissions grouped by status tab (Pending / Approved / Rejected).

library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/kyc_submission_entity.dart';
import '../providers/admin_providers.dart';

class AdminKycQueueScreen extends ConsumerStatefulWidget {
  const AdminKycQueueScreen({super.key});

  @override
  ConsumerState<AdminKycQueueScreen> createState() =>
      _AdminKycQueueScreenState();
}

class _AdminKycQueueScreenState
    extends ConsumerState<AdminKycQueueScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  static const _tabs = [
    ('pending', 'Pending', AppColors.kycPending),
    ('approved', 'Approved', AppColors.kycApproved),
    ('rejected', 'Rejected', AppColors.kycRejected),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'KYC Queue',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        backgroundColor: AppColors.blueDark,
        foregroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.white),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white54,
          indicatorColor: Colors.white,
          tabs: _tabs
              .map((t) => Tab(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                              color: t.$3, shape: BoxShape.circle),
                        ),
                        const SizedBox(width: 6),
                        Text(t.$2),
                      ],
                    ),
                  ))
              .toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: _tabs
            .map((t) => _KycSubmissionTab(status: t.$1))
            .toList(),
      ),
    );
  }
}

class _KycSubmissionTab extends ConsumerWidget {
  const _KycSubmissionTab({required this.status});
  final String status;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final submissionsAsync =
        ref.watch(kycSubmissionListProvider(status: status));

    return submissionsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => _ErrorView(message: e.toString()),
      data: (list) {
        if (list.isEmpty) return _EmptyView(status: status);
        return RefreshIndicator(
          onRefresh: () async =>
              ref.invalidate(kycSubmissionListProvider(status: status)),
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (ctx, i) =>
                _KycCard(submission: list[i])
                    .animate(delay: (i * 50).ms)
                    .fadeIn()
                    .slideX(begin: 0.05, end: 0),
          ),
        );
      },
    );
  }
}

// ── Submission Card ───────────────────────────────────────────────────────────

class _KycCard extends StatelessWidget {
  const _KycCard({required this.submission});
  final KycSubmissionEntity submission;

  @override
  Widget build(BuildContext context) {
    final dateStr =
        DateFormat('dd MMM yyyy, HH:mm').format(submission.submittedAt);
    final statusColor = _statusColor(submission.status);

    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(14),
      elevation: 1,
      shadowColor: Colors.black12,
      child: InkWell(
        onTap: () => context.go('/admin/kyc-queue/${submission.id}',
            extra: submission),
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              // Avatar
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.blueMid.withValues(alpha: 0.12),
                child: Text(
                  (submission.fullNameExtracted.isNotEmpty
                          ? submission.fullNameExtracted[0]
                          : '?')
                      .toUpperCase(),
                  style: GoogleFonts.inter(
                      fontWeight: FontWeight.w700,
                      color: AppColors.blueMid),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      submission.fullNameExtracted,
                      style: GoogleFonts.inter(
                          fontWeight: FontWeight.w600, fontSize: 14),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      submission.userEmail ?? 'No email',
                      style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurfaceVariant),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      dateStr,
                      style: GoogleFonts.inter(
                          fontSize: 11, color: AppColors.grey400),
                    ),
                  ],
                ),
              ),
              // Status chip
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _statusLabel(submission.status),
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: statusColor,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Icon(Icons.chevron_right_rounded,
                  color: AppColors.grey400, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  Color _statusColor(String status) => switch (status) {
        'approved' => AppColors.kycApproved,
        'rejected' || 'resubmit' => AppColors.kycRejected,
        _ => AppColors.kycPending,
      };

  String _statusLabel(String status) => switch (status) {
        'approved' => 'Approved',
        'rejected' => 'Rejected',
        'resubmit' => 'Resubmit',
        _ => 'Pending',
      };
}

// ── Empty / Error Views ───────────────────────────────────────────────────────

class _EmptyView extends StatelessWidget {
  const _EmptyView({required this.status});
  final String status;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inbox_rounded, size: 64, color: AppColors.grey300),
          const SizedBox(height: 12),
          Text(
            'No ${_label()} submissions',
            style: GoogleFonts.inter(color: AppColors.grey400, fontSize: 15),
          ),
        ],
      ).animate().fadeIn(),
    );
  }

  String _label() => switch (status) {
        'approved' => 'approved',
        'rejected' => 'rejected',
        _ => 'pending',
      };
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline_rounded,
              color: AppColors.error, size: 48),
          const SizedBox(height: 12),
          Text(
            'Failed to load KYC submissions.\nCheck that RLS policies exist for kyc_submissions.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(color: AppColors.error, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style:
                GoogleFonts.inter(fontSize: 11, color: AppColors.grey500),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
