/// admin_kyc_detail_screen.dart
///
/// Full KYC submission review screen for admins.
/// Loads signed URLs for front/back/selfie images.
/// Approve/Reject actions call the KycActionNotifier.

library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/kyc_submission_entity.dart';
import '../providers/admin_providers.dart';

class AdminKycDetailScreen extends ConsumerStatefulWidget {
  const AdminKycDetailScreen({
    super.key,
    required this.submissionId,
    this.submission,
  });

  final String submissionId;

  /// Passed via GoRouter `extra` to avoid a redundant network fetch.
  final KycSubmissionEntity? submission;

  @override
  ConsumerState<AdminKycDetailScreen> createState() =>
      _AdminKycDetailScreenState();
}

class _AdminKycDetailScreenState extends ConsumerState<AdminKycDetailScreen> {
  final _rejectionController = TextEditingController();

  @override
  void dispose() {
    _rejectionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sub = widget.submission;
    if (sub == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('KYC Detail')),
        body: const Center(
          child: Text(
              'Submission not found.\nNavigate from the KYC Queue list.'),
        ),
      );
    }

    final actionState = ref.watch(kycActionNotifierProvider);

    // Show success snackbar and go back
    ref.listen(kycActionNotifierProvider, (prev, next) {
      if (next.hasSuccess && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(next.successMessage!),
          backgroundColor: AppColors.kycApproved,
        ));
        context.pop();
      }
      if (next.hasError && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(next.failure!.message),
          backgroundColor: AppColors.error,
        ));
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Review KYC',
          style: GoogleFonts.inter(fontWeight: FontWeight.w700),
        ),
        backgroundColor: AppColors.blueDark,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User info card
            _InfoCard(submission: sub)
                .animate()
                .fadeIn(duration: 300.ms),

            const SizedBox(height: 20),

            // Images section
            Text(
              'Submitted Documents',
              style: GoogleFonts.inter(
                  fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),

            _KycImageRow(submission: sub)
                .animate()
                .fadeIn(delay: 150.ms),

            const SizedBox(height: 28),

            // Action buttons
            if (sub.isPending) ...[
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: actionState.isLoading
                          ? null
                          : () => _showRejectDialog(context, ref, sub),
                      icon: const Icon(Icons.close_rounded),
                      label: const Text('Reject'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.error,
                        side:
                            const BorderSide(color: AppColors.error),
                        padding:
                            const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: actionState.isLoading
                          ? null
                          : () => _approve(ref, sub),
                      icon: actionState.isLoading
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white))
                          : const Icon(Icons.check_rounded),
                      label: const Text('Approve'),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.kycApproved,
                        padding:
                            const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ],
              ),
            ] else
              _StatusBanner(status: sub.status,
                  reason: sub.rejectionReason),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Future<void> _approve(WidgetRef ref, KycSubmissionEntity sub) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Approve KYC'),
        content: Text(
            'Approve KYC for ${sub.fullNameExtracted}? '
            'They will gain full app access immediately.'),
        actions: [
          TextButton(
              onPressed: () => ctx.pop(false),
              child: const Text('Cancel')),
          FilledButton(
            onPressed: () => ctx.pop(true),
            style: FilledButton.styleFrom(
                backgroundColor: AppColors.kycApproved),
            child: const Text('Approve'),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await ref.read(kycActionNotifierProvider.notifier).approve(
            submissionId: sub.id,
            userId: sub.userId,
          );
    }
  }

  Future<void> _showRejectDialog(
      BuildContext context, WidgetRef ref, KycSubmissionEntity sub) async {
    _rejectionController.clear();
    final reason = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reject KYC'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Enter a clear reason. The user will see this message.',
              style: GoogleFonts.inter(
                  fontSize: 13, color: AppColors.grey500),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _rejectionController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText:
                    'e.g. Documents unclear, CNIC expired, face not visible',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => ctx.pop(null),
              child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final text = _rejectionController.text.trim();
              if (text.isNotEmpty) ctx.pop(text);
            },
            style: FilledButton.styleFrom(
                backgroundColor: AppColors.error),
            child: const Text('Reject'),
          ),
        ],
      ),
    );
    if (reason != null && reason.isNotEmpty) {
      await ref.read(kycActionNotifierProvider.notifier).reject(
            submissionId: sub.id,
            userId: sub.userId,
            reason: reason,
          );
    }
  }
}

