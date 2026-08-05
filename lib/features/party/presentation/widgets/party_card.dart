/// party_card.dart
///
/// Reusable card for a single party row in the Party list.
/// Tapping navigates to the party's ledger screen.

library;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/party_entity.dart';
import '../../../../core/theme/app_colors.dart';

class PartyCard extends StatelessWidget {
  const PartyCard({
    super.key,
    required this.party,
    required this.onTap,
    this.onEdit,
    this.onDelete,
  });

  final PartyEntity party;
  final VoidCallback onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fmt = NumberFormat('#,##,##0.00', 'en_IN');

    final isCustomer = party.type == 'customer';
    final balance = party.balance;
    final isPositive = balance > 0;
    final isZero = balance == 0;

    final balanceColor = isZero
        ? AppColors.grey400
        : isPositive
            ? AppColors.incomeDark
            : AppColors.expenseDark;

    final balanceLabel = isZero
        ? 'Settled'
        : isPositive
            ? 'will give'
            : 'will get';

    // Avatar color based on type
    final avatarBg = isCustomer
        ? AppColors.blueLight
        : const Color(0xFFFFF3E0);
    final avatarFg = isCustomer
        ? AppColors.blueMid
        : const Color(0xFFE65100);

    final initials = _initials(party.name);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              // ── Avatar ──────────────────────────────────────────────────
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: isDark
                      ? (isCustomer
                          ? AppColors.blueMid.withValues(alpha: 0.2)
                          : Colors.orange.withValues(alpha: 0.15))
                      : avatarBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.center,
                child: Text(
                  initials,
                  style: GoogleFonts.inter(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: isDark ? cs.primary : avatarFg,
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // ── Name + phone + type badge ───────────────────────────────
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            party.name,
                            style: Theme.of(context).textTheme.titleSmall,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        _TypeBadge(type: party.type),
                      ],
                    ),
                    if (party.phone != null && party.phone!.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Icon(
                            Icons.phone_outlined,
                            size: 12,
                            color: AppColors.grey400,
                          ),
                          const SizedBox(width: 3),
                          Text(
                            party.phone!,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: AppColors.grey500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),

              // ── Balance ─────────────────────────────────────────────────
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Rs. ${fmt.format(balance.abs())}',
                    style: GoogleFonts.inter(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: balanceColor,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    balanceLabel,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: isZero ? AppColors.grey400 : balanceColor.withValues(alpha: 0.75),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 4),
              if (onEdit != null || onDelete != null)
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert_rounded, size: 20),
                  onSelected: (val) {
                    if (val == 'edit') onEdit?.call();
                    if (val == 'delete') onDelete?.call();
                  },
                  itemBuilder: (context) => [
                    if (onEdit != null)
                      const PopupMenuItem(
                        value: 'edit',
                        child: Row(
                          children: [
                            Icon(Icons.edit_rounded, size: 18),
                            SizedBox(width: 8),
                            Text('Edit'),
                          ],
                        ),
                      ),
                    if (onDelete != null)
                      const PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          children: [
                            Icon(Icons.delete_rounded, size: 18, color: AppColors.expense),
                            SizedBox(width: 8),
                            Text('Delete', style: TextStyle(color: AppColors.expense)),
                          ],
                        ),
                      ),
                  ],
                )
              else
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: AppColors.grey300,
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _initials(String name) {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty) return '?';
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }
}

/// Small badge showing "Customer" or "Supplier".
class _TypeBadge extends StatelessWidget {
  const _TypeBadge({required this.type});

  final String type;

  @override
  Widget build(BuildContext context) {
    final isCustomer = type == 'customer';
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bg = isCustomer
        ? (isDark
            ? AppColors.blueMid.withValues(alpha: 0.2)
            : AppColors.blueLight)
        : (isDark
            ? Colors.orange.withValues(alpha: 0.15)
            : const Color(0xFFFFF3E0));

    final fg = isCustomer ? AppColors.blueMid : const Color(0xFFE65100);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        isCustomer ? 'Customer' : 'Supplier',
        style: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: fg,
        ),
      ),
    );
  }
}
