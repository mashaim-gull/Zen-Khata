library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/cash_book_list_provider.dart';
import '../widgets/cash_entry_card.dart';
import '../widgets/cash_summary_header.dart';
import '../widgets/add_cash_entry_bottom_sheet.dart';
import '../../../../core/theme/app_colors.dart';

class CashBookScreen extends ConsumerWidget {
  const CashBookScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entriesAsync = ref.watch(cashBookListProvider);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cash Book'),
        actions: [
          IconButton(
            onPressed: () => ref.read(cashBookListProvider.notifier).refresh(),
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: entriesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline_rounded, size: 48, color: AppColors.expense),
              const SizedBox(height: 16),
              Text('Failed to load Cash Book', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(err.toString(), style: GoogleFonts.inter(color: AppColors.grey500)),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => ref.read(cashBookListProvider.notifier).refresh(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (entries) {
          return RefreshIndicator(
            onRefresh: () async => ref.read(cashBookListProvider.notifier).refresh(),
            child: CustomScrollView(
              slivers: [
                // Summary header
                SliverToBoxAdapter(
                  child: CashSummaryHeader(entries: entries)
                      .animate()
                      .fadeIn(duration: 350.ms)
                      .slideY(begin: -0.1, duration: 350.ms),
                ),

                // Title
                if (entries.isNotEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
                      child: Text(
                        'Recent Entries',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: AppColors.grey500,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                  ),

                // Empty state
                if (entries.isEmpty)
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
                                Icons.monetization_on_outlined,
                                size: 40,
                                color: cs.primary,
                              ),
                            ).animate().scale(duration: 400.ms, curve: Curves.elasticOut),
                            const SizedBox(height: 20),
                            Text(
                              'No Cash Entries Yet',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Record daily cash business income and expenses here to keep a day-book.',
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

                // Cash entry cards list
                if (entries.isNotEmpty)
                  SliverPadding(
                    padding: const EdgeInsets.only(bottom: 100),
                    sliver: SliverList.builder(
                      itemCount: entries.length,
                      itemBuilder: (context, i) {
                        return CashEntryCard(entry: entries[i])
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
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            // Outflow (Cash Out / Expense)
            Expanded(
              child: FloatingActionButton.extended(
                heroTag: 'cash_out_fab',
                onPressed: () => showAddCashEntrySheet(context, initialType: 'expense'),
                backgroundColor: AppColors.expenseDark,
                foregroundColor: Colors.white,
                icon: const Icon(Icons.arrow_upward_rounded),
                label: const Text('Cash Out'),
              ),
            ),
            const SizedBox(width: 12),
            // Inflow (Cash In / Income)
            Expanded(
              child: FloatingActionButton.extended(
                heroTag: 'cash_in_fab',
                onPressed: () => showAddCashEntrySheet(context, initialType: 'income'),
                backgroundColor: AppColors.incomeDark,
                foregroundColor: Colors.white,
                icon: const Icon(Icons.arrow_downward_rounded),
                label: const Text('Cash In'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
