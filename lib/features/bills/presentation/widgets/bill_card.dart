library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/bill_entity.dart';
import '../../../party/presentation/providers/party_list_provider.dart';
import '../../../../core/theme/app_colors.dart';

class BillCard extends ConsumerWidget {
  const BillCard({
    super.key,
    required this.bill,
    required this.onTap,
  });

  final BillEntity bill;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fmt = NumberFormat('#,##,##0.00', 'en_IN');
    final dateFmt = DateFormat('dd MMM yyyy');

    final partiesAsync = ref.watch(partyListProvider);
    final partyName = partiesAsync.maybeWhen(
      data: (list) {
        final p = list.where((x) => x.id == bill.partyId);
        return p.isNotEmpty ? p.first.name : 'Unknown Party';
      },
      orElse: () => 'Loading...',
    );

    Color statusColor;
    String statusLabel;
    switch (bill.status) {
      case 'paid':
        statusColor = AppColors.incomeDark;
        statusLabel = 'PAID';
        break;
      case 'partial':
        statusColor = AppColors.warningDark;
        statusLabel = 'PARTIAL';
        break;
      default:
        statusColor = AppColors.expenseDark;
        statusLabel = 'UNPAID';
    }

    final balance = bill.amount - bill.amountPaid;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      elevation: 0,
      color: isDark ? AppColors.darkCard : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: isDark ? AppColors.darkDivider : AppColors.grey200,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Bill #${bill.billNumber}',
                    style: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.grey500,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      statusLabel,
                      style: GoogleFonts.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: statusColor,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                partyName,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Total',
                        style: GoogleFonts.inter(fontSize: 11, color: AppColors.grey400),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Rs. ${fmt.format(bill.amount)}',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Paid',
                        style: GoogleFonts.inter(fontSize: 11, color: AppColors.grey400),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Rs. ${fmt.format(bill.amountPaid)}',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.incomeDark,
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Balance Due',
                        style: GoogleFonts.inter(fontSize: 11, color: AppColors.grey400),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Rs. ${fmt.format(balance)}',
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: balance > 0 ? AppColors.expenseDark : null,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Divider(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Created: ${dateFmt.format(bill.createdAt)}',
                    style: GoogleFonts.inter(fontSize: 10, color: AppColors.grey400),
                  ),
                  Text(
                    'Due: ${dateFmt.format(bill.dueDate)}',
                    style: GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: balance > 0 && bill.dueDate.isBefore(DateTime.now())
                          ? AppColors.expenseDark
                          : AppColors.grey400,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
