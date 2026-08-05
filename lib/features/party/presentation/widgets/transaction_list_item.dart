/// transaction_list_item.dart
///
/// A single row in the party ledger.
/// Shows: date, description (if any), credit/debit pill, running balance.
///
/// Convention used throughout the Party module:
///   debit  → party owes you more  (you gave goods / issued credit)
///   credit → party's debt reduces (they paid you, or you paid supplier)

library;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/transaction_entity.dart';
import '../../../../core/theme/app_colors.dart';

class TransactionListItem extends StatelessWidget {
  const TransactionListItem({
    super.key,
    required this.transaction,
    required this.runningBalance,
    required this.isFirst,
    this.onEdit,
    this.onDelete,
  });

  final TransactionEntity transaction;

  /// Balance after applying this transaction (computed by the parent).
  final double runningBalance;

  /// Whether this is the first (most-recent) item — adds top divider.
  final bool isFirst;

  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cs = Theme.of(context).colorScheme;

    final isDebit = transaction.type == 'debit';
    final amtFmt = NumberFormat('#,##,##0.00', 'en_IN');
    final dateFmt = DateFormat('dd MMM yyyy');

    final amountColor = isDebit ? AppColors.expenseDark : AppColors.incomeDark;
    final amountText = isDebit
        ? '- Rs. ${amtFmt.format(transaction.amount)}'
        : '+ Rs. ${amtFmt.format(transaction.amount)}';

    final bgColor = isDebit
        ? (isDark
            ? AppColors.expense.withValues(alpha: 0.06)
            : AppColors.expense.withValues(alpha: 0.04))
        : (isDark
            ? AppColors.income.withValues(alpha: 0.06)
            : AppColors.income.withValues(alpha: 0.04));

    final hasReceipt = transaction.imagePath != null &&
        transaction.imagePath!.isNotEmpty;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 3),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.grey100,
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ── Type icon ─────────────────────────────────────────────────
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                isDebit
                    ? Icons.arrow_upward_rounded
                    : Icons.arrow_downward_rounded,
                color: amountColor,
                size: 20,
              ),
            ),
            const SizedBox(width: 12),

            // ── Date + description ──────────────────────────────────────
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    dateFmt.format(transaction.entryDate),
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : AppColors.grey800,
                    ),
                  ),
                  if (transaction.description != null &&
                      transaction.description!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      transaction.description!,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: AppColors.grey500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  if (hasReceipt) ...[
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(
                          Icons.receipt_long_rounded,
                          size: 12,
                          color: cs.primary.withValues(alpha: 0.7),
                        ),
                        const SizedBox(width: 3),
                        Text(
                          'Receipt attached',
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: cs.primary.withValues(alpha: 0.7),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 10),

            // ── Amount + running balance ────────────────────────────────
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  amountText,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: amountColor,
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Bal: ',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        color: AppColors.grey400,
                      ),
                    ),
                    Text(
                      'Rs. ${amtFmt.format(runningBalance.abs())}',
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: runningBalance >= 0
                            ? AppColors.incomeDark
                            : AppColors.expenseDark,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(width: 8),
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
              ),
          ],
        ),
      ),
    );
  }
}
