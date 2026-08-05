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
    (null, 'All Users'),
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
      search: _searchQuery.trim().isEmpty ? null : _searchQuery.trim(),
      kycStatus: _kycFilter,
    ));
    final blockState = ref.watch(userBlockNotifierProvider);

    // Show snackbar on block/unblock error
    ref.listen(userBlockNotifierProvider, (prev, next) {
      if (next is AsyncError && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Action failed: ${next.error}'),
          backgroundColor: AppColors.error,
          behavior: SnackBarBehavior.floating,
        ));
      }
    });

    return Scaffold(
      backgroundColor: AppColors.grey50,
      appBar: AppBar(
        title: Text(
          'Users Management',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w700,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        backgroundColor: AppColors.blueDark,
        elevation: 0,
        centerTitle: false,
        iconTheme: const IconThemeData(color: Colors.white),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(116),
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            decoration: const BoxDecoration(
              color: AppColors.blueDark,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search field
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.25),
                      width: 1,
                    ),
                  ),
                  child: TextField(
                    controller: _searchController,
                    style: GoogleFonts.inter(color: Colors.white, fontSize: 14),
                    cursorColor: Colors.white,
                    decoration: InputDecoration(
                      hintText: 'Search by name, email or business…',
                      hintStyle: GoogleFonts.inter(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 13,
                      ),
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        color: Colors.white.withValues(alpha: 0.8),
                        size: 20,
                      ),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.close_rounded,
                                  color: Colors.white70, size: 18),
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding:
                          const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onChanged: (v) => setState(() => _searchQuery = v),
                  ),
                ),
                const SizedBox(height: 12),
                // Custom Filter Pills (replacing buggy M3 FilterChip)
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _kycOptions.map((opt) {
                      final selected = _kycFilter == opt.$1;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: InkWell(
                          onTap: () => setState(() => _kycFilter = opt.$1),
                          borderRadius: BorderRadius.circular(20),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: selected
                                  ? Colors.white
                                  : Colors.white.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: selected
                                    ? Colors.white
                                    : Colors.white.withValues(alpha: 0.25),
                                width: 1,
                              ),
                              boxShadow: selected
                                  ? [
                                      BoxShadow(
                                        color: Colors.black.withValues(alpha: 0.15),
                                        blurRadius: 6,
                                        offset: const Offset(0, 2),
                                      )
                                    ]
                                  : null,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (selected) ...[
                                  Container(
                                    width: 6,
                                    height: 6,
                                    decoration: const BoxDecoration(
                                      color: AppColors.blueDark,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                ],
                                Text(
                                  opt.$2,
                                  style: GoogleFonts.inter(
                                    color: selected
                                        ? AppColors.blueDark
                                        : Colors.white.withValues(alpha: 0.95),
                                    fontSize: 12,
                                    fontWeight: selected
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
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
        loading: () => const Center(
          child: CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.blueMid),
          ),
        ),
        error: (e, _) => _ErrorView(message: e.toString()),
        data: (users) {
          if (users.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.blueLight.withValues(alpha: 0.5),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.people_outline_rounded,
                      size: 48,
                      color: AppColors.blueMid,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No users found',
                    style: GoogleFonts.inter(
                      color: AppColors.grey800,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _searchQuery.isNotEmpty || _kycFilter != null
                        ? 'Try adjusting your search query or filters.'
                        : 'Registered users will appear here.',
                    style: GoogleFonts.inter(
                      color: AppColors.grey500,
                      fontSize: 13,
                    ),
                  ),
                ],
              ).animate().fadeIn(),
            );
          }

          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(adminUserListProvider),
            color: AppColors.blueMid,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: users.length + 1, // Header + Items
              itemBuilder: (ctx, i) {
                if (i == 0) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12, left: 4, right: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'SHOWING ${users.length} USER${users.length == 1 ? '' : 'S'}',
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.grey500,
                            letterSpacing: 0.8,
                          ),
                        ),
                        if (_searchQuery.isNotEmpty || _kycFilter != null)
                          GestureDetector(
                            onTap: () {
                              _searchController.clear();
                              setState(() {
                                _searchQuery = '';
                                _kycFilter = null;
                              });
                            },
                            child: Text(
                              'Reset Filters',
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppColors.blueMid,
                              ),
                            ),
                          ),
                      ],
                    ),
                  );
                }

                final user = users[i - 1];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _UserCard(
                    user: user,
                    isBlockLoading: blockState is AsyncLoading,
                    onToggleBlock: () async {
                      final isBlocked = (user['is_blocked'] as bool?) ?? false;
                      final rawEmail = (user['email'] as String?) ?? 'this user';
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (d) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          title: Row(
                            children: [
                              Icon(
                                isBlocked ? Icons.lock_open_rounded : Icons.block_rounded,
                                color: isBlocked ? AppColors.kycApproved : AppColors.error,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                isBlocked ? 'Unblock User?' : 'Block User?',
                                style: GoogleFonts.inter(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          content: Text(
                            isBlocked
                                ? 'Unblocking $rawEmail will restore app access immediately.'
                                : 'Blocking $rawEmail will immediately sign them out and restrict access.',
                            style: GoogleFonts.inter(fontSize: 14),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.of(d).pop(false),
                              child: Text(
                                'Cancel',
                                style: GoogleFonts.inter(color: AppColors.grey600),
                              ),
                            ),
                            FilledButton(
                              onPressed: () => Navigator.of(d).pop(true),
                              style: FilledButton.styleFrom(
                                backgroundColor:
                                    isBlocked ? AppColors.kycApproved : AppColors.error,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Text(
                                isBlocked ? 'Unblock Access' : 'Block Access',
                                style: GoogleFonts.inter(fontWeight: FontWeight.w600),
                              ),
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
                      .animate(delay: ((i - 1) * 40).ms)
                      .fadeIn()
                      .slideY(begin: 0.05, end: 0),
                );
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
    final rawName = user['full_name'] as String?;
    final email = (user['email'] as String?) ?? 'No email';
    final kycStatus = (user['kyc_status'] as String?) ?? 'not_submitted';
    final isBlocked = (user['is_blocked'] as bool?) ?? false;
    final businessName = user['business_name'] as String?;
    final createdAt = user['created_at'] as String?;

    // Smart Display Name Resolution: fallback to email username if full_name is missing
    final String displayName;
    if (rawName != null && rawName.trim().isNotEmpty) {
      displayName = rawName.trim();
    } else if (email.contains('@')) {
      final handle = email.split('@').first;
      displayName = handle.replaceAll('.', ' ');
    } else {
      displayName = 'User Account';
    }

    // Initial character for Avatar
    final String initial = displayName.isNotEmpty
        ? displayName[0].toUpperCase()
        : 'U';

    final dateStr = createdAt != null
        ? DateFormat('dd MMM yyyy').format(DateTime.parse(createdAt))
        : '';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isBlocked
              ? AppColors.error.withValues(alpha: 0.3)
              : AppColors.grey200,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Avatar
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: isBlocked
                    ? const LinearGradient(
                        colors: [Color(0xFFEF4444), Color(0xFFB91C1C)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      )
                    : const LinearGradient(
                        colors: [AppColors.blueDark, AppColors.blueBright],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                boxShadow: [
                  BoxShadow(
                    color: (isBlocked ? AppColors.error : AppColors.blueMid)
                        .withValues(alpha: 0.25),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  )
                ],
              ),
              child: Center(
                child: Text(
                  initial,
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            // Information Column
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row: Display Name & Blocked Tag
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          displayName,
                          style: GoogleFonts.inter(
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            color: AppColors.grey900,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isBlocked) ...[
                        const SizedBox(width: 6),
                        _Chip('Blocked', AppColors.error, Icons.lock_rounded),
                      ],
                    ],
                  ),
                  const SizedBox(height: 3),
                  // Email Row
                  Row(
                    children: [
                      const Icon(
                        Icons.mail_outline_rounded,
                        size: 13,
                        color: AppColors.grey400,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          email,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: AppColors.grey600,
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  if (businessName != null && businessName.trim().isNotEmpty) ...[
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const Icon(
                          Icons.storefront_rounded,
                          size: 13,
                          color: AppColors.grey400,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            businessName,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: AppColors.grey700,
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 8),
                  // Metadata Badges Row: KYC status + Joined Date
                  Wrap(
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      _KycChip(kycStatus),
                      if (dateStr.isNotEmpty)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.calendar_today_rounded,
                              size: 11,
                              color: AppColors.grey400,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              dateStr,
                              style: GoogleFonts.inter(
                                fontSize: 11,
                                color: AppColors.grey500,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            // Action Button (Block / Unblock)
            isBlockLoading
                ? const Padding(
                    padding: EdgeInsets.all(8),
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.blueMid),
                      ),
                    ),
                  )
                : Container(
                    decoration: BoxDecoration(
                      color: isBlocked
                          ? AppColors.kycApproved.withValues(alpha: 0.1)
                          : AppColors.error.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: IconButton(
                      onPressed: onToggleBlock,
                      constraints: const BoxConstraints(
                        minWidth: 38,
                        minHeight: 38,
                      ),
                      padding: EdgeInsets.zero,
                      icon: Icon(
                        isBlocked
                            ? Icons.lock_open_rounded
                            : Icons.block_rounded,
                        color: isBlocked
                            ? AppColors.kycApproved
                            : AppColors.error,
                        size: 20,
                      ),
                      tooltip: isBlocked ? 'Unblock User' : 'Block User',
                    ),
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
    final (color, label, icon) = switch (status) {
      'approved' => (AppColors.kycApproved, 'KYC Verified', Icons.check_circle_rounded),
      'rejected' => (AppColors.kycRejected, 'KYC Rejected', Icons.cancel_rounded),
      'pending' => (AppColors.kycPending, 'KYC Pending', Icons.hourglass_top_rounded),
      'resubmit' => (AppColors.kycResubmit, 'KYC Resubmit', Icons.refresh_rounded),
      _ => (AppColors.grey400, 'Not Submitted', Icons.remove_circle_outline_rounded),
    };
    return _Chip(label, color, icon);
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.label, this.color, [this.icon]);
  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: color),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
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
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.error_outline_rounded,
                color: AppColors.error,
                size: 40,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Failed to load users',
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.grey900,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Please check your network connection and admin database permissions.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(color: AppColors.grey600, fontSize: 13),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.grey100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                message,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.grey700,
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

