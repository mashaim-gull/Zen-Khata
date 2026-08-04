/// party_summary_header.dart
///
/// Horizontal summary bar pinned above the Party list.
/// Computes total receivable (customers with positive balance) and
/// total payable (suppliers / parties with negative balance) from the
/// already-loaded list of [PartyEntity] objects — no extra network call.

library;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/party_entity.dart';
import '../../../../core/theme/app_colors.dart';

class PartySummaryHeader extends StatelessWidget {
  const PartySummaryHeader({super.key, required this.parties});

  final List<PartyEntity> parties;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Receivable: positive balance (party owes you)
    final receivable = parties.fold<double>(
      0,
      (sum, p) => p.balance > 0 ? sum + p.balance : sum,
    );
    // Payable: negative balance (you owe the party)
    final payable = parties.fold<double>(
      0,
      (sum, p) => p.balance < 0 ? sum + p.balance.abs() : sum,
    );

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      child: Row(
        children: [
          Expanded(
            child: _SummaryChip(
              label: 'Total Receivable',
              amount: receivable,
              icon: Icons.arrow_downward_rounded,
              gradient: AppColors.incomeGradient,
              textColor: Colors.white,
              isDark: isDark,
              cs: cs,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _SummaryChip(
              label: 'Total Payable',
              amount: payable,
              icon: Icons.arrow_upward_rounded,
              gradient: AppColors.expenseGradient,
              textColor: Colors.white,
              isDark: isDark,
              cs: cs,
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryChip extends StatelessWidget {
  const _SummaryChip({
    required this.label,
    required this.amount,
    required this.icon,
    required this.gradient,
    required this.textColor,
    required this.isDark,
    required this.cs,
  });

  final String label;
  final double amount;
  final IconData icon;
  final LinearGradient gradient;
  final Color textColor;
  final bool isDark;
  final ColorScheme cs;

  @override
  Widget build(BuildContext context) {
    final fmt = NumberFormat('#,##,##0.00', 'en_IN');

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: gradient.colors.first.withValues(alpha: 0.25),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  'Rs. ${fmt.format(amount)}',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
