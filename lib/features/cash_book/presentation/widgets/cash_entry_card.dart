library;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/cash_entry_entity.dart';
import '../../../../core/theme/app_colors.dart';

class CashEntryCard extends StatelessWidget {
  const CashEntryCard({super.key, required this.entry, this.onEdit, this.onDelete});

  final CashEntryEntity entry;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fmt = NumberFormat('#,##,##0.00', 'en_IN');
    final dateFmt = DateFormat('dd MMM yyyy');

    final isIncome = entry.type == 'income';
    final amtColor = isIncome ? AppColors.incomeDark : AppColors.expenseDark;

    IconData categoryIcon;
    switch (entry.category.toLowerCase()) {
      case 'sales':
        categoryIcon = Icons.point_of_sale_rounded;
        break;
      case 'refund':
        categoryIcon = Icons.keyboard_return_rounded;
        break;
      case 'purchase':
        categoryIcon = Icons.shopping_bag_rounded;
        break;
      case 'rent':
        categoryIcon = Icons.home_work_rounded;
        break;
      case 'salary':
        categoryIcon = Icons.payments_rounded;
        break;
      case 'transport':
        categoryIcon = Icons.local_shipping_rounded;
        break;
      case 'utilities':
        categoryIcon = Icons.build_circle_rounded;
        break;
      default:
        categoryIcon = isIncome ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded;
    }

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 0,
      color: isDark ? AppColors.darkCard : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isDark ? AppColors.darkDivider : AppColors.grey100,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: amtColor.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            categoryIcon,
            color: amtColor,
            size: 20,
          ),
        ),
        title: Row(
          children: [
            Expanded(
              child: Text(
                entry.category,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              '${isIncome ? "+" : "-"} Rs. ${fmt.format(entry.amount)}',
              style: GoogleFonts.inter(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: amtColor,
              ),
            ),
          ],
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4.0),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  entry.description ?? 'No notes added',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: AppColors.grey500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                dateFmt.format(entry.entryDate),
                style: GoogleFonts.inter(
                  fontSize: 11,
                  color: AppColors.grey400,
                ),
              ),
            ],
          ),
        ),
        trailing: (onEdit != null || onDelete != null)
            ? PopupMenuButton<String>(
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
            : null,
      ),
    );
  }
}
