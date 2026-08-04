library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../providers/bills_list_provider.dart';
import '../widgets/bill_card.dart';
import '../../../../core/theme/app_colors.dart';

class BillsListScreen extends ConsumerStatefulWidget {
  const BillsListScreen({super.key});

  @override
  ConsumerState<BillsListScreen> createState() => _BillsListScreenState();
}

class _BillsListScreenState extends ConsumerState<BillsListScreen> {
  String _filter = 'all'; // 'all' | 'unpaid' | 'partial' | 'paid'

  @override
  Widget build(BuildContext context) {
    final billsAsync = ref.watch(billsListProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cs = Theme.of(context).colorScheme;
    final fmt = NumberFormat('#,##,##0.00', 'en_IN');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bills & Invoices'),
        actions: [
          IconButton(
            onPressed: () => ref.read(billsListProvider.notifier).refresh(),
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: billsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline_rounded, size: 48, color: AppColors.expense),
              const SizedBox(height: 16),
              Text('Failed to load bills', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(err.toString(), style: GoogleFonts.inter(color: AppColors.grey500)),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => ref.read(billsListProvider.notifier).refresh(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (bills) {
          final totalSales = bills.fold(0.0, (sum, b) => sum + b.amount);
          final totalPaid = bills.fold(0.0, (sum, b) => sum + b.amountPaid);
          final totalPending = totalSales - totalPaid;

          var filtered = bills;
          if (_filter != 'all') {
            filtered = bills.where((b) => b.status == _filter).toList();
          }

          return RefreshIndicator(
            onRefresh: () async => ref.read(billsListProvider.notifier).refresh(),
            child: CustomScrollView(
              slivers: [
                // Summary Stat Header Strip
                SliverToBoxAdapter(
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isDark ? AppColors.darkCard : Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: isDark ? 0.25 : 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _StatColumn(
                          label: 'Total Invoiced',
                          value: 'Rs. ${fmt.format(totalSales)}',
                        ),
                        _StatColumn(
                          label: 'Total Received',
                          value: 'Rs. ${fmt.format(totalPaid)}',
                          color: AppColors.incomeDark,
                        ),
                        _StatColumn(
                          label: 'Balance Due',
                          value: 'Rs. ${fmt.format(totalPending)}',
                          color: totalPending > 0 ? AppColors.expenseDark : null,
                        ),
                      ],
                    ),
                  ),
                ),

                // Filter chips Row
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 6),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _FilterChip(
                            label: 'All Bills',
                            selected: _filter == 'all',
                            onSelected: (val) => setState(() => _filter = 'all'),
                          ),
                          const SizedBox(width: 8),
                          _FilterChip(
                            label: 'Unpaid',
                            selected: _filter == 'unpaid',
                            onSelected: (val) => setState(() => _filter = 'unpaid'),
                            selectedColor: AppColors.expense.withValues(alpha: 0.12),
                            textColor: AppColors.expenseDark,
                          ),
                          const SizedBox(width: 8),
                          _FilterChip(
                            label: 'Partial',
                            selected: _filter == 'partial',
                            onSelected: (val) => setState(() => _filter = 'partial'),
                            selectedColor: AppColors.warning.withValues(alpha: 0.15),
                            textColor: AppColors.warningDark,
                          ),
                          const SizedBox(width: 8),
                          _FilterChip(
                            label: 'Paid',
                            selected: _filter == 'paid',
                            onSelected: (val) => setState(() => _filter = 'paid'),
                            selectedColor: AppColors.income.withValues(alpha: 0.12),
                            textColor: AppColors.incomeDark,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Empty state
                if (filtered.isEmpty)
                  SliverFillRemaining(
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                color: cs.primaryContainer.withValues(alpha: 0.4),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.receipt_long_rounded,
                                size: 40,
                                color: cs.primary,
                              ),
                            ).animate().scale(duration: 400.ms, curve: Curves.elasticOut),
                            const SizedBox(height: 20),
                            Text(
                              _filter != 'all' ? 'No Matching Bills' : 'No Bills & Invoices',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _filter != 'all'
                                  ? 'Try changing your filter settings.'
                                  : 'Create professional bills for your clients to track credit balances and status logs.',
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: AppColors.grey500,
                                height: 1.5,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                // List of Bills
                if (filtered.isNotEmpty)
                  SliverPadding(
                    padding: const EdgeInsets.only(bottom: 100),
                    sliver: SliverList.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, i) {
                        final bill = filtered[i];
                        return BillCard(
                          bill: bill,
                          onTap: () => context.push('/home/more/bills/${bill.id}'),
                        )
                            .animate()
                            .fadeIn(delay: (i * 30).ms, duration: 250.ms)
                            .slideX(begin: 0.04, delay: (i * 30).ms, duration: 250.ms);
                      },
                    ),
                  ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/home/more/bills/add'),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Invoice'),
      ),
    );
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn({
    required this.label,
    required this.value,
    this.color,
  });

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: AppColors.grey400,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onSelected,
    this.selectedColor,
    this.textColor,
  });

  final String label;
  final bool selected;
  final ValueChanged<bool> onSelected;
  final Color? selectedColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: onSelected,
      selectedColor: selectedColor,
      labelStyle: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: selected ? FontWeight.w700 : null,
        color: selected ? textColor : null,
      ),
    );
  }
}
