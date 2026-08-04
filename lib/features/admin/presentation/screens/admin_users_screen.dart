/// admin_users_screen.dart
///
/// Searchable, filterable list of all user profiles for admin management.

library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_colors.dart';
import '../providers/admin_providers.dart';

class AdminUsersScreen extends ConsumerStatefulWidget {
  const AdminUsersScreen({super.key});

  @override
  ConsumerState<AdminUsersScreen> createState() => _AdminUsersScreenState();
}

class _AdminUsersScreenState extends ConsumerState<AdminUsersScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  String? _kycFilter;

  static const _kycOptions = [
    (null, 'All'),
    ('pending', 'Pending'),
    ('approved', 'Approved'),
    ('rejected', 'Rejected'),
    ('not_submitted', 'Not Submitted'),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final usersAsync = ref.watch(adminUserListProvider(
      search: _searchQuery.isEmpty ? null : _searchQuery,
      kycStatus: _kycFilter,
    ));
    final blockState = ref.watch(userBlockNotifierProvider);

    // Show snackbar on block/unblock
    ref.listen(userBlockNotifierProvider, (prev, next) {
      if (next is AsyncError && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content:
              Text('Action failed: ${next.error}'),
          backgroundColor: AppColors.error,
        ));
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Users',
          style: GoogleFonts.inter(fontWeight: FontWeight.w700),
        ),
        backgroundColor: AppColors.blueDark,
        foregroundColor: Colors.white,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(100),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 10),
            child: Column(
              children: [
                // Search field
                TextField(
                  controller: _searchController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Search by name or email…',
                    hintStyle: const TextStyle(color: Colors.white54),
                    prefixIcon:
                        const Icon(Icons.search, color: Colors.white54),
                    filled: true,
                    fillColor: Colors.white.withValues(alpha: 0.12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(vertical: 0),
                  ),
                  onChanged: (v) =>
                      setState(() => _searchQuery = v),
                ),
                const SizedBox(height: 8),
                // KYC filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _kycOptions.map((opt) {
                      final selected = _kycFilter == opt.$1;
                      return Padding(
                        padding: const EdgeInsets.only(right: 6),
                        child: FilterChip(
                          label: Text(opt.$2),
                          selected: selected,
                          onSelected: (_) => setState(
                              () => _kycFilter = opt.$1),
                          selectedColor:
                              Colors.white.withValues(alpha: 0.2),
                          labelStyle: TextStyle(
                            color: selected
                                ? Colors.white
                                : Colors.white70,
                            fontSize: 12,
                          ),
                          backgroundColor:
                              Colors.white.withValues(alpha: 0.08),
                          side: BorderSide(
                            color: selected
                                ? Colors.white
                                : Colors.white30,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: usersAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => _ErrorView(message: e.toString()),
        data: (users) {
          if (users.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.people_outline_rounded,
                      size: 64, color: AppColors.grey300),
                  const SizedBox(height: 12),
                  Text('No users found',
                      style: GoogleFonts.inter(
                          color: AppColors.grey400, fontSize: 15)),
                ],
              ).animate().fadeIn(),
            );
          }

          return RefreshIndicator(
            onRefresh: () async =>
                ref.invalidate(adminUserListProvider),
            child: ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: users.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (ctx, i) {
                final user = users[i];
                return _UserCard(
                  user: user,
                  isBlockLoading: blockState is AsyncLoading,
                  onToggleBlock: () async {
                    final isBlocked =
                        (user['is_blocked'] as bool?) ?? false;
                    final confirm = await showDialog<bool>(
                      context: context,
                      builder: (d) => AlertDialog(
                        title: Text(
                            isBlocked ? 'Unblock User?' : 'Block User?'),
                        content: Text(
                          isBlocked
                              ? 'User will regain app access.'
                              : 'User will be immediately signed out and cannot log back in.',
                        ),
                        actions: [
                          TextButton(
                              onPressed: () => Navigator.of(d).pop(false),
                              child: const Text('Cancel')),
                          FilledButton(
                            onPressed: () => Navigator.of(d).pop(true),
                            style: FilledButton.styleFrom(
                              backgroundColor: isBlocked
                                  ? AppColors.kycApproved
                                  : AppColors.error,
                            ),
                            child: Text(
                                isBlocked ? 'Unblock' : 'Block'),
                          ),
                        ],
                      ),
                    );
                    if (confirm == true) {
                      await ref
                          .read(userBlockNotifierProvider.notifier)
                          .setBlocked(
                            userId: user['id'] as String,
                            blocked: !isBlocked,
                          );
                    }
                  },
                )
                    .animate(delay: (i * 40).ms)
                    .fadeIn()
                    .slideX(begin: 0.05, end: 0);
              },
            ),
          );
        },
      ),
    );
  }
}

