library;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

import '../providers/stock_item_list_provider.dart';
import '../providers/stock_book_action_provider.dart';
import '../widgets/stock_item_card.dart';
import '../widgets/stock_summary_header.dart';
import '../widgets/add_stock_item_bottom_sheet.dart';
import '../../../../core/theme/app_colors.dart';

class StockBookScreen extends ConsumerStatefulWidget {
  const StockBookScreen({super.key});

  @override
  ConsumerState<StockBookScreen> createState() => _StockBookScreenState();
}

class _StockBookScreenState extends ConsumerState<StockBookScreen> {
  final _searchCtrl = TextEditingController();
  String _searchQuery = '';
  bool _filterLowStock = false;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final itemsAsync = ref.watch(stockItemListProvider);
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Stock Book'),
        actions: [
          IconButton(
            onPressed: () => ref.read(stockItemListProvider.notifier).refresh(),
            icon: const Icon(Icons.refresh_rounded),
            tooltip: 'Refresh',
          ),
        ],
      ),
      body: itemsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline_rounded, size: 48, color: AppColors.expense),
              const SizedBox(height: 16),
              Text('Failed to load Stock Book', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(err.toString(), style: GoogleFonts.inter(color: AppColors.grey500)),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => ref.read(stockItemListProvider.notifier).refresh(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (allItems) {
          var filtered = allItems;

          // Apply low stock filter
          if (_filterLowStock) {
            filtered = filtered
                .where((i) => i.lowStockThreshold > 0 && i.currentStock <= i.lowStockThreshold)
                .toList();
          }

          // Apply search filter
          if (_searchQuery.trim().isNotEmpty) {
            final query = _searchQuery.toLowerCase().trim();
            filtered = filtered.where((i) => i.name.toLowerCase().contains(query)).toList();
          }

          return RefreshIndicator(
            onRefresh: () async => ref.read(stockItemListProvider.notifier).refresh(),
            child: CustomScrollView(
              slivers: [
                // Summary Header
                SliverToBoxAdapter(
                  child: StockSummaryHeader(items: allItems)
                      .animate()
                      .fadeIn(duration: 350.ms)
                      .slideY(begin: -0.1, duration: 350.ms),
                ),

                // Search Bar and Low Stock filter toggle
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchCtrl,
                            decoration: InputDecoration(
                              hintText: 'Search items…',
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
                        const SizedBox(width: 8),
                        FilterChip(
                          label: const Text('Low Stock'),
                          selected: _filterLowStock,
                          onSelected: (val) => setState(() => _filterLowStock = val),
                          selectedColor: AppColors.expense.withValues(alpha: 0.15),
                          checkmarkColor: AppColors.expenseDark,
                          labelStyle: GoogleFonts.inter(
                            color: _filterLowStock ? AppColors.expenseDark : null,
                            fontWeight: _filterLowStock ? FontWeight.bold : null,
                          ),
                        ),
                      ],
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
                                Icons.inventory_2_outlined,
                                size: 40,
                                color: cs.primary,
                              ),
                            ).animate().scale(duration: 400.ms, curve: Curves.elasticOut),
                            const SizedBox(height: 20),
                            Text(
                              _searchQuery.isNotEmpty || _filterLowStock
                                  ? 'No Matching Items'
                                  : 'No Stock Items Yet',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _searchQuery.isNotEmpty || _filterLowStock
                                  ? 'Try broadening your search query or disabling filters.'
                                  : 'Add products/materials to track stock counts, purchasing values, and low stock warnings.',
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

                // Stock items list
                if (filtered.isNotEmpty)
                  SliverPadding(
                    padding: const EdgeInsets.only(bottom: 100, top: 4),
                    sliver: SliverList.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, i) {
                        final item = filtered[i];
                        return StockItemCard(
                          item: item,
                          onTap: () => context.push('/home/stock-book/${item.id}'),
                          onEdit: () {
                            showAddStockItemSheet(context, itemToEdit: item);
                          },
                          onDelete: () async {
                            final confirm = await showDialog<bool>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Text('Delete Item'),
                                content: const Text('Are you sure you want to delete this item?'),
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
                              final fail = await ref.read(stockBookActionProvider.notifier).softDeleteStockItem(item.id);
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => showAddStockItemSheet(context),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Item'),
      ),
    );
  }
}
