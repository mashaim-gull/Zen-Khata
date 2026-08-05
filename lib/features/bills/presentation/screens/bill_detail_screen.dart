library;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../party/presentation/providers/party_list_provider.dart';
import '../providers/bills_list_provider.dart';
import '../providers/bills_action_provider.dart';
import 'add_bill_screen.dart';
import '../../../../core/theme/app_colors.dart';

class BillDetailScreen extends ConsumerWidget {
  const BillDetailScreen({super.key, required this.billId});

  final String billId;

  void _showRecordPaymentSheet(BuildContext context, WidgetRef ref, double totalAmount, double currentPaid) {
    final maxAmountToPay = totalAmount - currentPaid;
    if (maxAmountToPay <= 0) return;

    final controller = TextEditingController();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        final viewInsets = MediaQuery.viewInsetsOf(context);
        return Padding(
          padding: EdgeInsets.only(bottom: viewInsets.bottom),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: AppColors.grey200,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Text(
                  'Record Payment',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: controller,
                  autofocus: true,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[\d.]')),
                  ],
                  decoration: InputDecoration(
                    labelText: 'Amount Paid',
                    prefixText: 'Rs. ',
                    helperText: 'Max remaining: Rs. ${maxAmountToPay.toStringAsFixed(2)}',
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: () async {
                    final typed = double.tryParse(controller.text.trim()) ?? 0;
                    if (typed <= 0 || typed > maxAmountToPay) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Invalid amount')),
                      );
                      return;
                    }

                    final newPaid = currentPaid + typed;
                    final failure = await ref.read(billsActionProvider.notifier).updatePayment(
                          billId: billId,
                          newAmountPaid: newPaid,
                          totalAmount: totalAmount,
                        );

                    if (context.mounted) {
                      if (failure != null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(failure.message), backgroundColor: AppColors.expense),
                        );
                      } else {
                        Navigator.of(context).pop();
                      }
                    }
                  },
                  child: const Text('Save Payment'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fmt = NumberFormat('#,##,##0.00', 'en_IN');
    final dateFmt = DateFormat('dd MMM yyyy');

    final billAsync = ref.watch(billDetailsProvider(billId));
    final itemsAsync = ref.watch(billItemsProvider(billId));
    final partiesAsync = ref.watch(partyListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bill Details'),
        actions: [
          if (billAsync.valueOrNull != null)
            PopupMenuButton<String>(
              onSelected: (val) async {
                final bill = billAsync.valueOrNull!;
                if (val == 'edit') {
                  final items = itemsAsync.valueOrNull;
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => AddBillScreen(
                        billToEdit: bill,
                        billItemsToEdit: items,
                      ),
                    ),
                  );
                } else if (val == 'delete') {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Delete Bill'),
                      content: const Text('Are you sure you want to delete this bill?'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                        TextButton(
                          onPressed: () => Navigator.pop(ctx, true),
                          style: TextButton.styleFrom(foregroundColor: AppColors.expense),
                          child: const Text('Delete'),
                        ),
                      ],
                    ),
                  );
                  if (confirm == true) {
                    final fail = await ref.read(billsActionProvider.notifier).softDeleteBill(bill.id);
                    if (fail != null && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(fail.message), backgroundColor: AppColors.expense));
                    } else if (context.mounted) {
                      Navigator.pop(context);
                    }
                  }
                }
              },
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: 'edit',
                  child: Row(
                    children: [
                      Icon(Icons.edit_rounded, size: 20),
                      SizedBox(width: 8),
                      Text('Edit Bill'),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete_rounded, size: 20, color: AppColors.expense),
                      SizedBox(width: 8),
                      Text('Delete Bill', style: TextStyle(color: AppColors.expense)),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      body: billAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (bill) {
          if (bill == null) return const Center(child: Text('Bill not found'));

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
              statusLabel = 'PARTIALLY PAID';
              break;
            default:
              statusColor = AppColors.expenseDark;
              statusLabel = 'UNPAID';
          }

          final balance = bill.amount - bill.amountPaid;

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Header Hero Card
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: isDark ? AppColors.darkCard : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isDark ? AppColors.darkDivider : AppColors.grey200,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Bill #${bill.billNumber}',
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.grey500,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              partyName,
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 18),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Bill Amount', style: GoogleFonts.inter(fontSize: 11, color: AppColors.grey400)),
                                    const SizedBox(height: 4),
                                    Text('Rs. ${fmt.format(bill.amount)}', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold)),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Amount Paid', style: GoogleFonts.inter(fontSize: 11, color: AppColors.grey400)),
                                    const SizedBox(height: 4),
                                    Text('Rs. ${fmt.format(bill.amountPaid)}', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.incomeDark)),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text('Balance Due', style: GoogleFonts.inter(fontSize: 11, color: AppColors.grey400)),
                                    const SizedBox(height: 4),
                                    Text('Rs. ${fmt.format(balance)}', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.bold, color: balance > 0 ? AppColors.expenseDark : null)),
                                  ],
                                ),
                              ],
                            ),
                            const Divider(height: 30),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Created: ${dateFmt.format(bill.createdAt)}', style: GoogleFonts.inter(fontSize: 11, color: AppColors.grey400)),
                                Text('Due Date: ${dateFmt.format(bill.dueDate)}', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: balance > 0 && bill.dueDate.isBefore(DateTime.now()) ? AppColors.expenseDark : AppColors.grey500)),
                              ],
                            ),
                            if (bill.notes != null && bill.notes!.isNotEmpty) ...[
                              const Divider(height: 30),
                              Text('Notes', style: GoogleFonts.inter(fontSize: 11, color: AppColors.grey400)),
                              const SizedBox(height: 4),
                              Text(bill.notes!, style: GoogleFonts.inter(fontSize: 13, height: 1.4)),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Line Items Header
                      Text(
                        'Items List',
                        style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),

                      // Line Items Details List
                      itemsAsync.when(
                        loading: () => const Center(child: CircularProgressIndicator()),
                        error: (err, _) => Text('Failed to load items: $err'),
                        data: (items) {
                          if (items.isEmpty) {
                            return Center(
                              child: Padding(
                                padding: const EdgeInsets.only(top: 24.0),
                                child: Text('No items listed.', style: GoogleFonts.inter(color: AppColors.grey400)),
                              ),
                            );
                          }
                          return ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: items.length,
                            itemBuilder: (context, index) {
                              final item = items[index];
                              final subtotal = item.quantity * item.unitPrice;
                              return Container(
                                margin: const EdgeInsets.only(bottom: 8),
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
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.description,
                                            style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${item.quantity.toStringAsFixed(item.quantity.truncate() == item.quantity ? 0 : 2)} units @ Rs. ${fmt.format(item.unitPrice)}',
                                            style: GoogleFonts.inter(fontSize: 12, color: AppColors.grey400),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      'Rs. ${fmt.format(subtotal)}',
                                      style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              // Sticky Payment Actions Bottom Strip
              if (balance > 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.darkCard : Colors.white,
                    border: Border(
                      top: BorderSide(color: isDark ? AppColors.darkDivider : AppColors.grey200),
                    ),
                  ),
                  child: FilledButton.icon(
                    onPressed: () => _showRecordPaymentSheet(context, ref, bill.amount, bill.amountPaid),
                    icon: const Icon(Icons.payment_rounded),
                    label: const Text('Record Partial / Full Payment'),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
