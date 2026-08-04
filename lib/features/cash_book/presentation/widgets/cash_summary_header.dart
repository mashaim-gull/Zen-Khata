library;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/cash_entry_entity.dart';
import '../../../../core/theme/app_colors.dart';

class CashSummaryHeader extends StatelessWidget {
  const CashSummaryHeader({super.key, required this.entries});

  final List<CashEntryEntity> entries;

  @override
  Widget build(BuildContext context) {
    final income =
        entries.where((e) => e.type == 'income').fold(0.0, (s, e) => s + e.amount);
    final expense =
        entries.where((e) => e.type == 'expense').fold(0.0, (s, e) => s + e.amount);
    final net = income - expense;

    final fmt = NumberFormat('#,##,##0.00', 'en_IN');
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _StatChip(
            label: 'Income',
            value: 'Rs. ${fmt.format(income)}',
            gradient: AppColors.incomeGradient,
            icon: Icons.arrow_downward_rounded,
          ),
          const SizedBox(width: 8),
          _StatChip(
            label: 'Expense',
            value: 'Rs. ${fmt.format(expense)}',
            gradient: AppColors.expenseGradient,
            icon: Icons.arrow_upward_rounded,
          ),
          const SizedBox(width: 8),
          _StatChip(
            label: 'Net',
            value: '${net >= 0 ? "+" : ""}Rs. ${fmt.format(net)}',
            gradient: net >= 0 ? AppColors.incomeGradient : AppColors.expenseGradient,
            icon: net >= 0 ? Icons.trending_up_rounded : Icons.trending_down_rounded,
          ),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({
    required this.label,
    required this.value,
    required this.gradient,
    required this.icon,
  });

  final String label;
  final String value;
  final LinearGradient gradient;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 13, color: Colors.white),
                const SizedBox(width: 3),
                Text(
                  label,
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