// ── User Card ─────────────────────────────────────────────────────────────────

class _UserCard extends StatelessWidget {
  const _UserCard({
    required this.user,
    required this.isBlockLoading,
    required this.onToggleBlock,
  });

  final Map<String, dynamic> user;
  final bool isBlockLoading;
  final VoidCallback onToggleBlock;

  @override
  Widget build(BuildContext context) {
    final name = (user['full_name'] as String?) ?? 'Unknown';
    final email = (user['email'] as String?) ?? '—';
    final kycStatus = (user['kyc_status'] as String?) ?? 'not_submitted';
    final isBlocked = (user['is_blocked'] as bool?) ?? false;
    final businessName = user['business_name'] as String?;
    final createdAt = user['created_at'] as String?;
    final dateStr = createdAt != null
        ? DateFormat('dd MMM yyyy')
            .format(DateTime.parse(createdAt))
        : '';

    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(12),
      elevation: 1,
      shadowColor: Colors.black12,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: isBlocked
                  ? AppColors.error.withValues(alpha: 0.12)
                  : AppColors.blueMid.withValues(alpha: 0.12),
              child: Text(
                name.isNotEmpty ? name[0].toUpperCase() : '?',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w700,
                  color: isBlocked ? AppColors.error : AppColors.blueMid,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          name,
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontSize: 13),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isBlocked) ...[
                        const SizedBox(width: 6),
                        _Chip('Blocked', AppColors.error),
                      ],
                    ],
                  ),
                  Text(email,
                      style: GoogleFonts.inter(
                          fontSize: 11, color: AppColors.grey500),
                      overflow: TextOverflow.ellipsis),
                  if (businessName != null) ...[
                    const SizedBox(height: 2),
                    Text(businessName,
                        style: GoogleFonts.inter(
                            fontSize: 11, color: AppColors.grey500),
                        overflow: TextOverflow.ellipsis),
                  ],
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      _KycChip(kycStatus),
                      const SizedBox(width: 6),
                      Text(dateStr,
                          style: GoogleFonts.inter(
                              fontSize: 10, color: AppColors.grey400)),
                    ],
                  ),
                ],
              ),
            ),
            // Block/unblock action
            isBlockLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : IconButton(
                    onPressed: onToggleBlock,
                    icon: Icon(
                      isBlocked
                          ? Icons.lock_open_rounded
                          : Icons.block_rounded,
                      color: isBlocked ? AppColors.kycApproved : AppColors.error,
                      size: 20,
                    ),
                    tooltip: isBlocked ? 'Unblock' : 'Block',
                  ),
          ],
        ),
      ),
    );
  }
}

class _KycChip extends StatelessWidget {
  const _KycChip(this.status);
  final String status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'approved' => AppColors.kycApproved,
      'rejected' || 'resubmit' => AppColors.kycRejected,
      'pending' => AppColors.kycPending,
      _ => AppColors.grey400,
    };
    final label = switch (status) {
      'approved' => 'KYC ✓',
      'rejected' => 'Rejected',
      'pending' => 'Pending',
      'resubmit' => 'Resubmit',
      _ => 'Not Submitted',
    };
    return _Chip(label, color);
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.label, this.color);
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label,
          style: GoogleFonts.inter(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: color)),
    );
  }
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
            'Failed to load users.\nCheck admin RLS policy on profiles table.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(color: AppColors.error),
          ),
          const SizedBox(height: 8),
          Text(message,
              style:
                  GoogleFonts.inter(fontSize: 11, color: AppColors.grey500)),
        ],
      ),
    );
  }
}
