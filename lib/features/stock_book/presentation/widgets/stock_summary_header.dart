library;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/stock_item_entity.dart';
import '../../../../core/theme/app_colors.dart';

class StockSummaryHeader extends StatelessWidget {
  const StockSummaryHeader({super.key, required this.items});

  final List<StockItemEntity> items;

  @override
  Widget build(BuildContext context) {
    final total = items.length;
    final lowStock =
        items.where((i) => i.lowStockThreshold > 0 && i.currentStock <= i.lowStockThreshold).length;
    final totalValue = items.fold(0.0, (s, i) {
      final price = i.costPrice ?? 0.0;
      return s + (i.currentStock * price);
    });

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
            label: 'Items',
            value: '$total',
            gradient: AppColors.incomeGradient,
            icon: Icons.inventory_2_rounded,
          ),
          const SizedBox(width: 8),
          _StatChip(
            label: 'Low Stock',
            value: '$lowStock',
            gradient: lowStock > 0 ? AppColors.expenseGradient : AppColors.incomeGradient,
            icon: Icons.warning_amber_rounded,
          ),
          const SizedBox(width: 8),
          _StatChip(
            label: 'Est. Value',
            value: 'Rs. ${fmt.format(totalValue)}',
            gradient: LinearGradient(
              colors: [AppColors.blueMid, AppColors.blueMid.withValues(alpha: 0.7)],
            ),
            icon: Icons.monetization_on_outlined,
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