// ── Info Card ─────────────────────────────────────────────────────────────────

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.submission});
  final KycSubmissionEntity submission;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
            color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Row(label: 'Name', value: submission.fullNameExtracted),
          const SizedBox(height: 8),
          _Row(label: 'Email', value: submission.userEmail ?? '—'),
          const SizedBox(height: 8),
          _Row(label: 'CNIC', value: submission.cnicNumber),
          const SizedBox(height: 8),
          _Row(label: 'User ID', value: submission.userId),
          const SizedBox(height: 8),
          _Row(
              label: 'Submitted',
              value:
                  '${submission.submittedAt.day}/${submission.submittedAt.month}/${submission.submittedAt.year}'),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            label,
            style: GoogleFonts.inter(
                fontSize: 12,
                color: AppColors.grey500,
                fontWeight: FontWeight.w600),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}

// ── Image Row ─────────────────────────────────────────────────────────────────

class _KycImageRow extends ConsumerWidget {
  const _KycImageRow({required this.submission});
  final KycSubmissionEntity submission;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Expanded(
          child: _KycImage(
            label: 'Front',
            storagePath: submission.frontImagePath,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _KycImage(
            label: 'Back',
            storagePath: submission.backImagePath,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _KycImage(
            label: 'Selfie',
            storagePath: submission.selfiePath,
          ),
        ),
      ],
    );
  }
}

class _KycImage extends ConsumerWidget {
  const _KycImage({required this.label, required this.storagePath});

  final String label;
  final String storagePath;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final urlAsync = ref.watch(kycSignedUrlProvider(storagePath));

    return Column(
      children: [
        Container(
          height: 110,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(10),
          ),
          clipBehavior: Clip.antiAlias,
          child: urlAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, __) => _ImageError(isPermissionLikely: true),
            data: (url) {
              if (url == null) {
                // Explicit null = storage permission error (not loading)
                return _ImageError(isPermissionLikely: true);
              }
              return Image.network(
                url,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    _ImageError(isPermissionLikely: false),
              );
            },
          ),
        ),
        const SizedBox(height: 4),
        Text(label,
            style: GoogleFonts.inter(fontSize: 11, color: AppColors.grey500)),
      ],
    );
  }
}

/// Shown when URL is null (permission error) or fails to load.
/// [isPermissionLikely] true → shows storage-hint message.
class _ImageError extends StatelessWidget {
  const _ImageError({required this.isPermissionLikely});
  final bool isPermissionLikely;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.broken_image_rounded,
              color: AppColors.grey400, size: 28),
          const SizedBox(height: 4),
          Text(
            isPermissionLikely
                ? "Couldn't load\nCheck storage policy"
                : 'Load failed',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 10,
              color: AppColors.grey500,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Status Banner (already reviewed) ─────────────────────────────────────────

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({required this.status, this.reason});
  final String status;
  final String? reason;

  @override
  Widget build(BuildContext context) {
    final isApproved = status == 'approved';
    final color = isApproved ? AppColors.kycApproved : AppColors.kycRejected;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                isApproved
                    ? Icons.check_circle_rounded
                    : Icons.cancel_rounded,
                color: color,
                size: 20,
              ),
              const SizedBox(width: 8),
              Text(
                isApproved ? 'KYC Approved' : 'KYC Rejected',
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700, color: color),
              ),
            ],
          ),
          if (reason != null && reason!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Reason: $reason',
              style: GoogleFonts.inter(fontSize: 13, color: AppColors.grey600),
            ),
          ],
        ],
      ),
    );
  }
}
