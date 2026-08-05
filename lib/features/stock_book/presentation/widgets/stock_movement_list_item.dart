library;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/stock_movement_entity.dart';
import '../../../../core/theme/app_colors.dart';

class StockMovementListItem extends StatelessWidget {
  const StockMovementListItem({
    super.key,
    required this.movement,
    required this.runningStock,
    required this.unit,
    this.onEdit,
    this.onDelete,
  });

  final StockMovementEntity movement;
  final double runningStock;
  final String unit;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dateFmt = DateFormat('dd MMM yyyy');

    final isIn = movement.type == 'in';
    final accentColor = isIn ? AppColors.incomeDark : AppColors.expenseDark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.grey200,
        ),
      ),
      child: Row(
        children: [
          // Icon indicator
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: accentColor.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isIn ? Icons.add_rounded : Icons.remove_rounded,
              color: accentColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),

          // Movement note & Date
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movement.description ?? (isIn ? 'Stock Added' : 'Stock Removed'),
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Text(
                  dateFmt.format(movement.entryDate),
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    color: AppColors.grey400,
                  ),
                ),
              ],
            ),
          ),

          // Quantity and running total
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${isIn ? "+" : "-"} ${movement.quantity.toStringAsFixed(movement.quantity.truncateToDouble() == movement.quantity ? 0 : 2)}',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: accentColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Bal: ${runningStock.toStringAsFixed(runningStock.truncateToDouble() == runningStock ? 0 : 2)} $unit',
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: AppColors.grey400,
                ),
              ),
            ],
          ),
          if (onEdit != null || onDelete != null) ...[
            const SizedBox(width: 4),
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
            ),
          ],
        ],
      ),
    );
  }
}
