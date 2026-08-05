library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/cash_book_list_provider.dart';
import '../providers/cash_book_action_provider.dart';
import '../widgets/cash_entry_card.dart';
import '../widgets/cash_summary_header.dart';
import '../widgets/add_cash_entry_bottom_sheet.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/export_bottom_sheet.dart';
import '../../../../core/services/export_service.dart';

class CashBookScreen extends ConsumerStatefulWidget {
  const CashBookScreen({super.key});

  @override
  ConsumerState<CashBookScreen> createState() => _CashBookScreenState();
}

class _CashBookScreenState extends ConsumerState<CashBookScreen> {
  final _searchCtrl = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final entriesAsync = ref.watch(cashBookListProvider);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cash Book'),
        actions: [
          IconButton(
            onPressed: () {
              final entries = entriesAsync.valueOrNull;
              if (entries != null) {
                showExportBottomSheet(
                  context,
                  onExportPdf: () {
                    ref.read(exportServiceProvider).exportCashBookPdf(entries);
                  },
                  onExportExcel: () {
                    ref.read(exportServiceProvider).exportCashBookExcel(entries);
                  },
                );
              }
            },
            icon: const Icon(Icons.download_rounded),
            tooltip: 'Export',
          ),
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
        data: (allEntries) {
          final q = _searchQuery.toLowerCase().trim();
          final entries = q.isEmpty
              ? allEntries
              : allEntries.where((e) {
                  return e.category.toLowerCase().contains(q) ||
                      (e.description?.toLowerCase().contains(q) ?? false) ||
                      e.amount.toString().contains(q);
                }).toList();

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

                if (allEntries.isNotEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                      child: TextField(
                        controller: _searchCtrl,
                        decoration: InputDecoration(
                          hintText: 'Search cash entries...',
                          prefixIcon: const Icon(Icons.search_rounded),
                          suffixIcon: _searchQuery.isNotEmpty
                              ? IconButton(
                                  icon: const Icon(Icons.clear_rounded),
                                  onPressed: () {
                                    _searchCtrl.clear();
                                    setState(() => _searchQuery = '');
                                  },
                                )
                              : null,
                        ),
                        onChanged: (v) => setState(() => _searchQuery = v),
                      ),
                    ),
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
                        final entry = entries[i];
                        return CashEntryCard(
                          entry: entry,
                          onEdit: () {
                            showAddCashEntrySheet(context, initialType: entry.type, entryToEdit: entry);
                          },
                          onDelete: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Text('Delete Entry'),
                                content: const Text('Are you sure you want to delete this cash entry?'),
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
                              final fail = await ref.read(cashBookActionProvider.notifier).softDeleteCashEntry(entry.id);
                              if (fail != null && context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(fail.message), backgroundColor: AppColors.expense));
                              }
                            }
                          },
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
